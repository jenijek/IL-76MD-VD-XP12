#version 120
#ifdef GL_ARB_shading_language_420pack
#extension GL_ARB_shading_language_420pack : require
#endif
#extension GL_EXT_gpu_shader4 : require

varying vec3 tex_norm;
varying vec2 tex_coord;
attribute vec2 vtx_tex0;
attribute vec3 vtx_pos;
attribute vec3 vtx_norm;

void main()
{
    tex_norm = vec3(0.0);
    tex_coord = vtx_tex0;
    gl_Position = vec4((vtx_tex0 * 2.0) - vec2(1.0), 0.0, 1.0);
}

