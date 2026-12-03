
# Brain Tumour Detection – MATLAB Workflow

```mermaid
flowchart TD
    A["MRI Image Selection"]
    B["Grayscale Conversion"]
    C["Median Filtering<br/>3 × 3"]
    D["Otsu Thresholding"]
    E["Remove Small Objects<br/>50 pixels"]
    F["Binary Image Complement"]
    G["Connected Component Analysis"]
    H["Largest Region Selection"]
    I["Bounding Box Generation"]
    J["Tumour Area Calculation"]
    K["Affected Area Percentage"]
    L["Result Visualization and Saving"]

    A --> B --> C --> D --> E --> F
    F --> G --> H
    H --> I
    H --> J --> K
    I --> L
    K --> L
```

## Workflow Description

The system processes an input MRI image through classical digital image processing operations.

The largest connected component is selected as the candidate region. Its bounding box and area are calculated, and the resulting visualization is saved as an output image.

The area-based tumour categorization is a simple academic heuristic and is not clinically validated.
