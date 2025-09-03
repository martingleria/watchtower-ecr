FROM golang:1.23

ENV CGO_ENABLED=0
ARG ECR_HELPER_VERSION=v0.10.1

# Installs the binary into /go/bin
RUN go install github.com/awslabs/amazon-ecr-credential-helper/ecr-login/cli/docker-credential-ecr-login@${ECR_HELPER_VERSION}

WORKDIR /go/bin

