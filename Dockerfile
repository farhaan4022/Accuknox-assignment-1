FROM debian:stable-slim

RUN apt-get update && apt-get install -y bash fortune-mod cowsay netcat-openbsd && rm -rf /var/lib/apt/lists/*

ENV PATH="/usr/games:${PATH}"

COPY wisecow.sh /wisecow.sh
RUN chmod +x /wisecow.sh

EXPOSE 4499

CMD ["/wisecow.sh"]

