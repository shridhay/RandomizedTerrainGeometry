/// Utility math functions
module utility;

import std.math;
import std.vec;

/// Returns the value in radians given an angle.
/// Intuitively, we tend to think in 'angles' as humans,
/// but graphics libraries and math functions (e.g. sine) often
/// take 'radians' as the input.
float ToRadians(float angle){
    return (PI/180.0f)*angle;
}

/// Given a value in radians, convert to an angle
float ToAngle(float radians){
    return (180.0f/PI)*radians;
}

vec2f ScreenToWorld(float x, float y, float w, float h){
    vec2f world;
    float middleWidth = w/2.0;
    float middleHeight = h/2.0;
    world.x = cast(int)(((x - middleWidth)));
    world.y = cast(int)((middleHeight - y));
    return world;
}

vec2f WorldToScreen(float x, float y, float w, float h){
    vec2f screen;
    float middleWidth = w/2.0;
    float middleHeight = h/2.0;
    screen.x = cast(int)(((middleWidth + x)));
    screen.y = cast(int)((middleHeight - y));
    return screen;
}

// /// Example conversions from degrees to radians
// unittest{
//     assert(ToRadians(120).isClose(2.09439),"120 radian conversion");
//     assert(ToRadians(180).isClose(PI),"180 radian conversion");
// }

// /// Example conversions from radians to degrees
// unittest{
//     assert(ToAngle(2.09439).isClose(120),"2.09439 radian conversion");
//     assert(ToAngle(PI).isClose(180),"PI angle conversion");
// }
