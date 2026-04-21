FROM alpine:3.20

WORKDIR /app

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY --from=hello-build:latest /app/hello-app ./hello-app

USER appuser

EXPOSE 8080

CMD ["./hello-app"]
