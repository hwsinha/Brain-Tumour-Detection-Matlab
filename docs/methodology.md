
# Methodology

## 1. Image Acquisition
An individual brain MRI image is selected using MATLAB's file selection dialog.

## 2. Grayscale Conversion
RGB images are converted into grayscale using rgb2gray(). Images already in grayscale are retained.

## 3. Noise Reduction
A 3 × 3 median filter is applied using medfilt2() to reduce noise while preserving image structures.

## 4. Threshold-Based Segmentation
Otsu's global thresholding method is applied using imbinarize() to generate a binary image.

## 5. Morphological Processing
Small connected objects containing fewer than 50 pixels are removed using bwareaopen().

The binary image is then complemented using imcomplement().

## 6. Connected Component Analysis
Connected components are identified using bwconncomp().

The regionprops() function extracts:
- Area
- BoundingBox
- Centroid

## 7. Largest Region Selection
The component with the largest area is selected as the candidate region.

## 8. Area-Based Heuristic
A manually defined threshold of 2,000 pixels is used to categorize the detected region as either benign or malignant.

This is a demonstration heuristic and is not a medically validated tumour classification method.

## 9. Area Estimation
The affected area percentage is calculated as:

Affected Area (%) = (Tumour Area / Total Image Pixels) × 100

## 10. Visualization
The selected region is highlighted using a bounding box, and the result is saved as tumour_detection_result.png.

## Limitations
- Uses classical image processing rather than deep learning.
- Selects the largest connected component, which may not always represent the tumour.
- Segmentation accuracy depends on image characteristics and binary mask polarity.
- The area-based benign/malignant categorization is not clinically validated.
- Intended for academic demonstration, not medical diagnosis.
