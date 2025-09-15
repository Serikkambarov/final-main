# Этап сборки бинарника
FROM golang:1.24 AS builder

# Устанавливаем рабочую директорию
WORKDIR /app

# Копируем go.mod и go.sum для загрузки зависимостей
COPY go.mod go.sum ./
RUN go mod download

# Копируем весь код
COPY . .

# Собираем бинарник
RUN go build -o app .

# Финальный образ — минимальный
FROM debian:bookworm-slim

WORKDIR /root/
COPY --from=builder /app/app .

# Команда запуска
CMD ["./app"]
