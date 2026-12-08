///|
/// Docs: <https://developer.android.com/reference/android/graphics/SweepGradient>
/// java: android.graphics.SweepGradient
pub struct SweepGradient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SweepGradient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SweepGradient with fn from_jobject(obj) {
  SweepGradient(obj)
}

///|
pub impl @JniRuntime.JavaObject for SweepGradient with fn static_class_name() {
  Some(b"android/graphics/SweepGradient")
}

///|
pub impl Eq for SweepGradient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SweepGradient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SweepGradient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SweepGradient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SweepGradient with Eq::{equal, not_equal}

///|
pub extend SweepGradient with Hash::{hash_combine, hash}

///|
pub extend SweepGradient with Show::{output, to_string}

///|
pub impl @debug.Debug for SweepGradient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SweepGradient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SweepGradient with @debug.Debug::{to_repr}

///|
pub(open) trait IsSweepGradient {
  fn as_sweep_gradient(Self) -> SweepGradient
}

///|
pub impl IsSweepGradient for SweepGradient with fn as_sweep_gradient(self) {
  self
}

///|
pub extend SweepGradient with IsSweepGradient::{as_sweep_gradient}

///|
pub impl IsShader for SweepGradient with fn as_shader(self) {
  Shader::from_jobject(self.0)
}

///|
pub extend SweepGradient with IsShader::{as_shader}

///|
pub impl @JavaLang.IsObject for SweepGradient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SweepGradient with @JavaLang.IsObject::{as_object}

///|
let m_sweep_gradient__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SweepGradient", b"<init>", b"(FF[I[F)V", false,
)

///|
/// A Shader that draws a sweep gradient around a center point.
/// Docs: <https://developer.android.com/reference/android/graphics/SweepGradient#SweepGradient(float,%20float,%20int[],%20float[])>
pub fn SweepGradient::new(
  cx : Float,
  cy : Float,
  colors : @JniRuntime.JIntArray,
  positions : @JniRuntime.JFloatArray?,
) -> SweepGradient {
  let args = m_sweep_gradient__new.borrow_args(4)
  args.set_f32(0, cx)
  args.set_f32(1, cy)
  let held2 = colors.as_jobject()
  args.set_obj(2, held2)
  let held3 = match positions {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_sweep_gradient__new.invoke_new(args)
  m_sweep_gradient__new.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => SweepGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SweepGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sweep_gradient__new_array_long_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SweepGradient", b"<init>", b"(FF[J[F)V", false,
)

///|
/// A Shader that draws a sweep gradient around a center point.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/SweepGradient#SweepGradient(float,%20float,%20long[],%20float[])>
pub fn SweepGradient::new_array_long_array_float(
  cx : Float,
  cy : Float,
  colors : @JniRuntime.JLongArray,
  positions : @JniRuntime.JFloatArray?,
) -> SweepGradient raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_sweep_gradient__new_array_long_array_float.borrow_args(4)
  args.set_f32(0, cx)
  args.set_f32(1, cy)
  let held2 = colors.as_jobject()
  args.set_obj(2, held2)
  let held3 = match positions {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_sweep_gradient__new_array_long_array_float.invoke_new(args)
  m_sweep_gradient__new_array_long_array_float.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => SweepGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SweepGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SweepGradient::new_array_long_array_float_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sweep_gradient__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SweepGradient", b"<init>", b"(FFII)V", false,
)

///|
/// A Shader that draws a sweep gradient around a center point.
/// Docs: <https://developer.android.com/reference/android/graphics/SweepGradient#SweepGradient(float,%20float,%20int,%20int)>
pub fn SweepGradient::new_int_int(
  cx : Float,
  cy : Float,
  color0 : Int32,
  color1 : Int32,
) -> SweepGradient {
  let args = m_sweep_gradient__new_int_int.borrow_args(4)
  args.set_f32(0, cx)
  args.set_f32(1, cy)
  args.set_i32(2, color0)
  args.set_i32(3, color1)
  let made = m_sweep_gradient__new_int_int.invoke_new(args)
  m_sweep_gradient__new_int_int.release_args()
  match made {
    Some(obj) => SweepGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SweepGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sweep_gradient__new_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SweepGradient", b"<init>", b"(FFJJ)V", false,
)

///|
/// A Shader that draws a sweep gradient around a center point.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/SweepGradient#SweepGradient(float,%20float,%20long,%20long)>
pub fn SweepGradient::new_long_long(
  cx : Float,
  cy : Float,
  color0 : Int64,
  color1 : Int64,
) -> SweepGradient raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_sweep_gradient__new_long_long.borrow_args(4)
  args.set_f32(0, cx)
  args.set_f32(1, cy)
  args.set_i64(2, color0)
  args.set_i64(3, color1)
  let made = m_sweep_gradient__new_long_long.invoke_new(args)
  m_sweep_gradient__new_long_long.release_args()
  match made {
    Some(obj) => SweepGradient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SweepGradient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SweepGradient::new_long_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SweepGradient::cast(
  obj : T,
) -> SweepGradient? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return true if the shader has a non-identity local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#getLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] SweepGradient::get_local_matrix(
  self : SweepGradient,
  local_m : T,
) -> Bool {
  self.as_shader().get_local_matrix(local_m)
}

///|
/// Set the shader's local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#setLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] SweepGradient::set_local_matrix(
  self : SweepGradient,
  local_m : T?,
) -> Unit {
  self.as_shader().set_local_matrix(local_m)
}
