#!/bin/sh

chmod u+x projman.sh
ln -sf "$(pwd -P)/projman.sh" "${HOME}/.local/bin/projman"

mkdir "${HOME}/.projman"
mkdir "${HOME}/.projman/index"
cp default/help.txt default/projman.conf "${HOME}/.projman"
