# Build stage
FROM golang:alpine AS builder
WORKDIR /src

RUN apk add --no-cache git ca-certificates
COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -ldflags="-s -w" -o /pb/app

# Runtime stage
FROM alpine:latest
WORKDIR /pb
RUN apk add --no-cache ca-certificates

COPY --from=builder /pb/app /pb/app
COPY migrations /pb/migrations
# COPY pb_hooks /pb/pb_hooks

VOLUME ["/pb/pb_data"]
EXPOSE 8090
CMD ["/pb/app", "serve", "--http=0.0.0.0:8090"]
