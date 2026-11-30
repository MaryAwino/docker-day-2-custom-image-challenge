# Building My First Custom Docker Image 🐳

Today, I took another step in my DevOps journey by building my first custom Docker image.

Using a Dockerfile, I started with the official Apache HTTP Server image, copied my personal HTML webpage into it, and built a custom image. I then launched a container and successfully accessed my website through my browser.

One of my biggest learning moments came when I modified my HTML file after building the image. The changes did not appear immediately, teaching me that I needed to rebuild the image and recreate the container.

This challenge gave me practical experience with Dockerfiles, images, containers, port mapping, and container management.

Every hands-on project brings me closer to becoming a confident Cloud and DevOps Engineer. 🚀



# Day 3: Exploring Docker Volumes and Live Website Editing 🐳

Today, I learned how Docker bind mounts make website development easier.

I launched an Apache container using a bind mount to connect my project folder on my computer to the web server's document directory. I then edited my HTML file in VS Code and refreshed my browser. The changes appeared immediately without rebuilding the Docker image or restarting the container!

I also used `docker inspect` to examine the bind mount configuration and learned how Docker connects host files to a container.

One important lesson was understanding the difference between copying files into an image using `COPY` and sharing files through a bind mount. I also confirmed that my original project files remained available after removing the container.

This hands-on experience has helped me understand how Docker supports efficient development workflows. 🚀