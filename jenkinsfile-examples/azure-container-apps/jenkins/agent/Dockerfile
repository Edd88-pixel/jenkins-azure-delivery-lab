FROM jenkins/inbound-agent:3283.v92c105e0f819-1-jdk17

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl docker.io gnupg nodejs npm unzip \
    && curl -fsSL https://apt.releases.hashicorp.com/gpg \
      | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo "$VERSION_CODENAME") main" \
      > /etc/apt/sources.list.d/hashicorp.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends terraform \
    && curl -sSfL https://raw.githubusercontent.com/anchore/syft/main/install.sh \
      | sh -s -- -b /usr/local/bin v1.20.0 \
    && curl -sSfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh \
      | sh -s -- -b /usr/local/bin v0.59.1 \
    && rm -rf /var/lib/apt/lists/*

COPY --chown=jenkins:jenkins entrypoint.sh /usr/local/bin/lab-agent
RUN chmod +x /usr/local/bin/lab-agent

USER jenkins
ENTRYPOINT ["/usr/local/bin/lab-agent"]
