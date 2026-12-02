# NET2008 PA3 - Log Report Pipeline

Name: Zarak Khan

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white) ![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge&logo=terraform&logoColor=white) ![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white) ![NGINX](https://img.shields.io/badge/NGINX-009639?style=for-the-badge&logo=nginx&logoColor=white) ![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white) ![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)

Turns a web access log into a JSON and XML summary and publishes it on a web page with one command. Docker runs the summary program, Terraform creates the containers, Ansible sets up nginx.

## Install
Docker, Terraform, Python 3, Ansible (`ansible-core` + `docker` library) and the `community.docker` collection.

## Run
1. Put the log in `data/access.log`.
2. `./run.sh` builds, deploys, configures and checks everything. Page: http://localhost:8800
3. `./run.sh destroy` removes everything.
