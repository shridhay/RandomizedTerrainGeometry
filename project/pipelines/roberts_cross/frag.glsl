#version 410 core

// https://learnopengl.com/Advanced-OpenGL/Framebuffers
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/framebuffers.cpp
// https://learnopengl.com/code_viewer_gh.php?code=src/4.advanced_opengl/5.1.framebuffers/5.1.framebuffers_screen.fs

in  vec2 vTexCoords;
out vec4 fragColor;

uniform sampler2D sampler1;

const float offset = 1.0 / 300.0;

void main(){
	
	//vec3 color = texture(sampler1,vTexCoords).rgb;
	//fragColor = vec4(color, 1.0);

	vec2 offsets[4] = vec2[](
		vec2(-offset, offset),
		vec2(offset, offset),
		vec2(-offset, -offset),
		vec2(offset, -offset)
	);

	float kernel[4] = float[](
	    1, 0,
		0, -1
	);

	vec3 sampleTex[4];
	for(int i = 0; i < 4; i++){
		sampleTex[i] = vec3(texture(sampler1, vTexCoords.st + offsets[i]));
	}
	vec3 col = vec3(0.0);
	for(int i = 0; i < 4; i++){
		col += sampleTex[i] * kernel[i];
	}
	fragColor = vec4(col, 1.0);
}
