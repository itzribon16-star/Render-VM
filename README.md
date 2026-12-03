# Web Terminal for Render

> Made by **Itz_ribon**

A browser-based root terminal that runs on [Render](https://render.com), packaged as a Docker image. It gives you a VPS-like shell you can open from any device, with Java and common development tools preinstalled.

## Features

- **Full root access** in a real Ubuntu 22.04 shell, directly in your browser
- **Persistent sessions** powered by `tmux`: refresh the page, close the tab, or switch from phone to laptop and you land in the same session with everything still running
- **Preinstalled tools:** Java 8, 17 and 21, Node.js, npm, Python 3, Git, GCC/build-essential, vim, nano, htop, btop, curl, wget, jq, zip/unzip
- **Password protected** with basic authentication (the service will not start without credentials)
- **Mobile friendly** with touch scrolling and a readable font size
- **Always-on capable** when deployed on a paid Render plan

## Use Cases

- A lightweight remote dev and testing environment
- Running and testing Java applications, game servers and plugins
- Quick server-side tasks from your phone
- Learning Linux without installing anything locally

## Repository Structure

| File | Purpose |
|------|---------|
| `Dockerfile` | Builds the image: Ubuntu, Java, dev tools and ttyd |
| `start.sh` | Startup script: checks credentials and launches the terminal |
| `tmux.conf` | tmux settings: mouse support and large scrollback |
| `render.yaml` | Optional Render Blueprint for one-click setup |

## Deploy on Render (Step by Step)

1. **Create the repo.** Upload all four files to the root of a new **public** GitHub repository.
2. **Create the service.** In the Render dashboard click **New → Web Service**.
3. **Connect the repo.** Choose **Public Git Repository**, paste your repository URL and click **Connect**.
4. **Set the runtime.** Select **Docker** as the runtime. Render will build the `Dockerfile` automatically.
5. **Choose a plan.** Free works for testing. Use a paid plan for 24/7 uptime.
6. **Set the password.** Open **Environment Variables** and add:

   | Key | Value |
   |-----|-------|
   | `TERM_USER` | your username |
   | `TERM_PASS` | a strong, unique password |

7. **Deploy.** Click **Create Web Service**. The first build takes about 5 to 10 minutes.
8. **Open the terminal.** Visit your `*.onrender.com` URL and log in with the username and password from step 6.

> **Never commit your password to the repository.** Set it only in Render's Environment Variables. If you need to change it, edit the variable in the Render dashboard and redeploy.

## Using the Terminal

- You start as `root` in `/root`.
- Switch Java versions with `update-alternatives --config java`.
- Your session runs inside tmux. To open a new window press `Ctrl+B` then `C`; to detach press `Ctrl+B` then `D`.
- Long-running programs keep running even if you close the tab.

## Important Limitations

- **Free plan sleeps:** after about 15 minutes without traffic the service spins down, and running processes stop. A paid plan stays online 24/7.
- **Files are not permanent:** the filesystem resets on every restart or redeploy unless you attach a Render **Disk** (paid plans only).
- **Not a full VPS:** this is a container, so `systemd`, Docker-in-Docker and kernel-level features are unavailable.
- **Limited resources:** the free plan has 512 MB RAM, which is not enough for heavy servers.

## Security

This exposes a root shell to the internet. Use a long, random password, keep the repository free of secrets, and do not share the URL and credentials with anyone you do not trust.

## Credits

Made by **Itz_ribon**

Built on [ttyd](https://github.com/tsl0922/ttyd) and [tmux](https://github.com/tmux/tmux).
