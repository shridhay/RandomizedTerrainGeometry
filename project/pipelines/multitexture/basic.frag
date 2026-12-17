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

	vec3 color = vec3(0.0,0.0,0.0);
	// Blended transitions
	// TODO 
	// The below is not quite right
	// You'll want to sample different textures based
	// on the 'heights' of the terrain.
	// Then you'll want to also 'mix' them so you get a smooth
	// transition from one to the other for all or a portion of the texture.
	color+=texture(sampler1,vTexCoords).rgb*0.10;
	color+=texture(sampler2,vTexCoords).rgb*0.60;
	color+=texture(sampler3,vTexCoords).rgb*0.10;
	color+=texture(sampler4,vTexCoords).rgb*0.20;
	return vec4(color, 1.0);

}

void main(){
	fragColor = GetColor();
}