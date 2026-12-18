#version 410 core

// https://learnopengl.com/Advanced-OpenGL/Framebuffers
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/framebuffers.cpp
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/5.1.framebuffers_screen.vs

layout(location=0) in vec3 aPosition;
layout(location=1) in vec2 aTexture;

out	vec2 vTexCoords;

void main(){
	
	vTexCoords = aTexture;
	gl_Position = vec4(aPosition, 1.0f);
}
