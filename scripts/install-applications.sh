#!/bin/bash
set -e

apt-get -o Acquire::ForceIPv4=true update

DEBIAN_FRONTEND=noninteractive apt-get install -y \
arduino \
mosquitto \
mosquitto-clients \
wireshark \
geany \
minicom \
sqlitebrowser \
gnuplot-qt

echo "IoT applications installation completed."
