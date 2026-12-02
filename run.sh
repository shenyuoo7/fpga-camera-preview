#!/bin/sh
set -eu
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -f "$build/test.vvp"; rmdir "$build"' EXIT
iverilog -g2012 -s tb_axis_horizontal_edge -o "$build/test.vvp" axis_horizontal_edge.sv tb_axis_horizontal_edge.sv
vvp "$build/test.vvp"
