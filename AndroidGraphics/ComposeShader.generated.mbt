///|
/// A subclass of shader that returns the composition of two other shaders, combined by an `android.graphics.Xfermode` subclass.
/// Docs: <https://developer.android.com/reference/android/graphics/ComposeShader>
/// java: android.graphics.ComposeShader
pub struct ComposeShader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComposeShader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComposeShader with fn from_jobject(obj) {
  ComposeShader(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComposeShader with fn static_class_name() {
  Some(b"android/graphics/ComposeShader")
}

///|
pub impl Eq for ComposeShader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComposeShader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComposeShader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComposeShader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComposeShader with Eq::{equal, not_equal}

///|
pub extend ComposeShader with Hash::{hash_combine, hash}

///|
pub extend ComposeShader with Show::{output, to_string}

///|
pub impl @debug.Debug for ComposeShader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComposeShader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComposeShader with @debug.Debug::{to_repr}

///|
pub(open) trait IsComposeShader {
  fn as_compose_shader(Self) -> ComposeShader
}

///|
pub impl IsComposeShader for ComposeShader with fn as_compose_shader(self) {
  self
}

///|
pub extend ComposeShader with IsComposeShader::{as_compose_shader}

///|
pub impl IsShader for ComposeShader with fn as_shader(self) {
  Shader::from_jobject(self.0)
}

///|
pub extend ComposeShader with IsShader::{as_shader}

///|
pub impl @JavaLang.IsObject for ComposeShader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComposeShader with @JavaLang.IsObject::{as_object}

///|
let m_compose_shader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ComposeShader", b"<init>", b"(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Create a new compose shader, given shaders A, B, and a combining PorterDuff mode.
/// Docs: <https://developer.android.com/reference/android/graphics/ComposeShader#ComposeShader(android.graphics.Shader,%20android.graphics.Shader,%20android.graphics.PorterDuff.Mode)>
pub fn[T0 : IsShader, T1 : IsShader, T2 : IsPorterDuff_Mode] ComposeShader::new(
  shader_a : T0,
  shader_b : T1,
  mode : T2,
) -> ComposeShader {
  let args = m_compose_shader__new.borrow_args(3)
  let held0 = shader_a.as_shader().as_jobject()
  args.set_obj(0, held0)
  let held1 = shader_b.as_shader().as_jobject()
  args.set_obj(1, held1)
  let held2 = mode.as_porter_duff_mode().as_jobject()
  args.set_obj(2, held2)
  let made = m_compose_shader__new.invoke_new(args)
  m_compose_shader__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ComposeShader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComposeShader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_compose_shader__new_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ComposeShader", b"<init>", b"(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Create a new compose shader, given shaders A, B, and a combining PorterDuff mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ComposeShader#ComposeShader(android.graphics.Shader,%20android.graphics.Shader,%20android.graphics.BlendMode)>
pub fn[T0 : IsShader, T1 : IsShader, T2 : IsBlendMode] ComposeShader::new_blend_mode(
  shader_a : T0,
  shader_b : T1,
  blend_mode : T2,
) -> ComposeShader raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_compose_shader__new_blend_mode.borrow_args(3)
  let held0 = shader_a.as_shader().as_jobject()
  args.set_obj(0, held0)
  let held1 = shader_b.as_shader().as_jobject()
  args.set_obj(1, held1)
  let held2 = blend_mode.as_blend_mode().as_jobject()
  args.set_obj(2, held2)
  let made = m_compose_shader__new_blend_mode.invoke_new(args)
  m_compose_shader__new_blend_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ComposeShader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComposeShader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ComposeShader::new_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_compose_shader__new_xfermode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ComposeShader", b"<init>", b"(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/Xfermode;)V",
  false,
)

///|
/// Create a new compose shader, given shaders A, B, and a combining mode.
/// Docs: <https://developer.android.com/reference/android/graphics/ComposeShader#ComposeShader(android.graphics.Shader,%20android.graphics.Shader,%20android.graphics.Xfermode)>
pub fn[T0 : IsShader, T1 : IsShader, T2 : IsXfermode] ComposeShader::new_xfermode(
  shader_a : T0,
  shader_b : T1,
  mode : T2,
) -> ComposeShader {
  let args = m_compose_shader__new_xfermode.borrow_args(3)
  let held0 = shader_a.as_shader().as_jobject()
  args.set_obj(0, held0)
  let held1 = shader_b.as_shader().as_jobject()
  args.set_obj(1, held1)
  let held2 = mode.as_xfermode().as_jobject()
  args.set_obj(2, held2)
  let made = m_compose_shader__new_xfermode.invoke_new(args)
  m_compose_shader__new_xfermode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ComposeShader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComposeShader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComposeShader::cast(
  obj : T,
) -> ComposeShader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return true if the shader has a non-identity local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#getLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] ComposeShader::get_local_matrix(
  self : ComposeShader,
  local_m : T,
) -> Bool {
  self.as_shader().get_local_matrix(local_m)
}

///|
/// Set the shader's local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#setLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] ComposeShader::set_local_matrix(
  self : ComposeShader,
  local_m : T?,
) -> Unit {
  self.as_shader().set_local_matrix(local_m)
}
