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
    float depth_rat = depth / 1.0;
    vec2 param = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0) * depth_rat);
    vec4 _77 = get_pixel(param);
    vec2 param_1 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, -2.0) * depth_rat);
    vec4 _91 = get_pixel(param_1);
    vec2 param_2 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, -2.0) * depth_rat);
    vec4 _105 = get_pixel(param_2);
    vec2 param_3 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, -2.0) * depth_rat);
    vec4 _119 = get_pixel(param_3);
    vec2 param_4 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, -2.0) * depth_rat);
    vec4 _133 = get_pixel(param_4);
    vec2 param_5 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, -1.0) * depth_rat);
    vec4 _146 = get_pixel(param_5);
    vec2 param_6 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0) * depth_rat);
    vec4 _159 = get_pixel(param_6);
    vec2 param_7 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, -1.0) * depth_rat);
    vec4 _172 = get_pixel(param_7);
    vec2 param_8 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, -1.0) * depth_rat);
    vec4 _186 = get_pixel(param_8);
    vec2 param_9 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, -1.0) * depth_rat);
    vec4 _199 = get_pixel(param_9);
    vec2 param_10 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, 0.0) * depth_rat);
    vec4 _212 = get_pixel(param_10);
    vec2 param_11 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, 0.0) * depth_rat);
    vec4 _225 = get_pixel(param_11);
    vec2 param_12 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0) * depth_rat);
    vec4 _237 = get_pixel(param_12);
    vec2 param_13 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, 0.0) * depth_rat);
    vec4 _251 = get_pixel(param_13);
    vec2 param_14 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, 0.0) * depth_rat);
    vec4 _264 = get_pixel(param_14);
    vec2 param_15 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, 1.0) * depth_rat);
    vec4 _277 = get_pixel(param_15);
    vec2 param_16 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, 1.0) * depth_rat);
    vec4 _290 = get_pixel(param_16);
    vec2 param_17 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, 1.0) * depth_rat);
    vec4 _303 = get_pixel(param_17);
    vec2 param_18 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0) * depth_rat);
    vec4 _316 = get_pixel(param_18);
    vec2 param_19 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0, 1.0) * depth_rat);
    vec4 _329 = get_pixel(param_19);
    vec2 param_20 = (gl_FragCoord.xy - vp.xy) + (vec2(-2.0, 2.0) * depth_rat);
    vec4 _342 = get_pixel(param_20);
    vec2 param_21 = (gl_FragCoord.xy - vp.xy) + (vec2(-1.0, 2.0) * depth_rat);
    vec4 _355 = get_pixel(param_21);
    vec2 param_22 = (gl_FragCoord.xy - vp.xy) + (vec2(0.0, 2.0) * depth_rat);
    vec4 _368 = get_pixel(param_22);
    vec4 _370 = ((((((((((((((((((((((_77 * 0.00999999977648258209228515625) + (_91 * 0.0199999995529651641845703125)) + (_105 * 0.039999999105930328369140625)) + (_119 * 0.0199999995529651641845703125)) + (_133 * 0.00999999977648258209228515625)) + (_146 * 0.0199999995529651641845703125)) + (_159 * 0.039999999105930328369140625)) + (_172 * 0.07999999821186065673828125)) + (_186 * 0.039999999105930328369140625)) + (_199 * 0.0199999995529651641845703125)) + (_212 * 0.039999999105930328369140625)) + (_225 * 0.07999999821186065673828125)) + (_237 * 0.1599999964237213134765625)) + (_251 * 0.07999999821186065673828125)) + (_264 * 0.039999999105930328369140625)) + (_277 * 0.0199999995529651641845703125)) + (_290 * 0.039999999105930328369140625)) + (_303 * 0.07999999821186065673828125)) + (_316 * 0.039999999105930328369140625)) + (_329 * 0.0199999995529651641845703125)) + (_342 * 0.00999999977648258209228515625)) + (_355 * 0.0199999995529651641845703125)) + (_368 * 0.039999999105930328369140625);
    vec2 param_23 = (gl_FragCoord.xy - vp.xy) + (vec2(1.0, 2.0) * depth_rat);
    vec4 _381 = get_pixel(param_23);
    vec2 param_24 = (gl_FragCoord.xy - vp.xy) + (vec2(2.0) * depth_rat);
    vec4 _394 = get_pixel(param_24);
    gl_FragData[0] = (_370 + (_381 * 0.0199999995529651641845703125)) + (_394 * 0.00999999977648258209228515625);
}

