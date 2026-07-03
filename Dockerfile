FROM golang:alpine AS builder

RUN apk --no-cache add git ca-certificates \
 && git clone https://github.com/MortenHarding/gopher-http-proxy.git /src

WORKDIR /src
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /httpproxy .

FROM scratch

COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --from=builder /httpproxy /httpproxy

EXPOSE 7070/tcp
WORKDIR /var/cnf
ENTRYPOINT ["/httpproxy"]