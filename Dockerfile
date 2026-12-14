FROM golang:1.27-alpine3.25 AS builder

WORKDIR /build
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /brother-exporter .


FROM alpine:3.25

COPY --from=builder /brother-exporter /usr/local/bin/brother-exporter

ENTRYPOINT ["brother-exporter"]
