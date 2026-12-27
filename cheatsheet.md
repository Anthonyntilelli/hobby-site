# Cheat Sheet

Common commands to remember

## Git

```bash
# Clean git and remove untracked
git clean -fdx
```

## uv Package Manager

```bash
# Check uv version
uv --version

# Upgrade uv
uv self update
```

## Pre-commit Hooks

```bash
# Run pre-commit on all files
pre-commit run --all-files

# Run specific hook
pre-commit run detect-secrets --all-files

# Auto update pre-commit hooks:
pre-commit autoupdate

# Run the below commands to install the git hooks.
pre-commit install

# Skip pre-commit for a commit
git commit --no-verify
```

## Docker Development

```bash
# Build image with specific tag
docker build -t local/hobby:latest .

# Run container with interactive shell
docker run -it --rm local/hobby bash

# Run with volume mount for local code
docker run -it --rm -v "$(pwd)/code:/workspace/code" local/hobby bash

# View Docker logs
docker logs container_id

# Remove unused Docker images
docker image prune
```

## PKI and Certificates

```bash
# Generate password hash for sysadmin user
mkpasswd --method=SHA-512 --rounds=500000

# View certificate details
openssl x509 -in cert.pem -text -noout

# Verify certificate chain
openssl verify -CAfile path/to/ca.cert.pem cert.pem

# Check certificate expiration
openssl x509 -enddate -noout -in cert.pem
```

## SSH and Key Management

```bash
ssh-keyscan node.example.me >> ~/.ssh/known_hosts
ssh-copy-id -i ~/.ssh/show_key.pub sysadmin@hostname_or_ip
```
