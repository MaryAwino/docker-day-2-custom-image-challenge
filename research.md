
# Docker Research Questions

## 1. What Is the Difference Between a Docker Image and a Docker Container?

A Docker image is a read-only template that contains an application, its dependencies, and configuration required to run the application.

A Docker container is an instance of a Docker image. It provides an isolated environment where an application runs.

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
