FROM ubuntu:latest

WORKDIR /app

COPY /app/main.sh /app/main.sh

RUN apt-get update && apt-get install -y dos2unix \
    && dos2unix /app/main.sh \
    && chmod +x /app/main.sh

CMD ["sh", "/app/main.sh"]

