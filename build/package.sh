#!/bin/bash

docker run --rm -v $PWD/release:/work -w /work \
  --user=$(id -u):$(id -g)  \
  lrdevops/fpm \
  fpm -s dir -t rpm -n log_detector -v 1.0.0 log_detector.linux.amd64=/usr/local/bin/log_detector