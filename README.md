# Jenkins Master-Agent CI/CD with Ansible and Docker

## Project Overview
This project sets up a Jenkins master and two Jenkins agents. Ansible is used to configure the agents, and Jenkins builds and deploys a website using Docker when changes are pushed to GitHub.

## Architecture
- **Jenkins Master:** Manages the Jenkins job and connects to the agents.
- **Agent 1 and Agent 2:** Run the Jenkins build and Docker container.
- **Ansible:** Installs and configures the required software on both agents.
- **GitHub:** Stores the website source code and triggers Jenkins through a webhook.
- **Docker:** Packages and runs the website.

## Repository Contents
- `agents.yml` — Ansible playbook for configuring the agents.
- `hosts.ini.example` — Example Ansible inventory. Replace the placeholder IPs for your own setup.
- `Dockerfile` — Builds the website image.
- `build-steps.sh` — Docker commands used by the Jenkins job.
- `screenshots/` — Screenshots showing the setup and successful deployment.

## Setup Summary
1. Created one Jenkins master and two agent instances.
2. Installed Jenkins on the master.
3. Used Ansible to install Java and Docker on the agents.
4. Connected both agents to Jenkins.
5. Added a Dockerfile to the website repository.
6. Configured a Jenkins job to build and run the website container.
7. Added a GitHub webhook to trigger the job when code is pushed.
8. Verified the deployed website in a browser.

## Build and Run
The Jenkins job builds the Docker image and starts the website container on port `99`.

```bash
docker build -t website:latest .
docker rm -f website || true
docker run -d --name website -p 99:80 website:latest
