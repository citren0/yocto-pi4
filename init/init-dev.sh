#!/bin/bash

# Grab dependencies and cli utils.
cd /home/user

git clone -b scarthgap https://github.com/agherzan/meta-raspberrypi || true
git clone -b scarthgap git://git.yoctoproject.org/poky || true
git clone -b scarthgap https://github.com/openembedded/meta-openembedded || true

source poky/oe-init-build-env build-rpi

# Drop me into a shell.
/bin/bash