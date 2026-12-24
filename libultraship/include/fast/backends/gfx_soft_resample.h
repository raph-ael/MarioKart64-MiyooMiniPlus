#pragma once
#include <algorithm>
#include <cstddef>
#include <cstdint>

// Stereo sound from one sample rate to a higher one, with cubic interpolation. Keeps its place between calls.
class SoftResampler {
  public:
    SoftResampler(uint32_t from, uint32_t to) : mFrom(from), mTo(to) {
    }
    // put(left, right) is called for each new sample
    template <typename F> void Run(const int16_t* in, size_t count, F put) {
        for (size_t i = 0; i < count; i++) {
            for (int c = 0; c < 2; c++) {
                mLast[c][0] = mLast[c][1];
                mLast[c][1] = mLast[c][2];
                mLast[c][2] = mLast[c][3];
                mLast[c][3] = in[i * 2 + c];
            }
            for (; mPos < mTo; mPos += mFrom) {
                const float t = (float)mPos / (float)mTo;
                put(At(mLast[0], t), At(mLast[1], t));
            }
            mPos -= mTo;
        }
    }

  private:
    static int16_t At(const float* p, float t) { // Catmull-Rom between p[1] and p[2]
        const float v = p[1] + 0.5f * t * (p[2] - p[0] + t * (2 * p[0] - 5 * p[1] + 4 * p[2] - p[3] +
                                                             t * (3 * (p[1] - p[2]) + p[3] - p[0])));
        return (int16_t)std::clamp(v, -32768.0f, 32767.0f);
    }
    uint32_t mFrom, mTo, mPos = 0;
    float mLast[2][4] = {};
};
