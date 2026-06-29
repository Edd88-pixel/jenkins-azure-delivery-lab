# Azure Container Apps declarative delivery

This original example shows a defensible Jenkins delivery path from source to
Azure Container Apps.

## Pipeline gates

1. Install dependencies and run Node.js tests.
2. Format and validate Terraform without contacting Azure.
3. Build an immutable container image.
4. Generate a CycloneDX SBOM with Syft.
5. Fail on high or critical image vulnerabilities with Trivy.
6. Optionally create an Azure plan when `RUN_AZURE_PLAN=true`.
7. Deploy only when `DEPLOY_TO_AZURE=true`, on `main`, after manual approval.

The optional Azure stages expect a Jenkins username/password credential named
`azure-service-principal`: username is the application/client ID and password
is the client secret. Set `ARM_TENANT_ID` and `ARM_SUBSCRIPTION_ID` as protected
Jenkins environment variables. For a production installation, prefer a
short-lived workload identity integration over client secrets.

## Local Jenkins

```bash
cd jenkins
docker compose up --build
```

Open `http://localhost:8080`. JCasC creates an `azure-container-apps-lab`
pipeline pointing at this repository. Replace the placeholder repository URL
in `controller/casc.yaml` if working from another fork. The agent polls the
controller until JCasC has created its node, retrieves its JNLP secret with the
local administrator account, and then connects over WebSocket.

The local credentials in `compose.yaml` are development-only. Never expose
this controller to an untrusted network.
