# Pinned to a dated Jupyter Docker Stacks build (Notebook 7.6.5 / JupyterLab 4.6.6 / Python 3.13).
# The old Docker Hub jupyter/* images stopped receiving updates in 2023; current builds live on quay.io.
FROM quay.io/jupyter/base-notebook:2026-11-16
LABEL author="Nithish Raghunandanan"
# Install the Couchbase SDK into the notebook's conda environment.
# The SDK ships prebuilt manylinux wheels, so no compiler toolchain or apt packages are needed.
# Installing as the notebook user (the base image's default) keeps /opt/conda owned by jovyan.
USER $NB_UID
RUN pip install --no-cache-dir couchbase python-dotenv
ENV JUPYTER_ENABLE_LAB=yes
