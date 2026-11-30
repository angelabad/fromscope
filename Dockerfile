# syntax=docker/dockerfile:1
FROM golang:1.27.4 AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /fromscope .

FROM scratch
COPY --from=build /fromscope /fromscope
USER 65532:65532

EXPOSE 8080

ENTRYPOINT ["/fromscope"]
CMD ["-csv", "/data/data.csv"]
