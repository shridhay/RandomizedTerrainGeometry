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

uniform float gHeight0 = 20.0;
uniform float gHeight1 = 50.0;
uniform float gHeight2 = 80.0;
uniform float gHeight3 = 130.0;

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
	float Height = WorldPos.y;
	if (Height < gHeight0){
		TexColor = texture(sampler1, vTexCoords);
	} else if (Height < gHeight1){
		vec4 Color0 = texture(sampler1, vTexCoords);
		vec4 Color1 = texture(sampler2, vTexCoords);
		float Delta = gHeight1 - gHeight0;
		float Factor = (Height - gHeight0) / Delta;
		TexColor = mix(Color0, Color1, Factor); 
	} else if (Height < gHeight2){
		vec4 Color0 = texture(sampler2, vTexCoords);
		vec4 Color1 = texture(sampler3, vTexCoords);
		float Delta = gHeight2 - gHeight1;
		float Factor = (Height - gHeight1) / Delta;
		TexColor = mix(Color0, Color1, Factor);
	} else if (Height < gHeight3){
		vec4 Color0 = texture(sampler3, vTexCoords);
		vec4 Color1 = texture(sampler4, vTexCoords);
		float Delta = gHeight3 - gHeight2;
		float Factor = (Height - gHeight2) / Delta;
		TexColor = mix(Color0, Color1, Factor);
	} else {
		TexColor = texture(sampler4, vTexCoords);
	}
	return TexColor;
}

void main(){
	fragColor = GetColor();
}