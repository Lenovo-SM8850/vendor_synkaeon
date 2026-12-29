#!/usr/bin/env python3
# -*- coding: utf-8 -*-

# SPDX-FileCopyrightText: 2025 The Evolution X Project
# SPDX-License-Identifier: Apache-2.0

import argparse
import os
import hashlib
import json

def generate_json(target_device, product_out, file_name, build_variant):
    output = os.path.join(product_out, f"{target_device}.json")

    package = os.path.join(product_out, file_name)
    buildprop = os.path.join(product_out, "system", "build.prop")

    # Maintainer and device details live in devices/<codename>.json of the OTA repository.
    json_data = {
        "response": [
            {
                "filename": file_name,
                "download": "",
                "timestamp": get_timestamp_from_buildprop(buildprop),
                "md5": get_checksum(package, 'md5'),
                "sha256": get_checksum(package, 'sha256'),
                "size": os.path.getsize(package),
                "version": file_name.split('-')[4],
                "buildtype": build_variant
            }
        ]
    }

    with open(output, 'w') as f:
        json.dump(json_data, f, indent=2)
        f.write('\n')

def get_timestamp_from_buildprop(buildprop_path):
    with open(buildprop_path, 'r') as f:
        for line in f:
            if "ro.system.build.date.utc" in line:
                return int(line.split('=')[1].strip())
    return 0

def get_checksum(file_path, checksum_type='md5'):
    if checksum_type == 'md5':
        return calculate_md5(file_path)
    elif checksum_type == 'sha256':
        return calculate_sha256(file_path)

def calculate_md5(file_path):
    hash_md5 = hashlib.md5()
    with open(file_path, "rb") as f:
        for chunk in iter(lambda: f.read(4096), b""):
            hash_md5.update(chunk)
    return hash_md5.hexdigest()

def calculate_sha256(file_path):
    hash_sha256 = hashlib.sha256()
    with open(file_path, "rb") as f:
        for chunk in iter(lambda: f.read(4096), b""):
            hash_sha256.update(chunk)
    return hash_sha256.hexdigest()

def main():
    parser = argparse.ArgumentParser(description="Generate a JSON file for OTA.")
    parser.add_argument("target_device", help="Target device name")
    parser.add_argument("product_out", help="Product output directory")
    parser.add_argument("file_name", help="File name for OTA")
    parser.add_argument("build_variant", help="Build variant")

    args = parser.parse_args()
    generate_json(args.target_device, args.product_out, args.file_name, args.build_variant)

if __name__ == "__main__":
    main()
