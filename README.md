# Brain Tumour Detection Using Digital Image Processing in MATLAB

A MATLAB-based brain tumour detection system that uses classical digital image processing techniques to identify and localize tumour regions in brain MRI images.

## Overview

This project implements a digital image processing pipeline for analysing brain MRI scans. The system performs image preprocessing, noise reduction, threshold-based segmentation, morphological processing, and connected component analysis to detect tumour regions. The detected region is highlighted using a bounding box, and the tumour area along with the affected area percentage is calculated.

Developed as a B.Tech Mini Project in Electronics and Communication Engineering. <br>
#ACADEMIC_PROJECT

## Features

- MRI image preprocessing
- Grayscale conversion
- Median filtering for noise reduction
- Threshold-based segmentation (Otsu's Method)
- Morphological noise removal
- Connected component analysis
- Tumour localization
- Bounding box visualization
- Tumour area estimation
- Affected area percentage calculation

## Technologies Used

- MATLAB
- Image Processing Toolbox
- Digital Image Processing

## Dataset

This project uses the **Brain Tumor MRI Dataset** by **Masoud Nickparvar**, containing **7,023 brain MRI images** across four classes:

- Glioma
- Meningioma
- Pituitary Tumor
- No Tumor

The dataset is **not included** in this repository due to its size. See `dataset/README.md` for details.

## Workflow

```
MRI Image
      │
      ▼
Grayscale Conversion
      │
      ▼
Median Filtering
      │
      ▼
Threshold-Based Segmentation
      │
      ▼
Morphological Processing
      │
      ▼
Connected Component Analysis
      │
      ▼
Tumour Detection
      │
      ▼
Area Estimation & Visualization
```

## Documentation

Detailed project documentation:

| Document | Description |
|---|---|
| [Methodology](docs/methodology.md) | Detailed explanation of image processing techniques |
| [Workflow](docs/workflow.md) | Visual representation of the MATLAB detection pipeline |
| [Dataset](dataset/README.md) | Dataset information and source |


## Project Structure

```
brain-tumour-detection-matlab/
│
├── BrainTumourDetection.m
├── README.md
├── LICENSE
├── .gitignore
│
├── assets/
│   └── dashboard.png
│
└── dataset/
    └── README.md
```

## Results

The system displays:

- Original MRI image
- Preprocessed image
- Segmented tumour mask
- Tumour localization using a bounding box
- Tumour area (pixels)
- Affected area percentage

![Brain Tumour Detection Dashboard](assets/dashboard.png)

## How to Run

1. Clone this repository.
2. Open the project in MATLAB.
3. Ensure the Image Processing Toolbox is installed.
4. Run `BrainTumourDetection.m`.
5. Select an MRI image when prompted.
6. View the detected tumour region and analysis results.

## Limitations

- Designed for 2D brain MRI images.
- Uses threshold-based segmentation and classical image processing techniques.
- Tumour classification is based on a simple area threshold and is intended for demonstration purposes only.
- Not intended for clinical or diagnostic use.

## Future Improvements

- Deep learning-based segmentation
- Multi-class tumour classification
- 3D MRI volume analysis
- GUI using MATLAB App Designer
- DICOM workflow support

## Author

**Harshwardhan Sinha**

## License

This project is licensed under the MIT License.
