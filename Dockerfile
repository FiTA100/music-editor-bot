FROM python:3.11-slim

RUN apt-get update && apt-get install -y ffmpeg tar && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY ReplitExport-vidosyabdulla.tar.gz /app/bot.tar.gz

RUN tar -xzf bot.tar.gz

WORKDIR /app/View-Saver/music_editor_bot

RUN pip install –no-cache-dir -r requirements.txt

CMD [“python”, “main.py”]
