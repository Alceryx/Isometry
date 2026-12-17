#include "detection.hpp"

namespace
{
    float Read(const float* data, size_t col, size_t candidate)
    {
        return data[candidate * Detection::KEY_DIM + col];
    }

    std::optional<Vec2> VisibleMid(const Keypoint& kp1, const Keypoint& kp2)
    {
        Vec2 sum;
        int count = 0;
        if (kp1.visible())
        {
            sum += kp1.pos;
            count++;
        }
        if (kp2.visible())
        {
            sum += kp2.pos;
            count++;
        }

        if (count == 0) return std::nullopt;
        return sum/(float)count;
    }
}

Detection::Detection(const float* data, size_t candidate)
{
    box_min = Vec2(Read(data, BOX_COL, candidate), Read(data, BOX_COL + 1, candidate));
    box_max = Vec2(Read(data, BOX_COL + 2, candidate), Read(data, BOX_COL + 3, candidate));

    for (size_t i = 0; i < STATS_SZ; i++)
    {
        stats[i] = Read(data, STATS_COL + i, candidate);
    }

    for (size_t i = 0; i < KEY_NUM; i++)
    {
        size_t col = KEY_COL + i * 3;
        keypoints[i] = {Vec2(Read(data, col, candidate), Read(data, col + 1, candidate)),
                        Read(data, col + 2, candidate)};
    }
}

void Detection::Rescale(Vec2 scale)
{
    box_min *= scale;
    box_max *= scale;

    for (Keypoint& kp : keypoints)
    {
        kp.pos *= scale;
    }
}

void Detection::Rotate(const FrameTurn& turn)
{
    for (Keypoint& kp : keypoints)
    {
        kp.pos = turn.Apply(kp.pos);
    }

    Vec2 min_rot = turn.Apply(box_min);
    Vec2 max_rot = turn.Apply(box_max);

    box_min = Vec2(std::min(min_rot.x(), max_rot.x()), std::min(min_rot.y(), max_rot.y()));
    box_max = Vec2(std::max(min_rot.x(), max_rot.x()), std::max(min_rot.y(), max_rot.y()));
}

std::optional<Vec2> Detection::TorsoVector() const
{
    Keypoint left_shoulder = kp(Joint::LeftShoulder);
    Keypoint right_shoulder = kp(Joint::RightShoulder);
    
    Keypoint left_hip = kp(Joint::LeftHip);
    Keypoint right_hip = kp(Joint::RightHip);

    std::optional<Vec2> shoulder_bridge = VisibleMid(left_shoulder, right_shoulder);
    if (!shoulder_bridge.has_value()) return std::nullopt;
    std::optional<Vec2> hip_bridge = VisibleMid(left_hip, right_hip);
    if (!hip_bridge.has_value()) return std::nullopt;
    
    Vec2 v = shoulder_bridge.value() - hip_bridge.value();

    return v;
}