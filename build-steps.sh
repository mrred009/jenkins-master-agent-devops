docker build -t website:latest .
docker rm -f website || true
docker run -d --name website -p 99:80 website:latest
