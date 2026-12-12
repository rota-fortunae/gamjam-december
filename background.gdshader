shader_type canvas_item;

void vertex() {
	VERTEX.x += sin(0.9 * TIME + log(0.5 * TIME)) * 3.0;
	VERTEX.y += sin(1.1 * TIME - log(0.62 * TIME)) * 2.0;
}

void fragment() {
	float pink_distance = distance(vec3(198.0 / 255.0, 57.0 / 255.0, 157.0 / 255.0), COLOR.rgb);
	float purple_distance = distance(vec3(74.0 / 255.0, 36.0 / 255.0, 128.0 / 255.0), COLOR.rgb);
	COLOR.rgb = vec3(74.0 / 255.0, 36.0 / 255.0, 128.0 / 255.0) * float( purple_distance < pink_distance) + vec3(198.0 / 255.0, 57.0 / 255.0, 157.0 / 255.0) * float(pink_distance < purple_distance);
	
}
