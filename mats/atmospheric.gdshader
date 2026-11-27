shader_type spatial;
render_mode blend_add, cull_front,depth_draw_opaque,unshaded;
uniform vec4 atmoColor = vec4(0.4,0.2,0.8,1.0);
uniform float intensity:hint_range(0.1, 10, 0.1) = 2.0;
uniform float scatterPower: hint_range(0.1, 110, 0.1) = 2.0;
void vertex() {
	
	// Called for every vertex the material is visible on.
}

void fragment() {
	float fresnel  = dot(NORMAL,VIEW);
	fresnel = clamp(fresnel, 0.0, 1.0);
	fresnel  = pow(fresnel,scatterPower);
	ALBEDO = atmoColor.rgb * fresnel * intensity;
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
