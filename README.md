# Docker Multi-Stage Dependency Levels

Build the images in order:

```powershell
docker build -f system -t hello-system:latest .
docker build -f build -t hello-build:latest .
docker build -f Dockerfile -t hello-app:latest .
```

Run the app:

```powershell
docker compose up
```

Check the app:

```powershell
curl http://localhost:8080
```
