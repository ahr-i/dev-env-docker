# dev-env-docker

A lightweight, reusable Docker-based development environment built on Ubuntu.

This project provides a consistent Linux development setup that can be used across different machines without installing dependencies directly on the host OS.

## Use
```
docker build -t dev-env .

or

bash build.sh
```

```
docker run -d --name dev-env --network host -v "$PWD:/workspace" dev-env sleep infinity
docker exec -it dev-env /bin/bash
```

---

## 📄 License

MIT
