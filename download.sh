#!/bin/sh -ex

curl -v -X POST https://overpass-api.de/api/interpreter \
  -H "Accept: application/osm3s+xml" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -H "User-Agent: osm-road-extractor/1.0" \
  --data-urlencode 'data=[out:xml][timeout:60];way["highway"~"^(motorway|trunk|primary|secondary|tertiary|unclassified|residential|motorway_link|trunk_link|primary_link|secondary_link|tertiary_link)$"](33.7500,-84.7038,33.8660,-84.5642);out body;>;out skel qt;' \
  -o austell_roads.osm

curl -v -X POST "https://overpass-api.de/api/interpreter" \
  -H "Accept: */*" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -H "User-Agent: osm-road-extractor/1.0" \
  --data-urlencode 'data=[out:xml][timeout:90];(way["building"](33.7500,-84.7038,33.8660,-84.5642);relation["building"](33.7500,-84.7038,33.8660,-84.5642););out body;>;out skel qt;' \
  -o austell_buildings.osm
