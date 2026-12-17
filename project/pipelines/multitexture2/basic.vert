#version 410 core

layout(location=0) in vec3 aPosition;
layout(location=1) in vec3 aTexCoords;

out vec2 vTexCoords;
out vec4 vWorldCoords;
out vec3 WorldPos;
out float sel;

uniform mat4 uModel;
uniform mat4 uView;
uniform mat4 uProjection;

void main(){
	vTexCoords = vec2(aTexCoords.x, aTexCoords.y);
	vWorldCoords = vec4(aPosition,1.0f);
	sel = aTexCoords.z;
	vec4 finalPosition = uProjection * uView * uModel * vec4(aPosition,1.0f);

	// Note: Something subtle, but we need to use the finalPosition.w to do the perspective divide
	gl_Position = vec4(finalPosition.x, finalPosition.y, finalPosition.z, finalPosition.w);

	// I got this code from the following video: https://www.youtube.com/watch?v=jAgy8rcZyZU on Terrain Rendering from OGLDEV.

	WorldPos = aPosition;
}