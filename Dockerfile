# Copyright (c) 2021, 2022, Oracle and/or its affiliates.
#
# Licensed under the Universal Permissive License v 1.0 as shown at https://oss.oracle.com/licenses/upl/
#

FROM mysql-operator-python-deps:3.13.12-amd64


RUN rpm -U http://repo.mysql.com/mysql80-community-release-el9.rpm \
  && microdnf update && echo "[main]" > /etc/dnf/dnf.conf \
  && microdnf install --enablerepo=mysql-tools-community -y glibc-langpack-en openssl mysql-shell-26.10.0.1 \
  && microdnf remove -y mysql80-community-release \
  && microdnf clean all

RUN groupadd -g27 mysql && useradd -u27 -g27 mysql

RUN mkdir /mysqlsh && chown 2 /mysqlsh

COPY mysqloperator/ /usr/lib/mysqlsh/python-packages/mysqloperator

RUN mysqlsh --pym compileall /usr/lib/mysqlsh/python-packages

USER 2

ENV HOME=/mysqlsh
