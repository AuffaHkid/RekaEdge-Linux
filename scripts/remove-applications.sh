#!/bin/bash
set -e

apt-get purge \
'libreoffice*' \
'thunderbird*' \
'rhythmbox*' \
totem totem-common

echo "Default application removal completed."
