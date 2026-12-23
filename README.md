<div align="center">

  <img src="https://bashbrunch.attaditya.space/pappus/logo.png" alt="Logo" width="200" height="200">
  
  # Pappus
  _The Lightweight Bash HTTP Framework_

</div>

## About Pappus

Pappus is a lightweight Bash framework for creating HTTP servers. It is designed to be simple, fast, and easy to use.

## Get Pappus

```bash
# install with
curl -fsSL https://bashbrunch.attaditya.space/pappus/install | bash

# and to use it, just run
pappus
```

## Why Pappus?

### Designed for Anywhere

Made with pure Bash, Pappus can run almost on any Unix-like system. It just requires presence of Bash 3.2+ and netcat (nc) to run.

### Low Overhead

Pappus, is just trying to be a simple framework to create HTTP servers.

## Using Pappus

- `hello-server.sh`
  ```bash
  #!/bin/bash

  # Load Pappus
  source "$PAPPUS_ROOT/pappus.sh"

  # Define routes
  pappus_route "GET" "/$" "home"
  home() {
    printf "200\n"
    printf "hello, pappus!\n"
  }

  # Listen on port 8000
  pappus_listen 8000
  ```
- Run the server
  ```bash
  sh-3.2$ bash hello-server.sh
  Serving now...
  Port: 8000
  ```

## Requirements

- `bash` 3.2+
- `nc` (netcat)

---

> _Made with <3 by [AttAditya](https://attaditya.space)_

