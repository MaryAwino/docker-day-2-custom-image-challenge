
# Build Your Own Whale 🐳 — Custom Docker Image Challenge

## Project Overview

🌐 **Live Demo:** [View My Website](https://maryawino.github.io/docker-day-2-custom-image-challenge/)
This project demonstrates how to create a custom Docker image using a Dockerfile and deploy a simple personal website using an Apache web server running inside a Docker container.

The website introduces me and highlights my journey as a Cloud Engineer and aspiring DevOps Engineer.

Through this challenge, I learned how to:
- Create a custom Docker image.
- Write and understand a Dockerfile.
- Build an image using `docker build`.
- Run a container and expose a port.
- Access a containerised website through a web browser.
- Inspect and manage Docker containers and images.
- Rebuild an image after modifying application files.


## Project Structure

```text
docker-day-2-custom-image-challenge/
│
├── Dockerfile
├── index.html
├── README.md
└── screenshots/
    ├── 01-project-folder.png
    ├── 02-html-webpage-code.png
    ├── 03-dockerfile-code.png
    ├── 04-docker-version.png
    ├── 05-docker-image-build.png
    ├── 06-custom-image-created.png
    ├── 07-container-started.png
    ├── 08-running-container.png
    ├── 09-website-in-browser.png
    ├── 10-html-inside-container.png
    ├── 11-before-rebuild.png
    ├── 12-after-rebuild.png
    └── 13-cleanup-verification.png
```


## Dockerfile Explained

The Dockerfile defines the steps required to build my custom Docker image.

```dockerfile
# Start from the official Apache web server image
FROM httpd:2.4

# Copy our webpage into Apache's default website directory
COPY index.html /usr/local/apache2/htdocs/
```

### Instruction Breakdown

**1. FROM httpd:2.4**

Specifies the official Apache HTTP Server image as the base image. This provides the web server needed to host my website.

**2. COPY index.html /usr/local/apache2/htdocs/**

Copies my local HTML file into Apache's default document directory inside the image. Apache serves the website from this location.



## Docker Commands Used

| Command | Purpose |
|---|---|
| `sudo docker --version` | Checks the installed Docker version. |
| `sudo docker build -t mary-first-website .` | Builds a custom image using the Dockerfile in the current directory. |
| `sudo docker images` | Lists available Docker images. |
| `sudo docker run -d -p 8080:80 --name mary-website-container mary-first-website` | Creates and starts a container in detached mode, mapping host port 8080 to container port 80. |
| `sudo docker ps` | Lists running containers. |
| `sudo docker exec mary-website-container ls -l /usr/local/apache2/htdocs/` | Checks the website files inside the running container. |
| `sudo docker stop mary-website-container` | Stops the running container. |
| `sudo docker rm mary-website-container` | Removes the stopped container. |
| `sudo docker rmi mary-first-website` | Removes the custom Docker image. |
| `sudo docker ps -a` | Lists all containers, including stopped containers. |



## Image Rebuild Experiment

As part of this challenge, I modified my original `index.html` file after building the Docker image.

I added the following paragraph:

> Experiment: I have modified my original HTML file after building my Docker image! 🔄

### What I Observed

1. After modifying the HTML file, the running container continued displaying the original website.
2. This happened because the original HTML file had already been copied into the Docker image during the build process.
3. I rebuilt the Docker image using `docker build`.
4. I stopped and removed the old container.
5. I created a new container using the updated image.
6. The browser then displayed the newly added paragraph.

### What I Learned

Changes made to files on the host computer do not automatically update an existing Docker image or container when files are copied using the `COPY` instruction.

To apply these changes, I needed to rebuild the image and recreate the container.



## How to Run the Project

### Prerequisites

- Docker installed and running.
- Git (optional, for cloning the repository).

### Build the Docker Image

Open a terminal in the project directory and run:

```bash
sudo docker build -t mary-first-website .
```

### Start the Container

```bash
sudo docker run -d -p 8080:80 --name mary-website-container mary-first-website
```

### Access the Website

Open your browser and visit:

http://localhost:8080

### Stop and Remove the Container

```bash
sudo docker stop mary-website-container
sudo docker rm mary-website-container
```

### Remove the Custom Image

```bash
sudo docker rmi mary-first-website
```


## Project Screenshots

The following screenshots document the development, building, testing, and cleanup stages of this challenge.

### 1. Project Setup
![Project Folder](screenshots/01-project-folder.png)

![HTML Webpage Code](screenshots/02-html-webpage-code.png)

![Dockerfile Code](screenshots/03-dockerfile-code.png)

### 2. Building the Docker Image
![Docker Version](screenshots/04-docker-version.png)

![Docker Image Build](screenshots/05-docker-image-build.png)

![Custom Image Created](screenshots/06-custom-image-created.png)

### 3. Running the Container
![Container Started](screenshots/07-container-started.png)

![Running Container](screenshots/08-running-container.png)

![Website in Browser](screenshots/09-website-in-browser.png)

![HTML Inside Container](screenshots/10-html-inside-container.png)

### 4. Rebuilding the Image
![Before Rebuild](screenshots/11-before-rebuild.png)

![After Rebuild](screenshots/12-after-rebuild.png)

### 5. Cleanup
![Cleanup Verification](screenshots/13-cleanup-verification.png)



## Conclusion

This challenge gave me practical experience building and running a custom Docker image using a Dockerfile.

I learned how Docker images and containers work, how to deploy a simple website using Apache, and how to rebuild an image when application files change.

I also gained hands-on experience with Docker commands for managing images and containers.

This project is another step in my journey towards becoming a DevOps Engineer.

**Author:** Mary Awino
**Challenge:** KUZA DEV — Day 2: Build Your Own Whale 🐳



---

# Day 3: Docker Volumes and Live Website Editing 🐳

## Challenge Overview

For Day 3 of the KUZA DEV 7 Days of Docker Challenge, I explored Docker storage and persistence, focusing on bind mounts and live website editing.

I reused my Day 2 Apache website project to investigate how changes made to files on my host computer can be reflected inside a running Docker container.

## Learning Objectives

Through this exercise, I learned how to:

- Understand Docker volumes and bind mounts.
- Explain the difference between Dockerfile COPY and bind mounts.
- Mount a local project directory into a running container.
- Use `$(pwd)` to reference the current working directory.
- Identify Apache's default document root.
- Edit website content without rebuilding a Docker image.
- Inspect container mounts using `docker inspect`.
- List Docker-managed volumes.
- Safely stop and remove a container while preserving host files.

## Running Apache with a Bind Mount

I used the official Apache image:

`httpd:2.4`

Command:

```bash
sudo docker run -d \
  --name mary-volume-website \
  -p 8080:80 \
  -v "$(pwd):/usr/local/apache2/htdocs/" \
  httpd:2.4
```

### Command Explanation

- `-d`: Runs the container in the background.
- `--name`: Gives the container a recognizable name.
- `-p 8080:80`: Maps host port 8080 to container port 80.
- `-v`: Creates a bind mount.
- `$(pwd)`: Supplies the current host directory.
- `/usr/local/apache2/htdocs/`: Apache's document root.
- `httpd:2.4`: Uses the official Apache image.

## Live Website Editing Experiment

After starting the container, I modified my local `index.html` file in VS Code.

I added a Day 3 challenge message and refreshed the website at:

`http://localhost:8080`

### Observation

The updated content appeared immediately without rebuilding the Docker image or restarting the container.

This worked because Apache was accessing the HTML file through the bind-mounted project directory.

## Inspecting the Bind Mount

Command:

```bash
sudo docker inspect mary-volume-website
```

The inspection confirmed:

- Type: `bind`
- Source: `/mnt/c/Users/user/OneDrive/Desktop/docker-day-2-custom-image-challenge`
- Destination: `/usr/local/apache2/htdocs`
- Read/Write: `true`

This verified that my local project directory was connected to Apache's document root.

## Listing Docker Volumes

Command:

```bash
sudo docker volume ls
```

The output showed two existing Docker-managed volumes:

- `mtaasmart_data`
- `mtaasmart_data_v2`

These belong to my separate MtaaSmart AI project.

The Day 3 website did not appear in the volume list because it used a bind mount rather than a named Docker volume.

## Cleanup and Data Persistence

I stopped and removed the Day 3 Apache container:

```bash
sudo docker stop mary-volume-website
sudo docker rm mary-volume-website
```

I then checked my project directory using:

```bash
ls
```

All project files remained available after the container was removed.

This demonstrated that files stored on the host computer through a bind mount remain available independently of the container lifecycle.

## Day 3 Screenshots

The following screenshots document the practical exercise:

1. `screenshots/01-website-before-edit.png`
2. `screenshots/02-website-after-edit.png`
3. `screenshots/03-docker-inspect-bind-mount.png`
4. `screenshots/04-docker-volume-list.png`
5. `screenshots/05-docker-cleanup-verification.png`

## Day 3 Key Takeaways

I learned that Docker bind mounts are particularly useful during development because they allow local files to be edited and reflected in a running container without rebuilding an image.

I also learned that Docker-managed volumes and bind mounts provide different approaches to persistent storage.

Most importantly, I understood that removing a container does not automatically remove files stored on the host computer.

**Challenge:** KUZA DEV — 7 Days of Docker Challenge, Day 3
