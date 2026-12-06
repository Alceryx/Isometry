#pragma once

#include "vec.hpp"

#include <opencv2/opencv.hpp>
#include <opencv2/dnn.hpp>

#include <algorithm>

struct CropBox
{
    Vec2 center;
    float size;
};

namespace preprocess
{
    CropBox ComputeCropBox(const Vec2 &box_min, const Vec2 &box_max, float tgt_w, float tgt_h);
    cv::Mat CropWithPadding(const cv::Mat& frame, const CropBox& box);
    cv::Mat NormalizeToBlob(const cv::Mat& crop, const Vec2& input_size);
}