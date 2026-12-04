FROM alpine:3.20
RUN apk add --no-cache ca-certificates curl unzip \
 && curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v24.11.30/Xray-linux-64.zip \
 && mkdir -p /usr/local/bin/xray \
 && unzip /tmp/xray.zip -d /usr/local/bin/xray \
 && chmod +x /usr/local/bin/xray/xray \
 && rm /tmp/xray.zip
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
