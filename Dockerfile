FROM debian:bookworm-slim

# Install required application packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \ 
    netcat-openbsd \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Add the location of fortune and cowsay commands
ENV PATH="/usr/games:${PATH}"

# Create application directory
WORKDIR /app

# Copy Wisecow source code
COPY wisecow.sh .

# Make application directory writable by non-root user
RUN chmod +x wisecow.sh \
    && useradd -m appuser \
    && chown -R appuser:appuser /app

# Run application as non-root user
USER appuser

# Application port
EXPOSE 4499

# Start Wisecow
CMD ["bash", "wisecow.sh"]
