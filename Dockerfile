FROM node:22-bookworm-slim AS js
WORKDIR /src
COPY deobfusyatta_bot.zip .
RUN apt-get update && apt-get install -y --no-install-recommends unzip \
 && unzip -q deobfusyatta_bot.zip \
 && cd deobfusyatta_bot/tool && npm install --omit=dev

FROM python:3.12-slim-bookworm
COPY --from=js /usr/local/bin/node /usr/local/bin/node
WORKDIR /app
COPY --from=js /src/deobfusyatta_bot/ /app/
RUN pip install --no-cache-dir -r requirements.txt \
 && useradd -m bot && mkdir -p /app/data && chown -R bot /app/data
USER bot
CMD ["python", "bot.py"]
