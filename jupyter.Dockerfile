FROM jupyter/pyspark-notebook:latest

USER root

# Install additional dependencies
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Switch back to jovyan user
USER jovyan

WORKDIR /home/jovyan/work