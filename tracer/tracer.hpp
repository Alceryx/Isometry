#pragma once

#include "frame_turn.hpp"
#include "detector.hpp"
#include "detection.hpp"
#include "extractor.hpp"
#include "rig.hpp"

#include <onnxruntime_cxx_api.h>
#include <opencv2/opencv.hpp>
#include <opencv2/dnn.hpp>

#include <cmath>
#include <string>
#include <cstdint>
#include <memory>
#include <filesystem>
#include <optional>

// Debugging
#include <sstream>

struct OrientedFrame
{
    cv::Mat frame;
    Detection detection;
    FrameTurn turn;
};

class Tracer
{
    public:

    bool Init(const std::string& det_path, const std::string& ext_path);

    std::optional<Detection> DetectBody(cv::Mat& frame);
    std::optional<Rig> ExtractRig(const OrientedFrame& oriented);

    OrientedFrame OrientBody(const cv::Mat& frame, const Detection& detection);

    void AnnotateFrame(cv::Mat& frame, Detection& detection, Rig& body);

    // Debugging
    void Analytic(cv::Mat& img);

private: 
    Ort::Env env;
    Detector yolo;
    Extractor hsmr;

    void ConnectJoint(cv::Mat& frame, Keypoint& start, Keypoint& end);
};