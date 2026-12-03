# Copyright (c) 2021, 2023, Oracle and/or its affiliates.
#
# Licensed under the Universal Permissive License v 1.0 as shown at https://oss.oracle.com/licenses/upl/
#

FROM python:3.13.12-slim AS pip-stage

COPY requirements.txt .

# we need --no-deps because we need urllib3 @ 2.6.2 because of cves, which is not supported officially by k8s
# "kubernetes 34.1.0 depends on urllib3<2.4.0 and >=1.24.2"
# when k8s officially support it, we need to remove --no-deps. --no-deps should be used with care
RUN python -m pip install --target=/tmp/site-packages -r requirements.txt --no-deps

FROM container-registry.oracle.com/os/oraclelinux:9-slim

COPY --from=pip-stage /tmp/site-packages /usr/lib/mysqlsh/python-packages
