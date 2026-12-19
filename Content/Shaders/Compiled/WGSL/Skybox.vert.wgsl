diagnostic(off, derivative_uniformity);

struct S {
  MatrixTransform : mat4x4<f32>,
}

@group(1u) @binding(0u) var<uniform> UniformBlock : S;

var<private> v : vec3<f32>;

var<private> v_1 : vec4<f32>;

fn main_inner(v_2 : vec3<f32>) {
  let v_3 = (vec4<f32>(v_2.x, v_2.y, v_2.z, 1.0f) * transpose(UniformBlock.MatrixTransform));
  v = v_2;
  v_1 = v_3;
}

struct tint_symbol_1 {
  @location(0u)
  m : vec3<f32>,
  @builtin(position)
  tint_symbol : vec4<f32>,
}

@vertex
fn main(@location(0u) v_4 : vec3<f32>) -> tint_symbol_1 {
  main_inner(v_4);
  return tint_symbol_1(v, v_1);
}
