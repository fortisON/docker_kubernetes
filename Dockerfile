FROM golang:1.24 AS build

WORKDIR /app

COPY simple-app/go.mod simple-app/go.sum ./
RUN go mod download

COPY simple-app/ .

RUN CGO_ENABLED=0 go build -o app

FROM scratch

WORKDIR /app

COPY --from=build /app/app .

USER 1001

EXPOSE 8080

ENTRYPOINT ["/app/app"]
