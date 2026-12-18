# MERN Social: Containerised with Docker and Security Tested

A full-stack MERN social media app (users, posts, likes and comments) that our team **containerised with Docker Compose**, served over **HTTPS through an Nginx reverse proxy**, and **security tested with OWASP ZAP**.

Built as a team project for **2808ICT Secure Development Operations** at Griffith University (2025).

---

## Architecture

The app runs as four Docker containers on internal Docker networks:

| Container | Purpose |
|---|---|
| **Web app** | React front end and Node.js / Express back end |
| **MongoDB** | Database, with a Docker volume for persistent data |
| **Mongo Express** | Web interface for managing the database |
| **Nginx** | Reverse proxy that serves the app over HTTPS |

```
User (browser) --HTTPS--> Nginx proxy --> MERN web app --> MongoDB
                                                              ^
                                     Mongo Express -----------+
```

Configuration is passed to the containers through **environment variables**, and the services are defined in `docker-compose.yml` with internal networks, exposed ports and volumes. The project was deployed and demonstrated on an **AWS virtual machine** using the Docker command line.

---

## Security testing

- Ran automated scans with **OWASP ZAP** (spider crawl and passive scan) in its own container against the running app
- Reviewed each finding manually and classified it using **CWE** codes
- Scan results are in the [`security-results`](security-results) folder

### My finding: Exposed X-Powered-By header (CWE-200, Information Exposure)

- **Detection:** ZAP's passive scan flagged an `X-Powered-By: Express` header in HTTP responses. I confirmed it manually with `curl -I`.
- **Risk:** The header tells attackers the back end runs Express.js, which helps them look for framework-specific exploits.
- **Fix:** Disabled the header in the Express server before the routes are set up:

  ```js
  app.disable('x-powered-by');
  ```

- **Verification:** Rebuilt and redeployed the containers, then confirmed with `curl -I` that the header was gone.

---

## Run it yourself

Requires Docker and Docker Compose.

```bash
git clone https://github.com/namahi075/mern-social.git
cd mern-social
docker compose up -d --build
```

Then open the app in your browser over HTTPS. Check `docker-compose.yml` for the exact ports. The lab used a self-signed certificate, so your browser will show a warning. Certificates and private keys are not stored in this repo: generate your own for local testing.

To stop everything:

```bash
docker compose down
```

---

## Tech stack

**Docker** · **Docker Compose** · **Nginx** · **MongoDB** · **Mongo Express** · **Node.js** · **Express** · **React** · **OWASP ZAP** · **AWS EC2**

## My contribution

- Containerised the application and wrote the Docker Compose configuration (with a teammate)
- Found, verified and fixed the CWE-200 information exposure vulnerability
- Co-wrote the technical report and recorded the demonstration video

## Credits

The original MERN Social application is by [Shama Hoque](https://github.com/shamahoque/mern-social). This repository adds the containerisation, HTTPS proxy and security testing work.
