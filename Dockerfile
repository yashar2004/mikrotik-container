FROM golang:1.23-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
ARG TARGETARCH
RUN CGO_ENABLED=0 GOOS=linux GOARCH=${TARGETARCH} go build -a -installsuffix cgo -ldflags="-w -s" -o main .

FROM scratch

COPY --from=builder /app/main /main

EXPOSE 1323

ENTRYPOINT ["/main"]
