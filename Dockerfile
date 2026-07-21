FROM amazonlinux:2

RUN yum update -y && \
    yum install -y httpd

# Copy your HTML file into Apache folder
COPY bootcamp.html /var/www/html/

EXPOSE 80

CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]


apiVersion: apps/v1
kind: Deployment
metadata:
  name: bootcamp-deployment
  namespace: bootcamp-ns
spec:
  replicas: 2
  selector:
    matchLabels:
      app: bootcamp
  template:
    metadata:
      labels:
        app: bootcamp
    spec:
      containers:
      - name: bootcamp
        image: 848004113365.dkr.ecr.ap-south-1.amazonaws.com/bootcamp-registry:latest
        ports:
        - containerPort: 80