#version 120
#ifdef GL_ARB_shading_language_420pack
#extension GL_ARB_shading_language_420pack : require
#endif
#extension GL_EXT_gpu_shader4 : require

uniform vec2 screenshot_tex_sz;
uniform vec4 vp;
uniform sampler2D ws_tex;
uniform sampler2D depth_tex;
uniform sampler2D screenshot_tex;

varying vec2 tex_coord;
varying vec3 tex_norm;

vec4 get_pixel(inout vec2 pos)
{
    pos /= screenshot_tex_sz;
    pos = clamp(pos, vec2(0.0), vec2(vp.zw / screenshot_tex_sz) - vec2(0.001000000047497451305389404296875));
    return texture2D(ws_tex, pos);
}

void main()
{
    vec4 depth_val = texture2D(depth_tex, tex_coord);
    float depth = depth_val.x;
    float depth_rat = depth / 3.0;
    vec2 param = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0) * depth_rat);
    vec4 _77 = get_pixel(param);
    vec2 param_1 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, -2.0) * depth_rat);
    vec4 _91 = get_pixel(param_1);
    vec2 param_2 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, -2.0) * depth_rat);
    vec4 _105 = get_pixel(param_2);
    vec2 param_3 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, -2.0) * depth_rat);
    vec4 _120 = get_pixel(param_3);
    vec2 param_4 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, -2.0) * depth_rat);
    vec4 _134 = get_pixel(param_4);
    vec2 param_5 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, -1.0) * depth_rat);
    vec4 _147 = get_pixel(param_5);
    vec2 param_6 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0) * depth_rat);
    vec4 _160 = get_pixel(param_6);
    vec2 param_7 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, -1.0) * depth_rat);
    vec4 _173 = get_pixel(param_7);
    vec2 param_8 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, -1.0) * depth_rat);
    vec4 _187 = get_pixel(param_8);
    vec2 param_9 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, -1.0) * depth_rat);
    vec4 _200 = get_pixel(param_9);
    vec2 param_10 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, 0.0) * depth_rat);
    vec4 _213 = get_pixel(param_10);
    vec2 param_11 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, 0.0) * depth_rat);
    vec4 _226 = get_pixel(param_11);
    vec2 param_12 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0) * depth_rat);
    vec4 _238 = get_pixel(param_12);
    vec2 param_13 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, 0.0) * depth_rat);
    vec4 _252 = get_pixel(param_13);
    vec2 param_14 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, 0.0) * depth_rat);
    vec4 _265 = get_pixel(param_14);
    vec2 param_15 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, 1.0) * depth_rat);
    vec4 _278 = get_pixel(param_15);
    vec2 param_16 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, 1.0) * depth_rat);
    vec4 _291 = get_pixel(param_16);
    vec2 param_17 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, 1.0) * depth_rat);
    vec4 _304 = get_pixel(param_17);
    vec2 param_18 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0) * depth_rat);
    vec4 _317 = get_pixel(param_18);
    vec2 param_19 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, 1.0) * depth_rat);
    vec4 _330 = get_pixel(param_19);
    vec2 param_20 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, 2.0) * depth_rat);
    vec4 _343 = get_pixel(param_20);
    vec2 param_21 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, 2.0) * depth_rat);
    vec4 _356 = get_pixel(param_21);
    vec2 param_22 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, 2.0) * depth_rat);
    vec4 _369 = get_pixel(param_22);
    vec4 _371 = ((((((((((((((((((((((_77 * 0.00999999977648258209228515625) + (_91 * 0.0199999995529651641845703125)) + (_105 * 0.039999999105930328369140625)) + (_120 * 0.0199999995529651641845703125)) + (_134 * 0.00999999977648258209228515625)) + (_147 * 0.0199999995529651641845703125)) + (_160 * 0.039999999105930328369140625)) + (_173 * 0.07999999821186065673828125)) + (_187 * 0.039999999105930328369140625)) + (_200 * 0.0199999995529651641845703125)) + (_213 * 0.039999999105930328369140625)) + (_226 * 0.07999999821186065673828125)) + (_238 * 0.1599999964237213134765625)) + (_252 * 0.07999999821186065673828125)) + (_265 * 0.039999999105930328369140625)) + (_278 * 0.0199999995529651641845703125)) + (_291 * 0.039999999105930328369140625)) + (_304 * 0.07999999821186065673828125)) + (_317 * 0.039999999105930328369140625)) + (_330 * 0.0199999995529651641845703125)) + (_343 * 0.00999999977648258209228515625)) + (_356 * 0.0199999995529651641845703125)) + (_369 * 0.039999999105930328369140625);
    vec2 param_23 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, 2.0) * depth_rat);
    vec4 _382 = get_pixel(param_23);
    vec2 param_24 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0) * depth_rat);
    vec4 _395 = get_pixel(param_24);
    gl_FragData[0] = (_371 + (_382 * 0.0199999995529651641845703125)) + (_395 * 0.00999999977648258209228515625);
}

