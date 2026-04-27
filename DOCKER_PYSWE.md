# Running pySWE with Docker

Docker is the easiest way to share this project when you want to avoid local dependency and compiler issues.

## 0. Prerequisite

Install Docker Desktop and make sure Docker is running before building the image.

You can check with:

```bash
docker --version
docker info
```

## 1. Build the image

From the project root:

```bash
docker build -t pyswe .
```

This image installs:

- Python 3.9
- FFTW system libraries
- `numpy==1.26.4`
- `shtns`
- `matplotlib`
- `seaborn`
- `netCDF4`
- `scipy`
- `xarray`

## 2. Run the default example

```bash
docker run --rm -it -v "$(pwd)/pySWE/output:/app/pySWE/output" pyswe
```

That runs:

```bash
python testGill.py
```

from inside `pySWE/codes`, and writes output files into your local `pySWE/output/` folder.

## 3. Run a different example

```bash
docker run --rm -it -v "$(pwd)/pySWE/output:/app/pySWE/output" pyswe python testMoistGill.py
```

Other examples:

```bash
docker run --rm -it -v "$(pwd)/pySWE/output:/app/pySWE/output" pyswe python testGillIVP.py
docker run --rm -it -v "$(pwd)/pySWE/output:/app/pySWE/output" pyswe python testVrtMatsuno.py
```

## 4. Open a shell inside the container

```bash
docker run --rm -it -v "$(pwd)/pySWE/output:/app/pySWE/output" --entrypoint /bin/sh pyswe
```

## Notes

- The image defaults to running from `/app/pySWE/codes`, so the example scripts can resolve local imports like `import sphTrans`.
- The bind mount keeps model output on the host machine instead of only inside the container.
- The first build may take a little while because `shtns` is compiled during image creation.
- The example scripts overwrite existing output files in `pySWE/output/`, so rerunning the same case replaces the old NetCDF file.
