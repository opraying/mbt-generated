///|
/// Shader is the base class for objects that return horizontal spans of colors during drawing.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader>
/// java: android.graphics.Shader
pub struct Shader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Shader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Shader with fn from_jobject(obj) {
  Shader(obj)
}

///|
pub impl @JniRuntime.JavaObject for Shader with fn static_class_name() {
  Some(b"android/graphics/Shader")
}

///|
pub impl Eq for Shader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Shader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Shader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Shader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Shader with Eq::{equal, not_equal}

///|
pub extend Shader with Hash::{hash_combine, hash}

///|
pub extend Shader with Show::{output, to_string}

///|
pub impl @debug.Debug for Shader with fn to_repr(self) {
  @debug.Repr::opaque_("Shader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Shader with @debug.Debug::{to_repr}

///|
pub(open) trait IsShader {
  fn as_shader(Self) -> Shader
}

///|
pub impl IsShader for Shader with fn as_shader(self) {
  self
}

///|
pub extend Shader with IsShader::{as_shader}

///|
pub impl @JavaLang.IsObject for Shader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Shader with @JavaLang.IsObject::{as_object}

///|
let m_shader__get_local_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Shader", b"getLocalMatrix", b"(Landroid/graphics/Matrix;)Z",
  false,
)

///|
/// Return true if the shader has a non-identity local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#getLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] Shader::get_local_matrix(
  self : Shader,
  local_m : T,
) -> Bool {
  let value = m_shader__get_local_matrix.invoke_bool_obj(
    self.0,
    local_m.as_matrix().as_jobject(),
  )
  value
}

///|
let m_shader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Shader", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#Shader()>
pub fn Shader::new() -> Shader {
  let made = m_shader__new.invoke_new_0()
  match made {
    Some(obj) => Shader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Shader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_shader__set_local_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Shader", b"setLocalMatrix", b"(Landroid/graphics/Matrix;)V",
  false,
)

///|
/// Set the shader's local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#setLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] Shader::set_local_matrix(
  self : Shader,
  local_m : T?,
) -> Unit {
  let held0 = match local_m {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_matrix().as_jobject()
  }
  m_shader__set_local_matrix.invoke_void_obj(self.0, held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Shader::cast(obj : T) -> Shader? {
  @JniRuntime.cast(obj.as_jobject())
}
