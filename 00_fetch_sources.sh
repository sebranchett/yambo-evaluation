#!/bin/bash

YAMBO_VERSION=5.3.0
PROJ=${PWD}/yambo-$YAMBO_VERSION

umask 022

# download the Yambo software and untar
curl -fL -o "yambo-$YAMBO_VERSION.tar.gz" "https://github.com/yambo-code/yambo/archive/refs/tags/$YAMBO_VERSION.tar.gz"
mkdir -p $PROJ
tar zxf yambo-$YAMBO_VERSION.tar.gz -C $PROJ --strip-components=1

# download the external library software that Yambo depends on
cd $PROJ
make download
# yaml-0.2.2 is missing from Yambo's mirror (yambo-libraries/external)
curl -fL -o lib/archive/yaml-0.2.2.tar.gz https://pyyaml.org/download/libyaml/yaml-0.2.2.tar.gz
