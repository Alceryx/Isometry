#include "tracer.hpp"

namespace
{
    FrameTurn::Kind ChooseKind(Vec2 torso, bool rotate_sideway = false)
    {
        float torso_x = torso.x();
        float torso_y = torso.y();

        if (std::abs(torso_x) > std::abs(torso_y))
        {
            if (!rotate_sideway) return FrameTurn::Kind::kNone;
            if (torso_x > 0) return FrameTurn::Kind::kCCW;
            else return FrameTurn::Kind::kCW;
        }
        else
        {
            if (torso_y > 0) return FrameTurn::Kind::kHalf;
            else return FrameTurn::Kind::kNone;
        }
    }

    int RotateFlag(FrameTurn::Kind kind)
    {
        switch (kind)
        {
        case FrameTurn::Kind::kHalf:
            return cv::ROTATE_180;
        case FrameTurn::Kind::kCW:
            return cv::ROTATE_90_CLOCKWISE;
        case FrameTurn::Kind::kCCW:
            return cv::ROTATE_90_COUNTERCLOCKWISE;
        }
        return -1;
    }
}

bool Tracer::Init(const std::string& det_path, const std::string& ext_path)
{
    try {
    env = Ort::Env(ORT_LOGGING_LEVEL_WARNING, "Tracer");
    yolo = {env, det_path};
    hsmr = {env, ext_path};
    return true;

    } catch (const Ort::Exception &e) {
        std::cerr << "ONNX Runtime Exception: " << e.what() << "\n";
        return false;
    }
}

std::optional<Detection> Tracer::DetectBody(cv::Mat& frame)
{
    std::vector<Detection> detections = yolo.Detect(frame);
    if (detections.empty()) return std::nullopt;
    return detections[0];
}

std::optional<Rig> Tracer::ExtractRig(const OrientedFrame& oriented)
{
    return hsmr.Extract(oriented.frame, oriented.detection);
}

OrientedFrame Tracer::OrientBody(const cv::Mat& frame, const Detection& detection)
{
    Vec2 original_size = Vec2((float)frame.cols, (float)frame.rows);
    FrameTurn::Kind kind = FrameTurn::Kind::kNone;

    std::optional<Vec2> torso = detection.TorsoVector();
    if (!torso.has_value()) return {frame, detection, FrameTurn(kind, original_size)};

    FrameTurn turn(ChooseKind(torso.value()), original_size);
    cv::Mat turned;
    if (turn.kind() == FrameTurn::Kind::kNone) turned = frame;
    else cv::rotate(frame, turned, RotateFlag(turn.kind()));

    Detection moved = detection;
    moved.Rotate(turn);
    return {turned, moved, turn};
}

void Tracer::AnnotateFrame(cv::Mat& frame, Detection& detection, Rig& body)
{
    cv::rectangle(frame, 
    cv::Point(static_cast<int>(detection.box_min.x()), static_cast<int>(detection.box_min.y())),
    cv::Point(static_cast<int>(detection.box_max.x()), static_cast<int>(detection.box_max.y())),
    cv::Scalar(60,60,229), 3);

    for (Keypoint& kp : detection.keypoints)
    {
        if (!kp.visible()) continue;
        cv::circle(frame,
        cv::Point(static_cast<int>(kp.pos.x()), static_cast<int>(kp.pos.y())),
        7, cv::Scalar(0, 255, 0), cv::FILLED);
    }

    auto conf_y = detection.box_min.y() - 15;
    if (conf_y < 0) conf_y = detection.box_max.y() + 30; 
    cv::putText(frame, "Conf " + std::to_string(detection.stats[0]),
    cv::Point(static_cast<int>(detection.box_min.x()), static_cast<int>(conf_y)),
    cv::FONT_HERSHEY_SIMPLEX, 1,
    cv::Scalar(60, 60, 229), 1);

    // ConnectJoint(frame, detection.kp(Joint::LeftShoulder), detection.kp(Joint::LeftElbow));
    // ConnectJoint(frame, detection.kp(Joint::LeftElbow), detection.kp(Joint::LeftWrist));
}

void Tracer::ConnectJoint(cv::Mat& frame, Keypoint& start, Keypoint& end)
{
    if (!start.visible() || !end.visible()) return;
    cv::line(frame, cv::Point(static_cast<int>(start.pos.x()), static_cast<int>(start.pos.y())),
    cv::Point(static_cast<int>(end.pos.x()), static_cast<int>(end.pos.y())),
    cv::Scalar(60,60,229), 5);
}

// Debugging
void Tracer::Analytic(cv::Mat& img)
{
    std::optional<Detection> detection = DetectBody(img);
    if (!detection.has_value()) return;
    Detection& target = detection.value();

    OrientedFrame orient = OrientBody(img, target);

    // std::optional<Rig> mesh = ExtractRig(img, target);
    std::optional<Rig> mesh = ExtractRig(orient);
    if (!mesh.has_value()) return;
    Rig& body = mesh.value();
    
    std::cout << "Box Min: " << target.box_min << "\n";
    std::cout << "Box Max: " << target.box_max << "\n";
    std::cout << "[Oriented Info]" << "\n";
    std::cout << "OBox Min: " << orient.detection.box_min << "\n";
    std::cout << "OBox Max: " << orient.detection.box_max << "\n";
    std::cout << "Kind: " << (int)orient.turn.kind() << "\n\n";
    
    // std::cout << "Pelvic Tilt: " << body.poses[0] << "\n";
    // std::cout << "Pelvic List: " << body.poses[1] << "\n";
    // std::cout << "Pelvic Rotation: " << body.poses[2] << "\n";

    // std::cout << "\n";

    std::cout << "Hip Flexion R: " << body.poses[3] << "\n";
    std::cout << "Hip Adduction R: " << body.poses[4] << "\n";
    std::cout << "Hip Rotation R: " << body.poses[5] << "\n";
    std::cout << "\n";
    std::cout << "Hip Flexion L: " << body.poses[10] << "\n";
    std::cout << "Hip Adduction L: " << body.poses[11] << "\n";
    std::cout << "Hip Rotation L: " << body.poses[12] << "\n";

    std::cout << "\n";

    std::cout << "Lumbar Bending: " << body.poses[17] << "\n";
    std::cout << "Lumbar Extension: " << body.poses[18] << "\n";
    std::cout << "Lumbar Twist: " << body.poses[19] << "\n";

    std::cout << "\n";

    std::cout << "Thorax Bending: " << body.poses[20] << "\n";
    std::cout << "Thorax Extension: " << body.poses[21] << "\n";
    std::cout << "Thorax Twist: " << body.poses[22] << "\n";
    
    AnnotateFrame(img, target, body);

    std::stringstream ss;
    ss << "outputs/" << body.poses[0] << " " << body.poses[1] << " " << body.poses[2] << ".jpg";
    cv::imwrite(ss.str(), img);
}