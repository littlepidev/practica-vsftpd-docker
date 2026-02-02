FROM debian:stable-slim
RUN apt-get update && apt-get install -y vsftpd openssl && rm -rf /var/lib/apt/lists/*
COPY vsftpd.conf /etc/vsftpd.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 21 21100-21110
ENTRYPOINT ["/entrypoint.sh"]
