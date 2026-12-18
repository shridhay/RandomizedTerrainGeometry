#!/bin/bash

cd /project/

declare -a array=("basic" "binomial" "blur" "bottom_prewitt" "bottom_scharr" "bottom_sobel" "edge" "edge_detect" "edge_enhance" "emboss" "greyscale" "identity" "inversion" "laplacian" "left_prewitt" "left_scharr" "left_sobel" "outline" "right_prewitt" "right_scharr" "right_sobel" "sharpen" "top_prewitt" "top_scharr" "top_sobel")

for i in "${array[@]}"
do
    echo "$i"
    timeout -s INT 15 dub -- "$i"
    sleep 5
done
