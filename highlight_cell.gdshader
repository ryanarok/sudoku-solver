shader_type canvas_item;

uniform ivec2 selected_cell = ivec2(4,4);

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	
	vec2 uv = UV*9.0;//Scaled UV
	vec3 col;
	//Selected Cell
	//Top left point
	vec2 tl = vec2(float(selected_cell.x)-1.0,
					float(selected_cell.y)-1.0);
	//Bottom right point
	vec2 br = vec2(float(selected_cell.x),
					float(selected_cell.y));
	
	//Check if the point is in the cell
	float c =  (step(tl.x , uv.x) - step(br.x, uv.x)) * 
				(step(tl.y , uv.y) - step(br.y, uv.y));
			
	col = vec3(1., 1., 1.-c);
	
	//GRID
	//Grid thickness
	float th = 0.03;
	vec2 fuv = fract(uv);
	
	float g = (step(fuv.x, th)+step(1.-fuv.x, th)+
				step(fuv.y, th)+step(1.-fuv.y, th));
	
	uv /= 3.;
	
	th = 0.02;
	fuv = fract(uv);
	
	g += (step(fuv.x, th)+step(1.-fuv.x, th)+
				step(fuv.y, th)+step(1.-fuv.y, th));
	
	g=1.-g;
	
	col *= g;
	
	COLOR = vec4(col,1.);
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
