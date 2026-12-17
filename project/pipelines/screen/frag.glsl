#version 410 core

// https://learnopengl.com/Advanced-OpenGL/Framebuffers
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/framebuffers.cpp
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/5.1.framebuffers_screen.fs

in  vec2 vTexCoords;
out vec4 fragColor;

uniform sampler2D sampler1;

void main(){
	
	vec3 color = texture(sampler1,vTexCoords).rgb;
	fragColor = vec4(color, 1.0);
}
