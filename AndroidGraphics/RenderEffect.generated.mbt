///|
/// Intermediate rendering step used to render drawing commands with a corresponding visual effect.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect>
/// java: android.graphics.RenderEffect
pub struct RenderEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderEffect with fn from_jobject(obj) {
  RenderEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderEffect with fn static_class_name() {
  Some(b"android/graphics/RenderEffect")
}

///|
pub impl Eq for RenderEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderEffect with Eq::{equal, not_equal}

///|
pub extend RenderEffect with Hash::{hash_combine, hash}

///|
pub extend RenderEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderEffect with fn to_repr(self) {
  @debug.Repr::opaque_("RenderEffect", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RenderEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderEffect {
  fn as_render_effect(Self) -> RenderEffect
}

///|
pub impl IsRenderEffect for RenderEffect with fn as_render_effect(self) {
  self
}

///|
pub extend RenderEffect with IsRenderEffect::{as_render_effect}

///|
pub impl @JavaLang.IsObject for RenderEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderEffect with @JavaLang.IsObject::{as_object}

///|
let m_render_effect__create_bitmap_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createBitmapEffect", b"(Landroid/graphics/Bitmap;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that renders the contents of the input `Bitmap`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createBitmapEffect(android.graphics.Bitmap)>
pub fn[T : IsBitmap] RenderEffect::create_bitmap_effect(
  bitmap : T,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_render_effect__create_bitmap_effect.invoke_static_obj_obj(
    bitmap.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_bitmap_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_bitmap_effect_rect_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createBitmapEffect", b"(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that renders the contents of the input `Bitmap`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createBitmapEffect(android.graphics.Bitmap,%20android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : IsBitmap, T1 : IsRect, T2 : IsRect] RenderEffect::create_bitmap_effect_rect_rect(
  bitmap : T0,
  src : T1?,
  dst : T2,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_bitmap_effect_rect_rect.borrow_args(3)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = match src {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = dst.as_rect().as_jobject()
  args.set_obj(2, held2)
  let value = m_render_effect__create_bitmap_effect_rect_rect.invoke_static_obj(
    args,
  )
  m_render_effect__create_bitmap_effect_rect_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_bitmap_effect_rect_rect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_blend_mode_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createBlendModeEffect", b"(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;Landroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that is a composition of 2 other `RenderEffect` instances combined by the specified `BlendMode`
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createBlendModeEffect(android.graphics.RenderEffect,%20android.graphics.RenderEffect,%20android.graphics.BlendMode)>
pub fn[T0 : IsRenderEffect, T1 : IsRenderEffect, T2 : IsBlendMode] RenderEffect::create_blend_mode_effect(
  dst : T0,
  src : T1,
  blend_mode : T2,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_blend_mode_effect.borrow_args(3)
  let held0 = dst.as_render_effect().as_jobject()
  args.set_obj(0, held0)
  let held1 = src.as_render_effect().as_jobject()
  args.set_obj(1, held1)
  let held2 = blend_mode.as_blend_mode().as_jobject()
  args.set_obj(2, held2)
  let value = m_render_effect__create_blend_mode_effect.invoke_static_obj(args)
  m_render_effect__create_blend_mode_effect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_blend_mode_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_blur_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createBlurEffect", b"(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that blurs the contents of the `android.graphics.RenderNode` that this RenderEffect is installed on with the specified radius along the x and y axis.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createBlurEffect(float,%20float,%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] RenderEffect::create_blur_effect(
  radius_x : Float,
  radius_y : Float,
  edge_treatment : T,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_blur_effect.borrow_args(3)
  args.set_f32(0, radius_x)
  args.set_f32(1, radius_y)
  let held2 = edge_treatment.as_shader_tile_mode().as_jobject()
  args.set_obj(2, held2)
  let value = m_render_effect__create_blur_effect.invoke_static_obj(args)
  m_render_effect__create_blur_effect.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_blur_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_blur_effect_render_effect_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createBlurEffect", b"(FFLandroid/graphics/RenderEffect;Landroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that blurs the contents of the optional input RenderEffect with the specified radius along the x and y axis.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createBlurEffect(float,%20float,%20android.graphics.RenderEffect,%20android.graphics.Shader.TileMode)>
pub fn[T2 : IsRenderEffect, T3 : IsShader_TileMode] RenderEffect::create_blur_effect_render_effect_tile_mode(
  radius_x : Float,
  radius_y : Float,
  input_effect : T2,
  edge_treatment : T3,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_blur_effect_render_effect_tile_mode.borrow_args(
    4,
  )
  args.set_f32(0, radius_x)
  args.set_f32(1, radius_y)
  let held2 = input_effect.as_render_effect().as_jobject()
  args.set_obj(2, held2)
  let held3 = edge_treatment.as_shader_tile_mode().as_jobject()
  args.set_obj(3, held3)
  let value = m_render_effect__create_blur_effect_render_effect_tile_mode.invoke_static_obj(
    args,
  )
  m_render_effect__create_blur_effect_render_effect_tile_mode.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_blur_effect_render_effect_tile_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_chain_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createChainEffect", b"(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that composes 'inner' with 'outer', such that the results of 'inner' are treated as the source bitmap passed to 'outer', i.e.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createChainEffect(android.graphics.RenderEffect,%20android.graphics.RenderEffect)>
pub fn[T0 : IsRenderEffect, T1 : IsRenderEffect] RenderEffect::create_chain_effect(
  outer : T0,
  inner : T1,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_chain_effect.borrow_args(2)
  let held0 = outer.as_render_effect().as_jobject()
  args.set_obj(0, held0)
  let held1 = inner.as_render_effect().as_jobject()
  args.set_obj(1, held1)
  let value = m_render_effect__create_chain_effect.invoke_static_obj(args)
  m_render_effect__create_chain_effect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_chain_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_color_filter_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createColorFilterEffect", b"(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that applies the color filter to the contents of the `android.graphics.RenderNode` that this RenderEffect is installed on
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createColorFilterEffect(android.graphics.ColorFilter)>
pub fn[T : IsColorFilter] RenderEffect::create_color_filter_effect(
  color_filter : T,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_render_effect__create_color_filter_effect.invoke_static_obj_obj(
    color_filter.as_color_filter().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_color_filter_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_color_filter_effect_render_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createColorFilterEffect", b"(Landroid/graphics/ColorFilter;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that applies the color filter to the provided RenderEffect
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createColorFilterEffect(android.graphics.ColorFilter,%20android.graphics.RenderEffect)>
pub fn[T0 : IsColorFilter, T1 : IsRenderEffect] RenderEffect::create_color_filter_effect_render_effect(
  color_filter : T0,
  render_effect : T1,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_color_filter_effect_render_effect.borrow_args(
    2,
  )
  let held0 = color_filter.as_color_filter().as_jobject()
  args.set_obj(0, held0)
  let held1 = render_effect.as_render_effect().as_jobject()
  args.set_obj(1, held1)
  let value = m_render_effect__create_color_filter_effect_render_effect.invoke_static_obj(
    args,
  )
  m_render_effect__create_color_filter_effect_render_effect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_color_filter_effect_render_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_offset_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createOffsetEffect", b"(FF)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` instance that will offset the drawing content by the provided x and y offset.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createOffsetEffect(float,%20float)>
pub fn RenderEffect::create_offset_effect(
  offset_x : Float,
  offset_y : Float,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_offset_effect.borrow_args(2)
  args.set_f32(0, offset_x)
  args.set_f32(1, offset_y)
  let value = m_render_effect__create_offset_effect.invoke_static_obj(args)
  m_render_effect__create_offset_effect.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_offset_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_offset_effect_render_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createOffsetEffect", b"(FFLandroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` instance with the provided x and y offset
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createOffsetEffect(float,%20float,%20android.graphics.RenderEffect)>
pub fn[T : IsRenderEffect] RenderEffect::create_offset_effect_render_effect(
  offset_x : Float,
  offset_y : Float,
  input : T,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_render_effect__create_offset_effect_render_effect.borrow_args(3)
  args.set_f32(0, offset_x)
  args.set_f32(1, offset_y)
  let held2 = input.as_render_effect().as_jobject()
  args.set_obj(2, held2)
  let value = m_render_effect__create_offset_effect_render_effect.invoke_static_obj(
    args,
  )
  m_render_effect__create_offset_effect_render_effect.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_offset_effect_render_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_effect__create_runtime_shader_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createRuntimeShaderEffect", b"(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that executes the provided `RuntimeShader` and passes the contents of the `android.graphics.RenderNode` that this RenderEffect is installed on as an input to
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createRuntimeShaderEffect(android.graphics.RuntimeShader,%20java.lang.String)>
pub fn[T : IsRuntimeShader] RenderEffect::create_runtime_shader_effect(
  shader : T,
  uniform_shader_name : String,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_render_effect__create_runtime_shader_effect.borrow_args(2)
  let held0 = shader.as_runtime_shader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, uniform_shader_name)
  let value = m_render_effect__create_runtime_shader_effect.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_render_effect__create_runtime_shader_effect.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_runtime_shader_effect_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_render_effect__create_shader_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderEffect", b"createShaderEffect", b"(Landroid/graphics/Shader;)Landroid/graphics/RenderEffect;",
  true,
)

///|
/// Create a `RenderEffect` that renders the contents of the input `Shader`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderEffect#createShaderEffect(android.graphics.Shader)>
pub fn[T : IsShader] RenderEffect::create_shader_effect(
  shader : T,
) -> RenderEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_render_effect__create_shader_effect.invoke_static_obj_obj(
    shader.as_shader().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderEffect::from_jobject(obj)
  }
}

///|
pub fn RenderEffect::create_shader_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderEffect::cast(obj : T) -> RenderEffect? {
  @JniRuntime.cast(obj.as_jobject())
}
