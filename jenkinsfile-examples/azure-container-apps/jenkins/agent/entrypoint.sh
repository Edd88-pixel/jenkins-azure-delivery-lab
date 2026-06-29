#!/bin/sh
set -eu

jnlp_url="${JENKINS_URL%/}/computer/${JENKINS_AGENT_NAME}/jenkins-agent.jnlp"

until jnlp="$(curl --fail --silent --show-error \
  --user "${JENKINS_ADMIN_ID}:${JENKINS_ADMIN_PASSWORD}" \
  "$jnlp_url")"; do
  echo "Waiting for Jenkins controller and JCasC node configuration..."
  sleep 5
done

secret="$(printf '%s' "$jnlp" | sed -n 's:.*<argument>\([^<]*\)</argument>.*:\1:p' | head -n 1)"

if [ -z "$secret" ]; then
  echo "Unable to extract the inbound agent secret from Jenkins." >&2
  exit 1
fi

exec /usr/local/bin/jenkins-agent \
  -url "$JENKINS_URL" \
  -webSocket \
  "$secret" \
  "$JENKINS_AGENT_NAME"
