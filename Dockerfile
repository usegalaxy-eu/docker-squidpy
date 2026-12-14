# Use an official Python runtime as a parent image (Python >=3.13 required by anndata==0.14.0)
FROM python:3.13-slim

# Set environment variables to avoid interactive prompts during build
ENV DEBIAN_FRONTEND=noninteractive

# Install build tools and zip/unzip utilities for SpatialData archives
RUN apt-get update && apt-get install -y \
    build-essential \
    zip \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory in the container
WORKDIR /workspace

# Upgrade pip and install squidpy[leiden] 1.8.4 (includes igraph, leidenalg, spatialleiden) with pinned anndata 0.14.0
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir "squidpy[leiden]==1.8.4" anndata==0.14.0

# Set the default command to open a bash shell
CMD ["/bin/bash"]