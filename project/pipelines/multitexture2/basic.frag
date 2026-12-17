#version 410 core

in vec2 vTexCoords;
in vec4 vWorldCoords;
in vec3 WorldPos;
in float sel;

out vec4 fragColor;

uniform sampler2D sampler1;
uniform sampler2D sampler2;
uniform sampler2D sampler3;
uniform sampler2D sampler4;

vec4 GetColor(){

	// vec3 color = vec3(0.0,0.0,0.0);
	// Blended transitions
	// TODO 
	// The below is not quite right
	// You'll want to sample different textures based
	// on the 'heights' of the terrain.
	// Then you'll want to also 'mix' them so you get a smooth
	// transition from one to the other for all or a portion of the texture.
	// color+=texture(sampler1,vTexCoords).rgb*0.10;
	// color+=texture(sampler2,vTexCoords).rgb*0.60;
	// color+=texture(sampler3,vTexCoords).rgb*0.10;
	// color+=texture(sampler4,vTexCoords).rgb*0.20;
	// return vec4(color, 1.0);

	// I got this code from the Module 12 Slides on Terrain.

	vec4 TexColor;
	if (int(sel) == 1){
		TexColor = texture(sampler1, vTexCoords);
	} else if (int(sel) == 2){
		TexColor = texture(sampler2, vTexCoords);
	} else if (int(sel) == 3){ 
        TexColor = texture(sampler3, vTexCoords);
	} else if (int(sel) == 4){
		TexColor = texture(sampler4, vTexCoords);
	} else {
		TexColor = texture(sampler4, vTexCoords);
	}
	return TexColor;
}

void main(){
	fragColor = GetColor();
}