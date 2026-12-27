```python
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


def remove_file(path: str):
    """Elimina el archivo temporal una vez enviada la descarga."""
    try:
        if os.path.exists(path):
            os.remove(path)
    except OSError:
        pass


@app.get("/api/download")
def download_video(
    url: str = Query(..., description="URL de YouTube (video o Short)"),
    id: str = Query(..., description="ID del video de YouTube"),
    format: str = Query("mp4", description="Formato de salida"),
):
    """Descarga el video usando yt-dlp y lo entrega como archivo MP4."""
    tmp_dir = tempfile.mkdtemp()
    output_template = os.path.join(tmp_dir, f"lardylan_{id}.%(ext)s")

    ydl_opts = {
        "format": "best[ext=mp4]/best",
        "outtmpl": output_template,
        "noplaylist": True,
        "quiet": True,
    }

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
            background=BackgroundTask(remove_file, file_path),
        )
    except Exception as exc:
        raise HTTPException(status_code=400, detail=f"Error al procesar el video: {exc}")
```
