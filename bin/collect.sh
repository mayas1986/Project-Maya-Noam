#!/bin/bash
date_today=$(date -u +%Y-%m-%d)
time_now=$(date -u +%H%M)
folder="raw/$date_today"
file="$folder/$time_now.json"
temp_file="temp_$date_today-$time_now.json"

mkdir -p "$folder"

response_code=$(curl -sS -fL \
--retry 3 --retry-delay 5 \
--max-time 60 \
--user-agent "Project-Maya-Noam/1.0 \
(Maya Shapira and Noam Barkai; \
maya.shapira01@post.runi.ac.il; \
noam.barkai@post.runi.ac.il; \
+https://github.com/mayas1986/Project-Maya-Noam) curl" \
"http://gisn.tel-aviv.gov.il/ArcGIS/rest/services/IView2/MapServer/970/query?where=1%3D1&outFields=*&returnGeometry=false&f=pjson" -o "$temp_file" \
-w "%{http_code}")

curl_status=$?

if [ "$curl_status" -eq 0 ] && [ "$response_code" -eq 200 ] && [ -s "$temp_file" ] \
&& jq -e '.features | (type == "array" and length > 0)' "$temp_file" > /dev/null; then
	mv -n "$temp_file" "$file"
	if [ "$?" -ne 0 ] || [ -e "$temp_file" ]; then
		echo "Error: File was not moved"
		rm -f "$temp_file"
		exit 1
	fi
else
	echo "Error: Data collection failed"
	rm -f "$temp_file"
	exit 1
fi
