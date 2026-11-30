
# Docker Research Questions

## 1. What Is the Difference Between a Docker Image and a Docker Container?

A Docker image is a read-only template that contains an application, its dependencies, and configuration required to run the application.


A Docker container is an instance of a Docker image. It provides an isolated environment where an application can run. A container can be running, stopped, or restarted during its lifecycle.


For example, in my project:
- `mary-first-website` was the Docker image I built.
- `mary-website-container` was the container created from that image.

**In simple terms:** An image is the blueprint, while a container is the running instance created from that blueprint.



## 2. Why Do We Need a Dockerfile?

A Dockerfile is a text file that contains a set of instructions used to build a Docker image.

It tells Docker what base image to use, which application files to include, and how to prepare the environment.

In my project, the Dockerfile contained two main instructions:

- `FROM httpd:2.4` specifies the Apache web server as the base image.
- `COPY index.html /usr/local/apache2/htdocs/` copies my website into Apache's default document directory.

A Dockerfile makes the image-building process repeatable, consistent, and easier to manage. It also allows other developers to understand how an image was created.



## 3. Can You Build a Docker Image Without a Dockerfile?

Yes. Although a Dockerfile is the standard method for building custom Docker images, it is possible to create an image without one.

For example, Docker provides the `docker commit` command, which can create a new image from changes made to an existing container.

Other image-building tools can also create images using different build definitions and methods.

However, using a Dockerfile is generally recommended because it documents the build instructions, supports automation, and makes the process repeatable and easier to maintain.



## 4. What Happens When You Change Your HTML File After Building the Docker Image?

When I modify my original HTML file after building a Docker image, the changes do not automatically appear in the existing image or container.

This happens because the `COPY` instruction in my Dockerfile copies the HTML file into the image during the image-building process.

To apply the changes, I need to:

1. Modify the original HTML file.
2. Rebuild the Docker image using `docker build`.
3. Stop and remove the old container.
4. Create a new container using the updated image.
5. Refresh the website in the browser.

I demonstrated this by adding a new paragraph to my HTML file. The paragraph appeared on the website only after rebuilding the image and recreating the container.



## 5. What Is the Purpose of FROM and COPY in a Dockerfile?

**FROM**

The `FROM` instruction specifies the base image used to build a new Docker image. It provides the starting environment and software needed by the application.

In my project, `FROM httpd:2.4` tells Docker to use the official Apache HTTP Server image.

**COPY**

The `COPY` instruction copies files or directories from the build context on the host computer into the Docker image.

In my project, `COPY index.html /usr/local/apache2/htdocs/` copies my HTML webpage into Apache's default document directory so that the web server can display it.

Together, these instructions allow me to create a custom image that contains both the Apache web server and my personal website.



# Day 3: Docker Volumes and Live Website Editing

## 1. Practical Environment

For this challenge, I reused my Day 2 project:

`docker-day-2-custom-image-challenge`

The project contains:
- Dockerfile
- index.html
- README.md
- screenshots

I used Ubuntu on WSL to execute Docker commands.

## 2. Checking Existing Containers

Command:

```bash
sudo docker ps -a
```

This command lists all Docker containers, including running and stopped containers.

I confirmed that my previous Day 2 website container was no longer present. I also identified two PostgreSQL containers belonging to my MtaaSmart AI project and left them untouched.

## 3. Starting the Apache Container

Command:

```bash
sudo docker run -d \
  --name mary-volume-website \
  -p 8080:80 \
  -v "$(pwd):/usr/local/apache2/htdocs/" \
  httpd:2.4
```

### Explanation of the command

- `docker run`: Creates and starts a container.
- `-d`: Runs the container in detached mode (background).
- `--name mary-volume-website`: Assigns a name to the container.
- `-p 8080:80`: Maps port 8080 on my computer to port 80 inside the container.
- `-v`: Creates a bind mount between my project folder and the Apache web directory.
- `$(pwd)`: Returns the current working directory in Ubuntu.
- `/usr/local/apache2/htdocs/`: Apache's default website document directory.
- `httpd:2.4`: Uses the official Apache HTTP Server image.

## 4. Verifying the Container

Command:

```bash
sudo docker ps
```

The output confirmed that `mary-volume-website` was running and that port 8080 was mapped to container port 80.

## 5. Accessing the Website

I opened the website in my browser:

`http://localhost:8080`

The website loaded successfully through the Apache container.

## 6. Understanding the Bind Mount

A bind mount connects an existing directory on the host computer to a directory inside a container.

In this challenge, my project folder is connected to Apache's web directory.


This allows the container to access files directly from my local project directory. When I modify and save the local `index.html` file, Apache can serve the updated content immediately without rebuilding the Docker image or restarting the container.


**Evidence:** See `screenshots/01-website-before-edit.png`.



## 7. Live Website Editing Experiment

After starting the Apache container with a bind mount, I modified my local `index.html` file in VS Code.

I added two messages to the webpage to test whether changes made on my host machine would be reflected inside the running container.

I then refreshed `http://localhost:8080` in my browser.

### Observation

The updated content appeared immediately on the website. I did not rebuild the Docker image or restart the container.

### Why It Worked

The bind mount connects my local project directory to Apache's document root inside the container.

Because Apache is accessing the files through the mounted directory, it can serve the updated HTML file directly after I save my changes.

This demonstrates that bind mounts are useful during development because they allow me to edit files locally and see the changes quickly without rebuilding an image every time.

**Evidence:** `screenshots/02-website-after-edit.png`



## 8. Inspecting the Bind Mount

I used the Docker inspect command to examine the storage configuration of my running container.

Command:

```bash
sudo docker inspect mary-volume-website
```

### Inspection Results

The Mounts section confirmed the following:

- Type: bind
- Source: `/mnt/c/Users/user/OneDrive/Desktop/docker-day-2-custom-image-challenge`
- Destination: `/usr/local/apache2/htdocs`
- Read/Write: true

### Observation

Docker confirmed that my local project directory was mounted directly into Apache's document root.

This explains why changes made to my local HTML file appeared on the website immediately.

**Evidence:** `screenshots/03-docker-inspect-bind-mount.png`



## 9. Listing Docker-Managed Volumes

Command:

```bash
sudo docker volume ls
```

### Observation

Docker listed two existing named volumes:

- `mtaasmart_data`
- `mtaasmart_data_v2`

These volumes belong to my MtaaSmart AI project.

My Day 3 Apache website did not appear in the volume list because I used a bind mount instead of creating a Docker-managed volume.

### Key Learning


A bind mount connects a specific file or directory on the host computer to a path inside a container. A Docker named volume is managed by Docker and stores data independently of a container's lifecycle.

Both approaches allow data to persist beyond the lifetime of a container, but they differ in how storage is managed and accessed.

Both approaches allow data to persist beyond the lifetime of a container, but they manage storage differently.

**Evidence:** `screenshots/04-docker-volume-list.png`



## 10. Cleaning Up the Day 3 Container

First, I listed the running containers:

```bash
sudo docker ps
```

I identified my Apache container named `mary-volume-website`.

I then stopped it:

```bash
sudo docker stop mary-volume-website
```

Next, I removed the stopped container:

```bash
sudo docker rm mary-volume-website
```

### Verifying Container Removal

I used the following command to list all containers, including stopped containers:

```bash
sudo docker ps -a
```

This allowed me to verify that `mary-volume-website` was no longer listed.

### Verifying Host Files

I ran:

```bash
ls
```

The output confirmed that my project files were still available:

- Dockerfile
- README.md
- blog.md
- index.html
- reflection.md
- research.md
- screenshots/

### What I Learned

Removing a container does not delete files stored in a host directory connected through a bind mount.

My local project files remained available after the Apache container was removed.

I also preserved my MtaaSmart AI PostgreSQL containers and Docker volumes because they belong to a separate project.

**Evidence:** `screenshots/05-docker-cleanup-verification.png`
