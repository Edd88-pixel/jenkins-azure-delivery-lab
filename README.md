# Jenkins Azure Delivery Lab

This fork adds a complete, security-gated delivery example for Azure Container
Apps to the Jenkins community's Pipeline examples.

## Original extensions in this fork

The new `jenkinsfile-examples/azure-container-apps/` lab includes:

- a declarative Jenkins pipeline with tests, Terraform validation, container
  build, SBOM generation, Trivy scanning, and protected Azure stages;
- a minimal Node.js health endpoint and unit tests;
- Terraform for Azure Container Apps, ACR, managed identity, and Log Analytics;
- a reproducible Jenkins Configuration as Code controller and Docker agent.

Azure planning and deployment are disabled by default. Deployment additionally
requires the `main` branch and a human `input` approval.

## Upstream and original work

This repository is a transparent fork of
[`jenkinsci/pipeline-examples`](https://github.com/jenkinsci/pipeline-examples).
The Jenkins project and its contributors created the original Pipeline
examples. Eddy Marc added the Azure Container Apps delivery lab, its
infrastructure, security gates, tests, and local JCasC environment. The
upstream MIT license is preserved in `LICENSE.txt`.

## Upstream layout

The repository is broken up into four directories currently:

* *pipeline-examples* - for general Pipeline examples.
* *global-library-examples* - for examples of how to write and use the global library on a Jenkins master.
* *jenkinsfile-examples* - for examples of using `Jenkinsfile`s checked into repositories.
* *docs* - for documentation, guides and other non-code content.

Please put your script into its own directory under the appropriate directory above, with a README.md file included explaining what your script does or shows. Make sure your script is commented so that others can understand how it works, why it works, etc.

## License

All contributions are under the MIT license, like Jenkins itself.

## Pull requests

We want them!

## External resources

* [Pipeline scripts collection of the Docker team](https://github.com/docker/jenkins-pipeline-scripts)
* [Pipeline scripts collection of the Fabric8 team](https://github.com/fabric8io/jenkins-pipeline-library)
* [Pipeline scripts collection of the Funkwerk](https://github.com/funkwerk/jenkins-workflow)
