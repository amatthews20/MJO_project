# pySWE Setup for Colleagues

This project is easiest to run with Conda, because the core dependency stack includes native scientific libraries (`fftw` and `shtns`).

On Apple Silicon Macs, `shtns` may not be available as a Conda package, so the setup below installs everything else with Conda and then installs `shtns` with `pip` inside the Conda environment.

## 1. Install Conda

If you do not already have Conda, install one of these:

- Miniforge: https://github.com/conda-forge/miniforge
- Miniconda: https://www.anaconda.com/docs/getting-started/miniconda/main

Miniforge is a good default because this environment uses `conda-forge`.

## 2. Create the environment

From the project folder, run:

```bash
conda env create -f environment.yml
```

## 3. Activate the environment

```bash
conda activate pyswe
```

## 4. Install `shtns`

Run this after activating the environment:

```bash
export FFTW_DIR="$CONDA_PREFIX"
export PKG_CONFIG_PATH="$CONDA_PREFIX/lib/pkgconfig"
export CFLAGS="-I$CONDA_PREFIX/include"
export LDFLAGS="-L$CONDA_PREFIX/lib -Wl,-rpath,$CONDA_PREFIX/lib"
python -m pip install --no-build-isolation --no-cache-dir shtns
```

This forces the `shtns` build to use the active Conda environment's `fftw`, headers, and pinned NumPy, which avoids the build problems we hit earlier.

## 5. Run an example

The example scripts are designed to be run from the `pySWE/codes` directory:

```bash
cd pySWE/codes
python testGill.py
```

Other examples:

```bash
python testGillIVP.py
python testVrtMatsuno.py
python testMoistGill.py
```

## 6. Output location

The example scripts write their NetCDF output into:

```text
pySWE/output/
```

## Notes

- This environment pins `numpy` to the 1.26 series for compatibility with `shtns` and the existing code.
- The setup expects Conda packages to come from `conda-forge`.
- `shtns` is installed with `pip` after activation.
- If `shtns` still fails to build, verify that `python -c "import numpy; print(numpy.__version__)"` reports a `1.26.x` version before retrying.
- If Conda says the environment already exists, remove it with:

```bash
conda env remove -n pyswe
```

and then create it again.
