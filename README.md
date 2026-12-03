# homebrew-brew

This is a home-brew repo for Damon's personal tools

## Proxy

```sh
brew install damoncoo/brew/proxy
```

If Homebrew reports an untrusted tap, run
`brew trust --formula damoncoo/brew/proxy` and retry the install.

The formula installs `proxy` on macOS and Linux (ARM64 and x86-64). It does
not start a service or install a CA. On first use, create a rules file
and a local CA in a new directory:

```sh
mkdir "$HOME/proxy-config" && (
  cd "$HOME/proxy-config" &&
  umask 077 &&
  printf 'expectations: []\n' > rules.yaml &&
  openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
    -subj '/CN=Local Development Proxy' \
    -addext 'basicConstraints=critical,CA:TRUE' \
    -keyout rootCAKey.pem -out rootCACert.pem
)
```

Run from that directory so the proxy can find the rules and certificate files.
Replace the example password with your own:

```sh
cd "$HOME/proxy-config"
proxy -A 127.0.0.1:8090 -u proxy -p 'replace-this-password'
```

Open `http://127.0.0.1:8090/dashboard` with the same credentials. Keep the CA
key private. Do not add the certificate to a system trust store for ordinary
HTTPS tunneling.

[Release binaries](https://github.com/damoncoo/others/releases).
