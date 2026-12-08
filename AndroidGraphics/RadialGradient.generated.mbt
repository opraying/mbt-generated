///|
/// Docs: <https://developer.android.com/reference/android/graphics/RadialGradient>
/// java: android.graphics.RadialGradient
pub struct RadialGradient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RadialGradient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RadialGradient with fn from_jobject(obj) {
  RadialGradient(obj)
}

///|
pub impl @JniRuntime.JavaObject for RadialGradient with fn static_class_name() {
  Some(b"android/graphics/RadialGradient")
}

///|
pub impl Eq for RadialGradient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RadialGradient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RadialGradient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RadialGradient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RadialGradient with Eq::{equal, not_equal}

///|
pub extend RadialGradient with Hash::{hash_combine, hash}

///|
pub extend RadialGradient with Show::{output, to_string}

///|
pub impl @debug.Debug for RadialGradient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RadialGradient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RadialGradient with @debug.Debug::{to_repr}

///|
pub(open) trait IsRadialGradient {
  fn as_radial_gradient(Self) -> RadialGradient
}

///|
pub impl IsRadialGradient for RadialGradient with fn as_radial_gradient(self) {
  self
}

///|
pub extend RadialGradient with IsRadialGradient::{as_radial_gradient}

///|
pub impl IsShader for RadialGradient with fn as_shader(self) {
  Shader::from_jobject(self.0)
}

///|
pub extend RadialGradient with IsShader::{as_shader}

///|
pub impl @JavaLang.IsObject for RadialGradient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RadialGradient with @JavaLang.IsObject::{as_object}

///|
let m_radial_gradient__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RadialGradient", b"<init>", b"(FFF[I[FLandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a radial gradient given the center and radius.
/// Docs: <https://developer.android.com/reference/android/graphics/RadialGradient#RadialGradient(float,%20float,%20float,%20int[],%20float[],%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] RadialGradient::new(
  center_x : Float,
  center_y : Float,
  radius : Float,
  colors : @JniRuntime.JIntArray,
  stops : @JniRuntime.JFloatArray?,
  tile_mode : T,
) -> RadialGradient {
  let args = m_radial_gradient__new.borrow_args(6)
  args.set_f32(0, center_x)
  args.set_f32(1, center_y)
  args.set_f32(2, radius)
  let held3 = colors.as_jobject()
  args.set_obj(3, held3)
  let held4 = match stops {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = tile_mode.as_shader_tile_mode().as_jobject()
  args.set_obj(5, held5)
  let made = m_radial_gradient__new.invoke_new(args)
  m_radial_gradient__new.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => RadialGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RadialGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_radial_gradient__new_array_long_array_float_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RadialGradient", b"<init>", b"(FFF[J[FLandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a radial gradient given the center and radius.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RadialGradient#RadialGradient(float,%20float,%20float,%20long[],%20float[],%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] RadialGradient::new_array_long_array_float_tile_mode(
  center_x : Float,
  center_y : Float,
  radius : Float,
  colors : @JniRuntime.JLongArray,
  stops : @JniRuntime.JFloatArray?,
  tile_mode : T,
) -> RadialGradient raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_radial_gradient__new_array_long_array_float_tile_mode.borrow_args(
    6,
  )
  args.set_f32(0, center_x)
  args.set_f32(1, center_y)
  args.set_f32(2, radius)
  let held3 = colors.as_jobject()
  args.set_obj(3, held3)
  let held4 = match stops {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = tile_mode.as_shader_tile_mode().as_jobject()
  args.set_obj(5, held5)
  let made = m_radial_gradient__new_array_long_array_float_tile_mode.invoke_new(
    args,
  )
  m_radial_gradient__new_array_long_array_float_tile_mode.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => RadialGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RadialGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RadialGradient::new_array_long_array_float_tile_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_radial_gradient__new_float_float_float_array_long_array_float_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RadialGradient", b"<init>", b"(FFFFFF[J[FLandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a radial gradient given the start and end points as well as starting and ending radii.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RadialGradient#RadialGradient(float,%20float,%20float,%20float,%20float,%20float,%20long[],%20float[],%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] RadialGradient::new_float_float_float_array_long_array_float_tile_mode(
  start_x : Float,
  start_y : Float,
  start_radius : Float,
  end_x : Float,
  end_y : Float,
  end_radius : Float,
  colors : @JniRuntime.JLongArray,
  stops : @JniRuntime.JFloatArray?,
  tile_mode : T,
) -> RadialGradient raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_radial_gradient__new_float_float_float_array_long_array_float_tile_mode.borrow_args(
    9,
  )
  args.set_f32(0, start_x)
  args.set_f32(1, start_y)
  args.set_f32(2, start_radius)
  args.set_f32(3, end_x)
  args.set_f32(4, end_y)
  args.set_f32(5, end_radius)
  let held6 = colors.as_jobject()
  args.set_obj(6, held6)
  let held7 = match stops {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(7, held7)
  let held8 = tile_mode.as_shader_tile_mode().as_jobject()
  args.set_obj(8, held8)
  let made = m_radial_gradient__new_float_float_float_array_long_array_float_tile_mode.invoke_new(
    args,
  )
  m_radial_gradient__new_float_float_float_array_long_array_float_tile_mode.release_args()
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => RadialGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RadialGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RadialGradient::new_float_float_float_array_long_array_float_tile_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_radial_gradient__new_int_int_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RadialGradient", b"<init>", b"(FFFIILandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a radial gradient given the center and radius.
/// Docs: <https://developer.android.com/reference/android/graphics/RadialGradient#RadialGradient(float,%20float,%20float,%20int,%20int,%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] RadialGradient::new_int_int_tile_mode(
  center_x : Float,
  center_y : Float,
  radius : Float,
  center_color : Int32,
  edge_color : Int32,
  tile_mode : T,
) -> RadialGradient {
  let args = m_radial_gradient__new_int_int_tile_mode.borrow_args(6)
  args.set_f32(0, center_x)
  args.set_f32(1, center_y)
  args.set_f32(2, radius)
  args.set_i32(3, center_color)
  args.set_i32(4, edge_color)
  let held5 = tile_mode.as_shader_tile_mode().as_jobject()
  args.set_obj(5, held5)
  let made = m_radial_gradient__new_int_int_tile_mode.invoke_new(args)
  m_radial_gradient__new_int_int_tile_mode.release_args()
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => RadialGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RadialGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_radial_gradient__new_long_long_tile_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RadialGradient", b"<init>", b"(FFFJJLandroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Create a shader that draws a radial gradient given the center and radius.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RadialGradient#RadialGradient(float,%20float,%20float,%20long,%20long,%20android.graphics.Shader.TileMode)>
pub fn[T : IsShader_TileMode] RadialGradient::new_long_long_tile_mode(
  center_x : Float,
  center_y : Float,
  radius : Float,
  center_color : Int64,
  edge_color : Int64,
  tile_mode : T,
) -> RadialGradient raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_radial_gradient__new_long_long_tile_mode.borrow_args(6)
  args.set_f32(0, center_x)
  args.set_f32(1, center_y)
  args.set_f32(2, radius)
  args.set_i64(3, center_color)
  args.set_i64(4, edge_color)
  let held5 = tile_mode.as_shader_tile_mode().as_jobject()
  args.set_obj(5, held5)
  let made = m_radial_gradient__new_long_long_tile_mode.invoke_new(args)
  m_radial_gradient__new_long_long_tile_mode.release_args()
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => RadialGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RadialGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RadialGradient::new_long_long_tile_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] RadialGradient::cast(
  obj : T,
) -> RadialGradient? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return true if the shader has a non-identity local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#getLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RadialGradient::get_local_matrix(
  self : RadialGradient,
  local_m : T,
) -> Bool {
  self.as_shader().get_local_matrix(local_m)
}

///|
/// Set the shader's local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#setLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RadialGradient::set_local_matrix(
  self : RadialGradient,
  local_m : T?,
) -> Unit {
  self.as_shader().set_local_matrix(local_m)
}
