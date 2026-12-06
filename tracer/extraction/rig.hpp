#pragma once

#include "vec.hpp"

#include <algorithm>
#include <array>
#include <vector>
#include <string>
#include <unordered_map>

class Rig
{
    public:
    static constexpr size_t POSE_NUM = 46;
    static constexpr size_t BETAS_NUM = 10;
    static constexpr size_t CAM_T_NUM = 3;

    std::array<float, POSE_NUM> poses{};
    std::array<float, BETAS_NUM> betas{};
    std::array<float, CAM_T_NUM> pd_cam_t{};
    
    static constexpr size_t VERTICES_NUM = 6890;
    static constexpr size_t KEY_NUM = 44;
    
    std::vector<Vec3> vertices;
    std::array<Vec3, KEY_NUM> keypoints3d;
    std::array<Vec2, KEY_NUM> keypoints2d;
    
    Vec3 cam_t_full;
    void FrameTranslation(const Vec2 &box_center, const float box_size, const float patch_size, const Vec2 &frame_size);
    
    Rig() = default;
    Rig(const std::unordered_map<std::string, float*>& outputs);
    void ExtractVertices(const float *data);

    private:
    static constexpr float kFocal = 5000;
};

