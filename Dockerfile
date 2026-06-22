FROM golang:1.23-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
ARG TARGETARCH
RUN CGO_ENABLED=0 GOOS=linux GOARCH=${TARGETARCH} go build -a -installsuffix cgo -ldflags="-w -s" -o main .

FROM alpine:latest AS certs

RUN apk add --no-cache openssl

WORKDIR /certs

RUN openssl req -x509 -newkey rsa:2048 -keyout key.pem -out cert.pem -days 365 -nodes \
    -subj "/CN=nasnet.panel"

FROM scratch

COPY --from=builder /app/main /main
COPY --from=certs /certs/cert.pem /cert.pem
COPY --from=certs /certs/key.pem /key.pem

EXPOSE 1323 8443

ENTRYPOINT ["/main"]
