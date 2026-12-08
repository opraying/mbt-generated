///|
/// A `RuntimeShader` calculates a per-pixel color based on the output of a user defined Android Graphics Shading Language (AGSL) function. Android Graphics Shading Language
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader>
/// java: android.graphics.RuntimeShader
pub struct RuntimeShader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RuntimeShader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RuntimeShader with fn from_jobject(obj) {
  RuntimeShader(obj)
}

///|
pub impl @JniRuntime.JavaObject for RuntimeShader with fn static_class_name() {
  Some(b"android/graphics/RuntimeShader")
}

///|
pub impl Eq for RuntimeShader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RuntimeShader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RuntimeShader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RuntimeShader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RuntimeShader with Eq::{equal, not_equal}

///|
pub extend RuntimeShader with Hash::{hash_combine, hash}

///|
pub extend RuntimeShader with Show::{output, to_string}

///|
pub impl @debug.Debug for RuntimeShader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RuntimeShader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RuntimeShader with @debug.Debug::{to_repr}

///|
pub(open) trait IsRuntimeShader {
  fn as_runtime_shader(Self) -> RuntimeShader
}

///|
pub impl IsRuntimeShader for RuntimeShader with fn as_runtime_shader(self) {
  self
}

///|
pub extend RuntimeShader with IsRuntimeShader::{as_runtime_shader}

///|
pub impl IsShader for RuntimeShader with fn as_shader(self) {
  Shader::from_jobject(self.0)
}

///|
pub extend RuntimeShader with IsShader::{as_shader}

///|
pub impl @JavaLang.IsObject for RuntimeShader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RuntimeShader with @JavaLang.IsObject::{as_object}

///|
let m_runtime_shader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates a new RuntimeShader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#RuntimeShader(java.lang.String)>
pub fn RuntimeShader::new(
  shader : String,
) -> RuntimeShader raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__new.borrow_args(1)
  args.set_string(0, shader)
  let made = m_runtime_shader__new.invoke_new(args)
  args.drop_locals()
  m_runtime_shader__new.release_args()
  match made {
    Some(obj) => RuntimeShader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimeShader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RuntimeShader::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_color_uniform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setColorUniform", b"(Ljava/lang/String;Landroid/graphics/Color;)V",
  false,
)

///|
/// Sets the uniform color value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setColorUniform(java.lang.String,%20android.graphics.Color)>
pub fn[T : IsColor] RuntimeShader::set_color_uniform(
  self : RuntimeShader,
  uniform_name : String,
  color : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_color_uniform.borrow_args(2)
  args.set_string(0, uniform_name)
  let held1 = color.as_color().as_jobject()
  args.set_obj(1, held1)
  m_runtime_shader__set_color_uniform.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_color_uniform.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn RuntimeShader::set_color_uniform_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_color_uniform_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setColorUniform", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Sets the uniform color value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setColorUniform(java.lang.String,%20int)>
pub fn RuntimeShader::set_color_uniform_int(
  self : RuntimeShader,
  uniform_name : String,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_color_uniform_int.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_i32(1, color)
  m_runtime_shader__set_color_uniform_int.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_color_uniform_int.release_args()
}

///|
pub fn RuntimeShader::set_color_uniform_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_color_uniform_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setColorUniform", b"(Ljava/lang/String;J)V",
  false,
)

///|
/// Sets the uniform color value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setColorUniform(java.lang.String,%20long)>
pub fn RuntimeShader::set_color_uniform_long(
  self : RuntimeShader,
  uniform_name : String,
  color : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_color_uniform_long.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_i64(1, color)
  m_runtime_shader__set_color_uniform_long.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_color_uniform_long.release_args()
}

///|
pub fn RuntimeShader::set_color_uniform_long_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_float_uniform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setFloatUniform", b"(Ljava/lang/String;[F)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setFloatUniform(java.lang.String,%20float[])>
pub fn RuntimeShader::set_float_uniform(
  self : RuntimeShader,
  uniform_name : String,
  values : @JniRuntime.JFloatArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_float_uniform.borrow_args(2)
  args.set_string(0, uniform_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  m_runtime_shader__set_float_uniform.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_float_uniform.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn RuntimeShader::set_float_uniform_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_float_uniform_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setFloatUniform", b"(Ljava/lang/String;F)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setFloatUniform(java.lang.String,%20float)>
pub fn RuntimeShader::set_float_uniform_float(
  self : RuntimeShader,
  uniform_name : String,
  value : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_float_uniform_float.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_f32(1, value)
  m_runtime_shader__set_float_uniform_float.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_float_uniform_float.release_args()
}

///|
pub fn RuntimeShader::set_float_uniform_float_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_float_uniform_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setFloatUniform", b"(Ljava/lang/String;FF)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setFloatUniform(java.lang.String,%20float,%20float)>
pub fn RuntimeShader::set_float_uniform_float_float(
  self : RuntimeShader,
  uniform_name : String,
  value1 : Float,
  value2 : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_float_uniform_float_float.borrow_args(3)
  args.set_string(0, uniform_name)
  args.set_f32(1, value1)
  args.set_f32(2, value2)
  m_runtime_shader__set_float_uniform_float_float.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_float_uniform_float_float.release_args()
}

///|
pub fn RuntimeShader::set_float_uniform_float_float_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_float_uniform_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setFloatUniform", b"(Ljava/lang/String;FFF)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setFloatUniform(java.lang.String,%20float,%20float,%20float)>
pub fn RuntimeShader::set_float_uniform_float_float_float(
  self : RuntimeShader,
  uniform_name : String,
  value1 : Float,
  value2 : Float,
  value3 : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_float_uniform_float_float_float.borrow_args(
    4,
  )
  args.set_string(0, uniform_name)
  args.set_f32(1, value1)
  args.set_f32(2, value2)
  args.set_f32(3, value3)
  m_runtime_shader__set_float_uniform_float_float_float.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_runtime_shader__set_float_uniform_float_float_float.release_args()
}

///|
pub fn RuntimeShader::set_float_uniform_float_float_float_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_float_uniform_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setFloatUniform", b"(Ljava/lang/String;FFFF)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setFloatUniform(java.lang.String,%20float,%20float,%20float,%20float)>
pub fn RuntimeShader::set_float_uniform_float_float_float_float(
  self : RuntimeShader,
  uniform_name : String,
  value1 : Float,
  value2 : Float,
  value3 : Float,
  value4 : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_float_uniform_float_float_float_float.borrow_args(
    5,
  )
  args.set_string(0, uniform_name)
  args.set_f32(1, value1)
  args.set_f32(2, value2)
  args.set_f32(3, value3)
  args.set_f32(4, value4)
  m_runtime_shader__set_float_uniform_float_float_float_float.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_runtime_shader__set_float_uniform_float_float_float_float.release_args()
}

///|
pub fn RuntimeShader::set_float_uniform_float_float_float_float_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_input_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setInputBuffer", b"(Ljava/lang/String;Landroid/graphics/BitmapShader;)V",
  false,
)

///|
/// Assigns the uniform shader to the provided shader parameter.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setInputBuffer(java.lang.String,%20android.graphics.BitmapShader)>
pub fn[T : IsBitmapShader] RuntimeShader::set_input_buffer(
  self : RuntimeShader,
  shader_name : String,
  shader : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_input_buffer.borrow_args(2)
  args.set_string(0, shader_name)
  let held1 = shader.as_bitmap_shader().as_jobject()
  args.set_obj(1, held1)
  m_runtime_shader__set_input_buffer.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_input_buffer.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn RuntimeShader::set_input_buffer_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_input_shader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setInputShader", b"(Ljava/lang/String;Landroid/graphics/Shader;)V",
  false,
)

///|
/// Assigns the uniform shader to the provided shader parameter.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setInputShader(java.lang.String,%20android.graphics.Shader)>
pub fn[T : IsShader] RuntimeShader::set_input_shader(
  self : RuntimeShader,
  shader_name : String,
  shader : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_input_shader.borrow_args(2)
  args.set_string(0, shader_name)
  let held1 = shader.as_shader().as_jobject()
  args.set_obj(1, held1)
  m_runtime_shader__set_input_shader.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_input_shader.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn RuntimeShader::set_input_shader_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_int_uniform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setIntUniform", b"(Ljava/lang/String;[I)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setIntUniform(java.lang.String,%20int[])>
pub fn RuntimeShader::set_int_uniform(
  self : RuntimeShader,
  uniform_name : String,
  values : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_int_uniform.borrow_args(2)
  args.set_string(0, uniform_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  m_runtime_shader__set_int_uniform.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_int_uniform.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn RuntimeShader::set_int_uniform_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_int_uniform_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setIntUniform", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setIntUniform(java.lang.String,%20int)>
pub fn RuntimeShader::set_int_uniform_int(
  self : RuntimeShader,
  uniform_name : String,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_int_uniform_int.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_i32(1, value)
  m_runtime_shader__set_int_uniform_int.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_int_uniform_int.release_args()
}

///|
pub fn RuntimeShader::set_int_uniform_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_int_uniform_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setIntUniform", b"(Ljava/lang/String;II)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setIntUniform(java.lang.String,%20int,%20int)>
pub fn RuntimeShader::set_int_uniform_int_int(
  self : RuntimeShader,
  uniform_name : String,
  value1 : Int32,
  value2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_int_uniform_int_int.borrow_args(3)
  args.set_string(0, uniform_name)
  args.set_i32(1, value1)
  args.set_i32(2, value2)
  m_runtime_shader__set_int_uniform_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_int_uniform_int_int.release_args()
}

///|
pub fn RuntimeShader::set_int_uniform_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_int_uniform_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setIntUniform", b"(Ljava/lang/String;III)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setIntUniform(java.lang.String,%20int,%20int,%20int)>
pub fn RuntimeShader::set_int_uniform_int_int_int(
  self : RuntimeShader,
  uniform_name : String,
  value1 : Int32,
  value2 : Int32,
  value3 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_int_uniform_int_int_int.borrow_args(4)
  args.set_string(0, uniform_name)
  args.set_i32(1, value1)
  args.set_i32(2, value2)
  args.set_i32(3, value3)
  m_runtime_shader__set_int_uniform_int_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_int_uniform_int_int_int.release_args()
}

///|
pub fn RuntimeShader::set_int_uniform_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_runtime_shader__set_int_uniform_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RuntimeShader", b"setIntUniform", b"(Ljava/lang/String;IIII)V",
  false,
)

///|
/// Sets the uniform value corresponding to this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RuntimeShader#setIntUniform(java.lang.String,%20int,%20int,%20int,%20int)>
pub fn RuntimeShader::set_int_uniform_int_int_int_int(
  self : RuntimeShader,
  uniform_name : String,
  value1 : Int32,
  value2 : Int32,
  value3 : Int32,
  value4 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_runtime_shader__set_int_uniform_int_int_int_int.borrow_args(5)
  args.set_string(0, uniform_name)
  args.set_i32(1, value1)
  args.set_i32(2, value2)
  args.set_i32(3, value3)
  args.set_i32(4, value4)
  m_runtime_shader__set_int_uniform_int_int_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime_shader__set_int_uniform_int_int_int_int.release_args()
}

///|
pub fn RuntimeShader::set_int_uniform_int_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] RuntimeShader::cast(
  obj : T,
) -> RuntimeShader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return true if the shader has a non-identity local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#getLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RuntimeShader::get_local_matrix(
  self : RuntimeShader,
  local_m : T,
) -> Bool {
  self.as_shader().get_local_matrix(local_m)
}

///|
/// Set the shader's local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#setLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RuntimeShader::set_local_matrix(
  self : RuntimeShader,
  local_m : T?,
) -> Unit {
  self.as_shader().set_local_matrix(local_m)
}
