diagnostic(off, derivative_uniformity);

// Alright, Tint sucks.
// It doesn't understand that the input texture for these tonemapping shaders are storage textures, and thinks they're regular textures. (THEY'RE NOT!!!)
// So, I've had to manually go in and patch these shaders so that they cooperate.
// I hate this API 😭
// -- TheStickmahn
@group(0u) @binding(0u) var inImage : texture_storage_2d<rgba32float, read>;

@group(1u) @binding(0u) var outImage : texture_storage_2d<rgba16float, read_write>;

@compute @workgroup_size(8u, 8u, 1u)
fn main(@builtin(global_invocation_id) v : vec3<u32>) {
  let v_1 = v.xy;
  let v_2 = textureLoad(inImage, v_1).xyz;
  let v_3 = (v_2 / (vec3<f32>(1.0f) + v_2));
  textureStore(outImage, v_1, vec4<f32>(v_3.x, v_3.y, v_3.z, 1.0f));
}
