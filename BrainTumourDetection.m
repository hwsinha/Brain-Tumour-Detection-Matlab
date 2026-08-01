%% Brain Tumour Detection Using Digital Image Processing
% =========================================================================
% Project : Brain Tumour Detection Using Digital Image Processing in MATLAB
% Author  : Harshwardhan Sinha
%
% Description:
% Detects and localizes tumour regions in brain MRI images using digital
% image processing techniques including grayscale conversion, median
% filtering, threshold-based segmentation, connected component analysis,
% tumour area estimation, and bounding box visualization.
%
% Dataset:
% Brain Tumor MRI Dataset
% https://www.kaggle.com/datasets/masoudnickparvar/brain-tumor-mri-dataset
%
% Requirements:
% MATLAB R2021a or later
% Image Processing Toolbox
% =========================================================================

clc;
clear;
close all;

%% STEP 1 : Select MRI Image
[file,path] = uigetfile({'*.jpg;*.jpeg;*.png;*.bmp','MRI Images'});
if isequal(file,0)
    disp('No image selected.');
    return;
end

img = imread(fullfile(path,file));

figure;
imshow(img);
title('Original MRI Image');

%% STEP 2 : Convert to Grayscale

if size(img,3)==3
    gray = rgb2gray(img);
else
    gray = img;
end

figure;
imshow(gray);
title('Grayscale Image');

%% STEP 3 : Median Filtering

gray = medfilt2(gray,[3 3]);

%% STEP 4 : Threshold Segmentation (Otsu)

bw = imbinarize(gray);

%% STEP 5 : Remove Small Objects

bw = bwareaopen(bw,50);

%% STEP 6 : Complement Image

bw = imcomplement(bw);

figure;
imshow(bw);
title('Segmented Tumour');

%% STEP 7 : Connected Component Analysis

cc = bwconncomp(bw);

stats = regionprops(cc,...
    'Area',...
    'BoundingBox',...
    'Centroid');

%% STEP 8 : Tumour Detection

if isempty(stats)

    disp('--------------------------------------');
    disp('Normal Brain MRI');
    disp('No Tumour Detected');
    disp('--------------------------------------');

    figure;
    imshow(img);
    title('No Tumour Detected');

else

    %% Largest Region

    allAreas = [stats.Area];
    [tumorArea,index] = max(allAreas);

    bbox = stats(index).BoundingBox;

    %% Display Result

    figure;
    imshow(img);
    title('Brain Tumour Detected');
    hold on;

    rectangle(...
        'Position',bbox,...
        'EdgeColor','r',...
        'LineWidth',2);

    %% Simple Area-Based Classification

    if tumorArea < 2000
        tumorType = 'Benign Tumour';
    else
        tumorType = 'Malignant Tumour';
    end

    %% Tumour Area Percentage

    totalPixels = numel(gray);

    affectedArea = (tumorArea/totalPixels)*100;

    %% Display Results

    disp('--------------------------------------');
    disp(['Tumour Type    : ' tumorType]);
    disp(['Tumour Area    : ' num2str(tumorArea) ' pixels']);
    disp(['Affected Area  : ' num2str(affectedArea,'%.2f') ' %']);
    disp('--------------------------------------');

    %% Save Output Image

    saveas(gcf,'tumour_detection_result.png');

end