# This command creates a local registry
docker run -d -p 5000:5000 --restart=always --name local-registry registry:2

# This command pulls the busybox image from docker hub and pushes it to the local registry
docker pull busybox
docker tag busybox localhost:5000/my-busybox
docker push localhost:5000/my-busybox

# You should be able to see the container in your local registry using the following command
curl http://localhost:5000/v2/_catalog