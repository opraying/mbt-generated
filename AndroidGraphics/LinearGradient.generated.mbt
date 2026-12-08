///|
/// Docs: <https://developer.android.com/reference/android/graphics/LinearGradient>
/// java: android.graphics.LinearGradient
pub struct LinearGradient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearGradient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearGradient with fn from_jobject(obj) {
  LinearGradient(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearGradient with fn static_class_name() {
  Some(b"android/graphics/LinearGradient")
}

///|
pub impl Eq for LinearGradient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearGradient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearGradient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearGradient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearGradient with Eq::{equal, not_equal}

///|
pub extend LinearGradient with Hash::{hash_combine, hash}

///|
pub extend LinearGradient with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearGradient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinearGradient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearGradient with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearGradient {
  fn as_linear_gradient(Self) -> LinearGradient
}

///|
pub impl IsLinearGradient for LinearGradient with fn as_linear_gradient(self) {
  self
}

///|
pub extend LinearGradient with IsLinearGradient::{as_linear_gradient}

///|
pub impl IsShader for LinearGradient with fn as_shader(self) {
  Shader::from_jobject(self.0)
}

///|
pub extend LinearGradient with IsShader::{as_shader}

///|
pub impl @JavaLang.IsObject for LinearGradient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearGradient with @JavaLang.IsObject::{as_object}

///|
let m_linear_gradient__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/LinearGradient", b"<init>", b"(FFFF[I[FLandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a linear gradient along a line.
/// Docs: <https://developer.android.com/reference/android/graphics/LinearGradient#LinearGradient(float,%20float,%20float,%20float,%20int[],%20float[],%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] LinearGradient::new(
  x0 : Float,
  y0 : Float,
  x1 : Float,
  y1 : Float,
  colors : @JniRuntime.JIntArray,
  positions : @JniRuntime.JFloatArray?,
  tile : T,
) -> LinearGradient {
  let args = m_linear_gradient__new.borrow_args(7)
  args.set_f32(0, x0)
  args.set_f32(1, y0)
  args.set_f32(2, x1)
  args.set_f32(3, y1)
  let held4 = colors.as_jobject()
  args.set_obj(4, held4)
  let held5 = match positions {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = tile.as_shader_tile_mode().as_jobject()
  args.set_obj(6, held6)
  let made = m_linear_gradient__new.invoke_new(args)
  m_linear_gradient__new.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => LinearGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_gradient__new_array_long_array_float_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/LinearGradient", b"<init>", b"(FFFF[J[FLandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a linear gradient along a line.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/LinearGradient#LinearGradient(float,%20float,%20float,%20float,%20long[],%20float[],%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] LinearGradient::new_array_long_array_float_tile_mode(
  x0 : Float,
  y0 : Float,
  x1 : Float,
  y1 : Float,
  colors : @JniRuntime.JLongArray,
  positions : @JniRuntime.JFloatArray?,
  tile : T,
) -> LinearGradient raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_linear_gradient__new_array_long_array_float_tile_mode.borrow_args(
    7,
  )
  args.set_f32(0, x0)
  args.set_f32(1, y0)
  args.set_f32(2, x1)
  args.set_f32(3, y1)
  let held4 = colors.as_jobject()
  args.set_obj(4, held4)
  let held5 = match positions {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = tile.as_shader_tile_mode().as_jobject()
  args.set_obj(6, held6)
  let made = m_linear_gradient__new_array_long_array_float_tile_mode.invoke_new(
    args,
  )
  m_linear_gradient__new_array_long_array_float_tile_mode.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => LinearGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LinearGradient::new_array_long_array_float_tile_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_linear_gradient__new_int_int_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/LinearGradient", b"<init>", b"(FFFFIILandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a linear gradient along a line.
/// Docs: <https://developer.android.com/reference/android/graphics/LinearGradient#LinearGradient(float,%20float,%20float,%20float,%20int,%20int,%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] LinearGradient::new_int_int_tile_mode(
  x0 : Float,
  y0 : Float,
  x1 : Float,
  y1 : Float,
  color0 : Int32,
  color1 : Int32,
  tile : T,
) -> LinearGradient {
  let args = m_linear_gradient__new_int_int_tile_mode.borrow_args(7)
  args.set_f32(0, x0)
  args.set_f32(1, y0)
  args.set_f32(2, x1)
  args.set_f32(3, y1)
  args.set_i32(4, color0)
  args.set_i32(5, color1)
  let held6 = tile.as_shader_tile_mode().as_jobject()
  args.set_obj(6, held6)
  let made = m_linear_gradient__new_int_int_tile_mode.invoke_new(args)
  m_linear_gradient__new_int_int_tile_mode.release_args()
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => LinearGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_gradient__new_long_long_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/LinearGradient", b"<init>", b"(FFFFJJLandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a linear gradient along a line.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/LinearGradient#LinearGradient(float,%20float,%20float,%20float,%20long,%20long,%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] LinearGradient::new_long_long_tile_mode(
  x0 : Float,
  y0 : Float,
  x1 : Float,
  y1 : Float,
  color0 : Int64,
  color1 : Int64,
  tile : T,
) -> LinearGradient raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_linear_gradient__new_long_long_tile_mode.borrow_args(7)
  args.set_f32(0, x0)
  args.set_f32(1, y0)
  args.set_f32(2, x1)
  args.set_f32(3, y1)
  args.set_i64(4, color0)
  args.set_i64(5, color1)
  let held6 = tile.as_shader_tile_mode().as_jobject()
  args.set_obj(6, held6)
  let made = m_linear_gradient__new_long_long_tile_mode.invoke_new(args)
  m_linear_gradient__new_long_long_tile_mode.release_args()
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => LinearGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LinearGradient::new_long_long_tile_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearGradient::cast(
  obj : T,
) -> LinearGradient? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return true if the shader has a non-identity local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#getLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] LinearGradient::get_local_matrix(
  self : LinearGradient,
  local_m : T,
) -> Bool {
  self.as_shader().get_local_matrix(local_m)
}

///|
/// Set the shader's local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#setLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] LinearGradient::set_local_matrix(
  self : LinearGradient,
  local_m : T?,
) -> Unit {
  self.as_shader().set_local_matrix(local_m)
}
