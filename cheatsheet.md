# Cheat Sheet

Common commands to remember

## Git

```bash
# Clean git and remove untracked
git clean -fdx
```

## UV Package Manager

```bash
# Check uv version
uv --version

# Upgrade uv
uv self update
```

## Pre-Commit Hooks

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

## OpenSSH

```bash
ssh-keyscan node.example.me >> ~/.ssh/known_hosts
ssh-copy-id -i ~/.ssh/show_key.pub sysadmin@hostname_or_ip
```

## Hugo

```bash
# Run test server (-D for drafts)
hugo server -D --gc  -s, --source site --destination "/tmp/hugo-build.$RANDOM"

# Run smoke test
hugo --source site -D --gc --destination "/tmp/hugo-build.$RANDOM"
```
