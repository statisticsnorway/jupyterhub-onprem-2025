#!/bin/bash

requirements_file="/tmp/requirements.txt"

# Read each line from the requirements file and install packages
# This allows snyk to scan for vulnerabilities
# And dependabot can be used to keep packages up to date
# --global: image build runs as root with HOME owned by jovyan, which current
# pipx rejects. Binaries land in /usr/local/bin for every notebook user.
while IFS= read -r package || [ -n "$package" ]; do
    python -m pipx install --global "$package"
done < "$requirements_file"
