import base64
import os
import tempfile
from fastapi import FastAPI, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse
from starlette.background import BackgroundTask
import yt_dlp

app = FastAPI(title="LARDYLAN Backend")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["GET"],
    allow_headers=["*"],
)


def remove_path(path: str):
    """Elimina archivo o carpeta temporal una vez enviada la descarga."""
    try:
        if os.path.isfile(path):
            os.remove(path)
        parent = os.path.dirname(path)
        if parent and os.path.isdir(parent) and not os.listdir(parent):
            os.rmdir(parent)
    except OSError:
        pass


def prepare_cookies_file(tmp_dir: str) -> str | None:
    """Crea un cookies.txt temporal si existe YTDL_COOKIES_B64 o un archivo local."""
    cookies_b64 = os.getenv("YTDL_COOKIES_B64", "").strip()
    if cookies_b64:
        cookies_path = os.path.join(tmp_dir, "cookies.txt")
        with open(cookies_path, "wb") as f:
            f.write(base64.b64decode(cookies_b64))
        return cookies_path

    local_cookies = os.getenv("YTDL_COOKIES_FILE", "cookies.txt")
    if os.path.exists(local_cookies):
        return local_cookies

    return None


@app.get("/api/download")
def download_video(
    url: str = Query(..., description="URL de YouTube (video o Short)"),
    id: str = Query(..., description="ID del video de YouTube"),
    format: str = Query("mp4", description="Formato de salida"),
):
    """Descarga el video usando yt-dlp y lo entrega como archivo MP4."""
    tmp_dir = tempfile.mkdtemp()
    output_template = os.path.join(tmp_dir, f"lardylan_{id}.%(ext)s")
    cookies_file = prepare_cookies_file(tmp_dir)

    ydl_opts = {
        "format": "best[ext=mp4]/best",
        "outtmpl": output_template,
        "noplaylist": True,
        "quiet": True,
        "extractor_args": {
            "youtube": {
                "player_client": ["android", "web"],
            }
        },
    }

    if cookies_file:
        ydl_opts["cookiefile"] = cookies_file

    try:
        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            info = ydl.extract_info(url, download=True)
            file_path = ydl.prepare_filename(info)

        if not os.path.exists(file_path):
            raise HTTPException(status_code=500, detail="No se pudo generar el archivo MP4.")

        return FileResponse(
            path=file_path,
            media_type="video/mp4",
            filename=f"youtube_{id}.mp4",
            background=BackgroundTask(remove_path, file_path),
        )
    except Exception as exc:
        remove_path(output_template)
        raise HTTPException(status_code=400, detail=f"Error al procesar el video: {exc}")
