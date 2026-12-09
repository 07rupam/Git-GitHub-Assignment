# Serving the class page from a VM

The VM keeps a clone of this repo and pulls `main` every minute. nginx serves only `site/`, so a merged Task 5 PR shows up on the page within a minute. GitHub needs no SSH key or secret for this.

The commands are for Ubuntu/Debian. Run them as a user with `sudo`.

## 1. Clone the repo

```bash
sudo apt-get update && sudo apt-get install -y git nginx
sudo git clone https://github.com/xDarkPhoneix/Git-GitHub-Assignment.git /srv/git-github-assignment
sudo chown -R "$USER" /srv/git-github-assignment
```

## 2. Point nginx at `site/` only

Never use the repo root as the web root: it would serve `.git/` and `answers/`.

```bash
sudo tee /etc/nginx/sites-available/class-page >/dev/null <<'NGINX'
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    root /srv/git-github-assignment/site;
    index index.html;
    add_header Cache-Control "no-cache";
    location / { try_files $uri $uri/ =404; }
}
NGINX
sudo rm -f /etc/nginx/sites-enabled/default
sudo ln -sf /etc/nginx/sites-available/class-page /etc/nginx/sites-enabled/class-page
sudo nginx -t && sudo systemctl reload nginx
```

nginx runs as `www-data`, so the files must be world-readable. A fresh clone already is.

## 3. Pull every minute

```bash
( crontab -l 2>/dev/null; echo '* * * * * git -C /srv/git-github-assignment pull -q --ff-only >> /tmp/class-page-pull.log 2>&1' ) | crontab -
```

## 4. Check it

```bash
curl -s http://localhost/ | grep -c '<li id='     # number of students on the page
curl -s -o /dev/null -w '%{http_code}\n' http://localhost/.git/config   # must print 404
```

Then open `http://<vm-ip>/` in a browser, and make sure the VM's firewall or cloud security group allows port 80.

If the page stops updating, look at `/tmp/class-page-pull.log`. The usual cause is someone editing files in `/srv/git-github-assignment` by hand, which makes `--ff-only` refuse to pull. Fix with `git -C /srv/git-github-assignment reset --hard origin/main`.
