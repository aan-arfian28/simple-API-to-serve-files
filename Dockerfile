
# syntax=docker/dockerfile:1

FROM golang:1.18-alpine

WORKDIR /app

COPY go-fileserver/go.mod ./
COPY go-fileserver/go.sum ./
RUN go mod download

COPY go-fileserver/. .

RUN go build -o /go-fileserver

EXPOSE 8080

CMD [ "/go-fileserver" ]
