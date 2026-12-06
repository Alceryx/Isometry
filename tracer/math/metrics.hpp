#pragma once

#include "vec.hpp"

#include <algorithm>
#include <optional>

inline constexpr float kPi = 3.14159265358979323846f;

class Metrics
{
    public:
    template <size_t N>
    static std::optional<float> Angle(const VecBase<N>& start, const VecBase<N>& mid, const VecBase<N>& end);
};

template <size_t N>
std::optional<float> Metrics::Angle(const VecBase<N>& start, const VecBase<N>& mid, const VecBase<N>& end)
{
    VecBase<N> v1 = start - mid;
    VecBase<N> v2 = end - mid;

    float v1_len = v1.Length();
    float v2_len = v2.Length();
    if (!(v1_len && v2_len)) return std::nullopt;

    float cosin = std::clamp(v1.Dot(v2) / (v1_len * v2_len), -1.0f, 1.0f);
    float angle = std::acos(cosin);
    return angle * 180.0f / kPi;
}