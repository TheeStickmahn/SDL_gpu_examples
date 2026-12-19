diagnostic(off, derivative_uniformity);

// Alright, Tint sucks.
// It doesn't understand that the input texture for these tonemapping shaders are storage textures, and thinks they're regular textures. (THEY'RE NOT!!!)
// So, I've had to manually go in and patch these shaders so that they cooperate.
// I hate this API 😭
// -- TheStickmahn
@group(0u) @binding(0u) var inImage : texture_storage_2d<rgba16float, read>;

@group(1u) @binding(0u) var outImage : texture_storage_2d<rgba16float, read_write>;

@compute @workgroup_size(8u, 8u, 1u)
fn main(@builtin(global_invocation_id) v : vec3<u32>) {
  let v_1 = v.xy;
  let v_2 = (textureLoad(inImage, v_1).xyz * mat3x3<f32>(vec3<f32>(0.59719002246856689453f, 0.35457998514175415039f, 0.048229999840259552f), vec3<f32>(0.07599999755620956421f, 0.90833997726440429688f, 0.01565999910235404968f), vec3<f32>(0.0284000001847743988f, 0.13382999598979949951f, 0.83776998519897460938f)));
  let v_3 = ((((v_2 * (v_2 + vec3<f32>(0.02457859925925731659f))) - vec3<f32>(0.00009053700341610238f)) / ((v_2 * ((v_2 * 0.98372900485992431641f) + vec3<f32>(0.4329510033130645752f))) + vec3<f32>(0.23808099329471588135f))) * mat3x3<f32>(vec3<f32>(1.60475003719329833984f, -0.53108000755310058594f, -0.07366999983787536621f), vec3<f32>(-0.10208000242710113525f, 1.10812997817993164062f, -0.00604999996721744537f), vec3<f32>(-0.00326999998651444912f, -0.07276000082492828369f, 1.07602000236511230469f)));
  textureStore(outImage, v_1, vec4<f32>(v_3.x, v_3.y, v_3.z, 1.0f));
}
