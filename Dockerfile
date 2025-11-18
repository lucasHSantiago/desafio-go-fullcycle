FROM golang:1.21-alpine AS builder

WORKDIR /build

COPY main.go .

RUN CGO_ENABLED=0 GOOS=linux go build -a -ldflags="-s -w" -o fullcycle main.go

FROM scratch

COPY --from=builder /build/fullcycle /fullcycle

ENTRYPOINT ["/fullcycle"]
