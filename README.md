# net2008-pa3: containerized log summary pipeline

Turns `data/access.log` into `summary.json` and `summary.xml` and publishes them on a web page.
Docker runs the provided `logsum.py`, Terraform creates the network, volume and two containers,
and Ansible configures `pa3-report` as an nginx web server.

## Install
Docker (with WSL integration on Windows), Terraform, Ansible with the `community.docker` collection, Python 3.

## Run
    ./run.sh destroy   # start from a clean state
    ./run.sh           # build, apply, configure, check
Then open http://localhost:8800. Results are saved in `evidence/`.
