# Copyright (c) 2021, 2022, Oracle and/or its affiliates.
#
# Licensed under the Universal Permissive License v 1.0 as shown at https://oss.oracle.com/licenses/upl/
#

FROM python:3.13.12-slim AS pip-stage

COPY docker-deps/requirements.txt .

# urllib3 is pinned independently of kubernetes' declared upper bound.
RUN python -m pip install --target=/tmp/site-packages -r requirements.txt --no-deps

FROM container-registry.oracle.com/os/oraclelinux:9-slim

COPY --from=pip-stage /tmp/site-packages /usr/lib/mysqlsh/python-packages


RUN rpm -U https://repo.mysql.com/mysql80-community-release-el9.rpm \
    && microdnf update -y \
    && echo "[main]" > /etc/dnf/dnf.conf \
    && microdnf install -y \
        --enablerepo=mysql-tools-innovation-community \
        glibc-langpack-en \
        openssl \
        mysql-shell-26.10.0.1-1.el9 \
    && microdnf remove -y mysql80-community-release \
    && microdnf clean all
    
RUN groupadd -g27 mysql && useradd -u27 -g27 mysql

RUN mkdir /mysqlsh && chown 2 /mysqlsh

COPY mysqloperator/ /usr/lib/mysqlsh/python-packages/mysqloperator

RUN mysqlsh --pym compileall /usr/lib/mysqlsh/python-packages

USER 2

ENV HOME=/mysqlsh
