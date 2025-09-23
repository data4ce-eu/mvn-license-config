#!/bin/bash

find ../*/ -name pom.xml | xargs git checkout

# ignore any failures
exit 0