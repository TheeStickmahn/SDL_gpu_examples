diagnostic(off, derivative_uniformity);

@group(1u) @binding(0u) var outImage : texture_storage_2d<rgba8unorm, read_write>;

@compute @workgroup_size(8u, 8u, 1u)
fn main(@builtin(global_invocation_id) v : vec3<u32>) {
  textureStore(outImage, v.xy, vec4<f32>(1.0f, 1.0f, 0.0f, 1.0f));
}
