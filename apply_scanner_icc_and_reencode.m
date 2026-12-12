clear;
close all;
clc;

%% Paths

baseDir = cd;

iccFile  = fullfile(baseDir, 'ICC_profile', 'sample_scanner.icc');
inputDir = fullfile(baseDir, 'input_images');
outputDir = fullfile(baseDir, 'output_images');

if ~exist(outputDir, 'dir')
    mkdir(outputDir);
end

%% Input image

imageName = 'sample.png';
inputFile = fullfile(inputDir, imageName);

%% Load scanner-specific ICC profile and create A2B1 transform

scannerICC = iccread(iccFile);
scannerLUT = makecform('clut', scannerICC, 'AToB1');

%% Scanner RGB -> CIELAB PCS

img = imread(inputFile);

labEncoded = applycform(img, scannerLUT);
lab = lab2double(labEncoded);

%% Target RGB encoding conditions

% RGB color spaces
colorSpaces = {
    'srgb'
    'adobe-rgb-1998'
    };

colorSpaceNames = {
    'sRGB'
    'Adobe'
    };

% Reference whites used for Lab-to-RGB conversion
whitePoints = {
    'd50'
    'd65'
    };

whitePointNames = {
    'D50'
    'D65'
    };

%% Generate all eight target RGB encodings

[~, baseName, ~] = fileparts(imageName);

for cs = 1:numel(colorSpaces)

    for wp = 1:numel(whitePoints)

        % -----------------------------------------------------
        % Standard nonlinear encoding
        % -----------------------------------------------------

        rgbNonlinear = lab2rgb(lab, ...
            'ColorSpace', colorSpaces{cs}, ...
            'WhitePoint', whitePoints{wp}, ...
            'OutputType', 'uint8');

        outputName = sprintf('%s_%s-%s-NL.png', ...
            baseName, ...
            colorSpaceNames{cs}, ...
            whitePointNames{wp});

        outputFile = fullfile(outputDir, outputName);

        imwrite(rgbNonlinear, outputFile);

        % -----------------------------------------------------
        % Linearized encoding
        % -----------------------------------------------------

        % First obtain the standard nonlinear RGB values
        % as floating-point values.
        rgbNonlinearDouble = lab2rgb(lab, ...
            'ColorSpace', colorSpaces{cs}, ...
            'WhitePoint', whitePoints{wp});

        % Remove the standard nonlinear transfer function.
        rgbLinear = rgb2lin(rgbNonlinearDouble, ...
            'ColorSpace', colorSpaces{cs}, ...
            'OutputType', 'uint8');

        outputName = sprintf('%s_%s-%s-Lin.png', ...
            baseName, ...
            colorSpaceNames{cs}, ...
            whitePointNames{wp});

        outputFile = fullfile(outputDir, outputName);

        imwrite(rgbLinear, outputFile);

    end

end

disp('Eight target RGB encoding images were generated.');