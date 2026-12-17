#version 410 core

// https://learnopengl.com/Advanced-OpenGL/Framebuffers
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/framebuffers.cpp
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/5.1.framebuffers_screen.fs

in  vec2 vTexCoords;
out vec4 fragColor;

uniform sampler2D sampler1;

void main(){
	
	fragColor = texture(sampler1, vTexCoords);
    float avg = (fragColor.r, fragColor.b, fragColor.g);
    fragColor = vec4(avg, avg, avg, 1.0);

}
