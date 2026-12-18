#!/bin/bash

cd project

declare -a array=("binomial" "blur" "bottom_prewitt" "bottom_scharr" "bottom_sobel" "edge" "edge_detect" "edge_enhance" "emboss" "greyscale" "identity" "inversion" "laplacian" "left_prewitt" "left_scharr" "left_sobel" "outline" "right_prewitt" "right_scharr" "right_sobel" "roberts_cross" "screen" "sharpen" "top_prewitt" "top_scharr" "top_sobel")

for i in "${array[@]}"
do
    echo "$i"
    dub run -- "$i" 
done
