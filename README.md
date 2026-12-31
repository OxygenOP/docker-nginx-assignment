# Assignment 4 — Docker Practice

**Hassam Sohail**

I built a Docker image based on `ubuntu:latest` to serve a static website with NGINX.

## Build and run

From the repository directory, run:

```sh
docker build -t mysite .
docker run --rm -p 127.0.0.1:8080:80 mysite
```

Open [http://localhost:8080](http://localhost:8080) to see the page. Press Ctrl+C in the terminal to stop the container.

## How it works

- [Dockerfile](Dockerfile) installs NGINX, removes the default site and checks the configuration with `nginx -t`.
- [mysite.conf](mysite.conf) listens on port 80 and serves files from `/var/www/html`. Missing files return HTTP 404.
- [index.html](index.html) is the home page copied into that directory.

The entrypoint runs `nginx -g "daemon off;"` so NGINX stays in the foreground as the container's main process.
