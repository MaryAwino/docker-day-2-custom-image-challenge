
# Day 2 Docker Challenge — Reflection

## 1. What I Learned

Through this challenge, I gained practical experience creating and managing custom Docker images and containers.

Some of the key things I learned include:

- How to write a Dockerfile using `FROM` and `COPY` instructions.
- How to build a custom Docker image using `docker build`.
- How to run a container in detached mode.
- How to map container ports to access a website through a browser.
- How to inspect files inside a running container.
- How to stop and remove containers and Docker images.
- How changes to application files affect Docker images and containers.

I also gained a better understanding of the relationship between Docker images, containers, and Dockerfiles.



## 2. The Most Challenging Part

The most challenging part of this challenge was understanding why changes made to my original HTML file did not immediately appear on the website running inside the Docker container.

Initially, I expected the running website to reflect the changes automatically. However, I learned that Docker had already copied the original HTML file into the image during the build process.

I solved this by rebuilding the Docker image and recreating the container. After that, the updated webpage appeared successfully in my browser.

This experience helped me understand the importance of rebuilding images when application files change.



## 3. How I Solved the Challenge

I approached the challenge step by step, following the Docker workflow.

First, I created a simple HTML webpage and wrote a Dockerfile using the official Apache HTTP Server image.

Next, I built my custom image and ran a container with port mapping to make the website accessible through my browser.

When I encountered the issue with updating my webpage, I investigated the behaviour and learned that changes to the original files do not automatically update an existing image.

I rebuilt the image, recreated the container, and verified that the updated webpage was working correctly.

Finally, I stopped and removed the container and deleted my custom image to complete the cleanup process.



## 4. What I Want to Learn Next

After completing this challenge, I would like to explore more advanced Docker concepts, including:

- Writing more advanced Dockerfiles.
- Using Docker volumes to persist application data.
- Understanding Docker networks and container communication.
- Using Docker Compose to manage multiple containers.
- Building and deploying containerised applications in cloud environments.
- Integrating Docker into CI/CD pipelines.

I look forward to applying these skills in more advanced DevOps and cloud engineering projects.

## Final Reflection

This challenge strengthened my confidence in using Docker through hands-on practice. It helped me move beyond understanding Docker commands theoretically to building, running, testing, and managing my own custom Docker image.

Every practical challenge is another opportunity to grow as a Cloud and aspiring DevOps Engineer.


---

# Day 3 Docker Challenge — Reflection

## 1. What I Learned

Through this challenge, I learned how Docker bind mounts allow files on my host computer to be shared with a running container.

Some of the key things I learned include:

- How to start an Apache container using a bind mount.
- How to connect my local project directory to the Apache document directory.
- How to edit my HTML file in VS Code and see changes immediately in the browser.
- How to use `docker inspect` to verify a bind mount configuration.
- How to list Docker-managed volumes using `docker volume ls`.
- Why files on my host computer remain available after a container is removed.

## 2. The Most Interesting Part

The most interesting part was editing my HTML file while the Apache container was running and seeing the changes appear immediately after refreshing my browser.

Unlike Day 2, I did not need to rebuild my Docker image or recreate the container. The bind mount allowed the container to access the updated file directly from my computer.

## 3. What I Learned About Docker Storage

I learned that Docker provides different ways to make files available to containers.

A bind mount connects a specific host directory or file to a container path. A named volume is managed by Docker and can store data independently of a container.

I also understood the difference between the Dockerfile `COPY` instruction and a bind mount. `COPY` places files into an image during the build process, while a bind mount shares files between the host and container at runtime.

## 4. Challenges and How I Solved Them

I had to understand how Docker connects my local project directory to the Apache web server's document directory.

I used `docker inspect` to examine the mount configuration and confirm the source, destination, and read/write permissions.

I also carefully stopped and removed only my challenge container, leaving my other project containers and volumes untouched.

## 5. What I Want to Learn Next

I would like to explore:

- Creating and managing named Docker volumes.
- Using volumes to persist database data.
- Understanding Docker networks.
- Managing multiple services with Docker Compose.
- Applying Docker storage concepts to real-world cloud and DevOps projects.

## Final Reflection

Day 3 helped me understand that containers do not always need files copied into their images. Bind mounts provide a convenient way to work with changing application files during development.

This challenge has strengthened my understanding of Docker storage and given me practical experience with a development workflow used in containerised applications.