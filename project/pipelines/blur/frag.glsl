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

	vec2 offsets[9] = vec2[](
		vec2(-offset, offset),
		vec2(0.0f, offset),
		vec2(offset, offset),
		vec2(-offset, 0.0f),
		vec2(0.0f, 0.0f),
		vec2(offset, 0.0f),
		vec2(-offset, -offset),
		vec2(0.0f, -offset),
		vec2(offset, -offset)
	);

	float kernel[9] = float[](
		0.0625, 0.125, 0.0625,
		0.125, 0.25, 0.125,
		0.0625, 0.125, 0.0625
	);

	vec3 sampleTex[9];
	for(int i = 0; i < 9; i++){
		sampleTex[i] = vec3(texture(sampler1, vTexCoords.st + offsets[i]));
	}
	vec3 col = vec3(0.0);
	for(int i = 0; i < 9; i++){
		col += sampleTex[i] * kernel[i];
	}
	fragColor = vec4(col, 1.0);

}
