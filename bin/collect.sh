#!/bin/bash
date_today=$(date -u +%Y-%m-%d)
time_now=$(date -u +%H%M)
folder="raw/$date_today"
file="$folder/$time_now.json"

mkdir -p "$folder"

curl -sS -fL "http://gisn.tel-aviv.gov.il/ArcGIS/rest/services/IView2/MapServer/970/query?where=1%3D1&outFields=*&returnGeometry=false&f=pjson" > "$file"
