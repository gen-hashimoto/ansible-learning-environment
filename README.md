# Ansible Learning Environment (Docker-Based)

This repository provides a lightweight Ansible learning environment using Docker.  
It sets up **one control node** and **two target nodes** for practicing:

- inventory management
- playbook execution
- SSH-based automation

---

## 🔑 SSH Keys

This repository **does not include any SSH keys**.

Generate your own SSH key pair and place it inside the `keys/` directory:

```bash
ssh-keygen -t ed25519 -f keys/ansible_lab_key
```

Generated files:

- `keys/ansible_lab_key` — private key
- `keys/ansible_lab_key.pub` — public key

The file `keys/.gitkeep` exists only to ensure the directory is tracked by Git.

---

## 🚀 Starting the Environment

From the project root, run:

```bash
docker compose up -d
```

This will build images (if needed) and start all containers in the background.

---

## 🖥️ Accessing the Control Node

```bash
docker compose exec control bash
```

Inside the container:

```bash
cd /ansible
```

You can now edit inventories, playbooks, and roles within the mounted directory.

---

## 📁 Project Directory Structure

```bash
ansible_lab
├── .gitignore
├── README.md
├── ansible
│   ├── ansible.cfg
│   ├── inventories
│   │   └── dev
│   │       └── hosts.yml
│   ├── playbooks
│   │   └── ping.yml
│   └── roles
│       └── example
│           └── tasks
│               └── main.yml
├── docker
│   ├── control
│   │   └── Dockerfile
│   └── target
│       └── Dockerfile
├── docker-compose.yml
├── keys
│   └── .gitkeep
└── scripts
    └── setup.sh
```

---

## ✔️ Notes

- The control node mounts the `ansible/` directory and uses your SSH private key for authentication.
- The target nodes include the public key, enabling passwordless SSH access.
- This environment is designed for **learning and experimentation**, not for production use.

---

# 🐳 Docker Compose — Basic Operations

| Task                         | Command                                 | Description                                                                  |
| ---------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| **Start containers**         | `docker compose up -d`                  | Creates and starts services. Builds images if needed.                        |
| **Stop & remove containers** | `docker compose down`                   | Stops services and removes containers & networks.                            |
| **Recreate containers**      | `docker compose up -d --force-recreate` | Recreates containers without rebuilding images.                              |
| **Rebuild images**           | `docker compose up -d --build`          | Rebuilds images before starting containers. Use after modifying Dockerfiles. |
| **View logs**                | `docker compose logs -f`                | Streams logs from all services.                                              |
| **Check container status**   | `docker compose ps`                     | Shows running state of services.                                             |

---

## 📝 Additional Notes

- `up -d` automatically creates networks and volumes if missing.
- `down` removes containers and networks, **but does not delete volumes** unless you add `-v`.
- Use `stop` if you only want to halt containers without removing them:

  ```bash
  docker compose stop
  ```

---
