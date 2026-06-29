# ==========================================
# STAGE 1: Build / Initial Processing
# ==========================================
FROM  image-registry.openshift-image-registry.svc:5000/test-buildcfg/imgdoc:latest AS stage1
WORKDIR /app

RUN echo "Starting Stage 1 processing..." && \
    date > timestamp.txt

# Introduce the 60-minute (3600 seconds) delay
RUN echo "Pausing build for 60 minutes..." && \
    sleep 3600 && \
    echo "Stage 1 finished."

# ==========================================
# STAGE 2: Final Image
# ==========================================
FROM image-registry.openshift-image-registry.svc:5000/test-buildcfg/imgfile:latest AS stage2
WORKDIR /root/

# Copy the artifacts from Stage 1
COPY --from=stage1 /app/timestamp.txt .

CMD ["cat", "timestamp.txt"]
