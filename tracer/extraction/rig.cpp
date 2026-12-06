#include "rig.hpp"

namespace
{
    inline float Read(const float* data, size_t row, size_t col, size_t row_size)
    {
        return data[row * row_size + col];
    }

    inline Vec2 ReadVec2(const float* data, size_t row, size_t row_size = 2)
    {
        return Vec2(Read(data, row, 0, row_size), Read(data, row, 1, row_size));
    }

    inline Vec3 ReadVec3(const float* data, size_t row, size_t row_size = 3)
    {
        return Vec3(Read(data, row, 0, row_size), Read(data, row, 1, row_size), Read(data, row, 2, row_size));
    }

    // inline Mat3 ReadMat3(const float* data, size_t row, size_t row_size = 9)
    // {
    //     const float* base = data + row * row_size;
    //     return Mat3(ReadVec3(base, 0), ReadVec3(base, 1), ReadVec3(base, 2));
    // }
}

Rig::Rig(const std::unordered_map<std::string, float*>& outputs)
{
    for (size_t i = 0; i < POSE_NUM; i++) poses[i] = outputs.at("poses")[i];
    for (size_t i = 0; i < BETAS_NUM; i++) betas[i] = outputs.at("betas")[i];
    for (size_t i = 0; i < CAM_T_NUM; i++) pd_cam_t[i] = outputs.at("pd_cam_t")[i];

    for (size_t i = 0; i < KEY_NUM; i++) keypoints3d[i] = ReadVec3(outputs.at("pd_kp3d"), i);
    for (size_t i = 0; i < KEY_NUM; i++) keypoints2d[i] = ReadVec2(outputs.at("pd_kp2d"), i);
}

void Rig::ExtractVertices(const float* data)
{
    vertices.resize(VERTICES_NUM);
    for (size_t i = 0; i < VERTICES_NUM; i++)
    {
        vertices[i] = ReadVec3(data, i);
    }
}

void Rig::FrameTranslation(const Vec2& box_center, const float box_size, const float patch_size, const Vec2& frame_size)
{
    float tx = pd_cam_t[0];
    float ty = pd_cam_t[1];
    float tz = pd_cam_t[2];

    float tz_full = tz * patch_size/box_size;
    Vec2 delta = (box_center - frame_size/2)/kFocal * tz_full;
    float tx_full = tx + delta.x();
    float ty_full = ty + delta.y();

    cam_t_full = Vec3(tx_full, ty_full, tz_full);
}