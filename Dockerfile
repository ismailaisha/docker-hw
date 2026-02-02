FROM alpine:3.20

WORKDIR /scripts

COPY check_disk.sh .

RUN chmod +x /scripts/check_disk.sh

CMD ["/scripts/check_disk.sh"]
