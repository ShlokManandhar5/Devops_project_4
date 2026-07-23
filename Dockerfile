FROM alpine:3.23.5

RUN apk add --no-cache wget tar

WORKDIR /usr/local

RUN wget https://go.dev/dl/go1.26.5.linux-amd64.tar.gz && \    
    tar -C /usr/local -xzf go1.26.5.linux-amd64.tar.gz && \
    rm go1.26.5.linux-amd64.tar.gz

ENV PATH="/usr/local/go/bin:${PATH}"  

WORKDIR /app

COPY main.go .

RUN go build -o app main.go 

EXPOSE 8080 

CMD ["./app"]
