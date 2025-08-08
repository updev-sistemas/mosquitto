FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends mosquitto
COPY mosquitto.conf /etc/mosquitto/mosquitto.conf
EXPOSE 1883
CMD ["/usr/sbin/mosquitto", "-c", "/etc/mosquitto/mosquitto.conf"]