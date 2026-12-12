# HE-color-standardization

MATLAB demonstration of ICC profile application and RGB re-encoding for computational pathology.

## Overview

This repository provides MATLAB demonstration code for applying a scanner-specific ICC profile and re-encoding the resulting device-independent colorimetric values using predefined target RGB encodings.

## Files

- `apply_scanner_icc_and_reencode.m`: MATLAB demonstration code.
- `input_images/sample_patch.png`: Sample input image.

## Usage

Prepare a compatible scanner ICC profile and specify the input image and ICC profile paths in the MATLAB script.

Scanner ICC profiles and profile-generation code are not included in this repository.

## Data availability

The nuclear-analysis metrics and PDAC prediction scores are available in Zenodo:

https://doi.org/10.5281/zenodo.25111271

## Code availability

Version v1.0.0 of this repository is archived in Zenodo:

https://doi.org/10.5281/zenodo.25113606

## License

MIT License.
