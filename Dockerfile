FROM nvcr.io/nvidia/l4t-jetpack:r36.4.0

# Set environment variables for GPU access
ENV LD_LIBRARY_PATH=/usr/local/cuda/lib64:/usr/lib/aarch64-linux-gnu/tegra:/usr/lib/aarch64-linux-gnu:$LD_LIBRARY_PATH
ENV PATH=/usr/local/cuda/bin:$PATH
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    python3-pip \
    libhdf5-serial-dev \
    hdf5-tools \
    libhdf5-dev \
    zlib1g-dev \
    zip \
    libjpeg8-dev \
    liblapack-dev \
    libblas-dev \
    gfortran \
    vim \
    cups \
    libcups2-dev \
    python3-dev \
    python3-tk \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m pip install --upgrade pip

# Force the install of the NVIDIA-specific wheel for JetPack 6
# Pinned to 2.16.1 which is the stable target for JP 6.1
RUN pip3 install --extra-index-url https://developer.download.nvidia.com/compute/redist/jp/v61 \
    tensorflow==2.16.1+nv24.08

# Ensure NumPy doesn't break things
RUN pip3 install "numpy<2.0"
RUN pip3 install "pandas<2.0"
RUN pip3 install "scikit-learn"
RUN pip3 install "pycups"
RUN pip3 install "reportlab"
WORKDIR /data/horse_code
CMD ["python3", "-c", "import tensorflow as tf; print('Version:', tf.__version__); print('GPUs:', tf.config.list_physical_devices('GPU'))"]
