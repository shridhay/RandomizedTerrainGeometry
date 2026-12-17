#version 410 core

// https://learnopengl.com/Advanced-OpenGL/Framebuffers
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/framebuffers.cpp
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/5.1.framebuffers_screen.fs

in  vec2 vTexCoords;
out vec4 fragColor;

uniform sampler2D sampler1;

void main(){
	
	fragColor = vec4(vec3(1.0 - texture(sampler1, vTexCoords)), 1.0);

}
