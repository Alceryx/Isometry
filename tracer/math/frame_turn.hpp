#pragma once

#include "vec.hpp"

class FrameTurn
{
    public:
    enum class Kind { kNone, kHalf, kCW, kCCW };

    FrameTurn(Kind kind, Vec2 original_size) : kind_(kind), size_(original_size) {}

    Vec2 Apply(Vec2 point) const
    {
        switch (kind_)
        {
        case Kind::kNone:
            return point;
        case Kind::kHalf:
            return size_ - point;
        case Kind::kCW:
            return Vec2(size_.y() - point.y(), point.x());
        case Kind::kCCW:
            return Vec2(point.y(), size_.x() - point.x());
        }
        return point;
    }

    Vec2 TurnedSize() const
    {
        if (kind_ == Kind::kCW || kind_ == Kind::kCCW)
        {
            return Vec2(size_.y(), size_.x());
        }
        return size_;
    }

    Kind kind() const
    {
        return kind_;
    }

    private:
    Kind kind_;
    Vec2 size_;
};