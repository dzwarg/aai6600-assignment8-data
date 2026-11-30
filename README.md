# aai6600-assignment8-data
Supporting data for Assignment 8 of Applied AI.

## Contents

This file documents the data used for Assignment 8 for AAI 6600.

 1. austell_roads.osm
 2. austell_buildings.osm
 3. depots.geojson
 4. shelters.geojson

## austell_roads.osm

This file is a geographic extract of highway nodes only in an 8 mile x 8 mile bounding box around the center of the study area [(33.7500,-84.7038],[33.8660,-84.5642)].

This file was downloaded from the Overpass API, using the following `curl` command:
```bash
curl -v -X POST https://overpass-api.de/api/interpreter \
  -H "Accept: application/osm3s+xml" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -H "User-Agent: osm-road-extractor/1.0" \
  --data-urlencode 'data=[out:xml][timeout:60];way["highway"~"^(motorway|trunk|primary|secondary|tertiary|unclassified|residential|motorway_link|trunk_link|primary_link|secondary_link|tertiary_link)$"](33.7500,-84.7038,33.8660,-84.5642);out body;>;out skel qt;' \
  -o austell_roads.osm
```

## austell_buildings.osm

This file is a geographic extract of the building outlines in an 8 mile x 8 mile bounding box around the center of the study area [(33.7500,-84.7038),(33.8660,-84.5642)].

This file was downloaded from the Overpass API, using the following ‘curl’ command:
```bash
curl -v -X POST "https://overpass-api.de/api/interpreter" \
  -H "Accept: */*" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -H "User-Agent: osm-road-extractor/1.0" \
  --data-urlencode 'data=[out:xml][timeout:90];(way["building"](33.7500,-84.7038,33.8660,-84.5642);relation["building"](33.7500,-84.7038,33.8660,-84.5642););out body;>;out skel qt;' \
  -o austell_buildings.osm
```

## depots.geojson

This contains a list of 8 simulated relied supply depots around the study area. Each depot is snapped to an OSM vertex, and the `osm_id` is the ID of the way the vertex is on.

## shelters.geojson

This contains a list of 9 simulated relief shelters around the study area. Each shelter is snapped to an OSM vertex, and the `osm_id` is the ID of the way the vertex is on.

## Data & Licensing

The geographic data included in `*.osm` files is derived from [OpenStreetMap](https://www.openstreetmap.org/copyright) (© OpenStreetMap contributors) and is licensed under the [Open Data Commons Open Database License (ODbL) 1.0](https://opendatacommons.org).

A copy of the ODBL is available at [ODBL-LICENSE](./ODBL-LICENSE).

# Date

These files were retrieved on 2026-11-30.




