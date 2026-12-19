diagnostic(off, derivative_uniformity);

struct S {
  ViewProjection : mat4x4<f32>,
}

@group(1u) @binding(0u) var<uniform> UBO : S;

struct S_1 {
  tint_symbol : array<mat4x4<f32>>,
}

@group(0u) @binding(0u) var<storage, read> TransformBuffer : S_1;

var<private> v : vec4<f32>;

var<private> v_1 : vec4<f32>;

fn main_inner(v_2 : vec3<f32>, v_3 : vec4<f32>, v_4 : u32) {
  let v_5 = transpose(UBO.ViewProjection);
  let v_6 = (vec4<f32>(v_2.x, v_2.y, v_2.z, 1.0f) * (transpose(TransformBuffer.tint_symbol[v_4]) * v_5));
  v = v_3;
  v_1 = v_6;
}

struct tint_symbol_2 {
  @location(0u)
  m : vec4<f32>,
  @builtin(position)
  tint_symbol_1 : vec4<f32>,
}

@vertex
fn main(@location(0u) v_7 : vec3<f32>, @location(1u) v_8 : vec4<f32>, @location(2u) v_9 : u32) -> tint_symbol_2 {
  main_inner(v_7, v_8, v_9);
  return tint_symbol_2(v, v_1);
}
