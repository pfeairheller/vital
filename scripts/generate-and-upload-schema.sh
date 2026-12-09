#!/bin/bash

vital schema generate --dir schema/ --oobi oobi/
vital schema generate --dir schema/GLEIF --oobi oobi/GLEIF
s3cmd sync ./oobi/ s3://healthkeri-schema/oobi/ --acl-public --mime-type=application/json