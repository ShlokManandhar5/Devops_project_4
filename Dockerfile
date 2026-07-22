FROM golang:1.26.5

WORKDIR /app

COPY main.go main.go 

RUN go build -o app main.go

EXPOSE 8080

CMD ["./app"]
