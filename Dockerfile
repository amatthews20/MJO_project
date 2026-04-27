FROM python:3.9-slim AS builder

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    pkg-config \
    libfftw3-dev \
    gfortran \
    libnetcdf-dev \
    && rm -rf /var/lib/apt/lists/*

RUN python -m pip install --user --upgrade "pip<25" "setuptools<70" wheel
RUN python -m pip install --user "numpy==1.26.4"
RUN python -m pip install --user matplotlib seaborn scipy xarray netCDF4

# Install a known-working shtns version and fail the image build if it is unavailable.
RUN python -m pip install --user --no-build-isolation --no-cache-dir "shtns==3.7.3"

FROM python:3.9-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV MPLCONFIGDIR=/tmp/matplotlib

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    libfftw3-bin \
    libfftw3-double3 \
    gfortran \
    libnetcdf22 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /root/.local /root/.local
ENV PATH=/root/.local/bin:$PATH

COPY pySWE /app/pySWE

WORKDIR /app/pySWE/codes

CMD ["python", "testGill.py"]
