///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ShaderKt>
/// java: androidx.core.graphics.ShaderKt
pub struct ShaderKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShaderKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShaderKt with fn from_jobject(obj) {
  ShaderKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShaderKt with fn static_class_name() {
  Some(b"androidx/core/graphics/ShaderKt")
}

///|
pub impl Eq for ShaderKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShaderKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShaderKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShaderKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShaderKt with Eq::{equal, not_equal}

///|
pub extend ShaderKt with Hash::{hash_combine, hash}

///|
pub extend ShaderKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ShaderKt with fn to_repr(self) {
  @debug.Repr::opaque_("ShaderKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ShaderKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsShaderKt {
  fn as_shader_kt(Self) -> ShaderKt
}

///|
pub impl IsShaderKt for ShaderKt with fn as_shader_kt(self) {
  self
}

///|
pub extend ShaderKt with IsShaderKt::{as_shader_kt}

///|
pub impl @JavaLang.IsObject for ShaderKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShaderKt with @JavaLang.IsObject::{as_object}

///|
let m_shader_kt__transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ShaderKt", b"transform", b"(Landroid/graphics/Shader;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Shader;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Matrix;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ShaderKt#transform(android.graphics.Shader,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsShader, T1 : @KotlinJvmFunctions.IsFunction1] ShaderKt::transform(
  receiver : T0,
  block : T1,
) -> Unit {
  let args = m_shader_kt__transform.borrow_args(2)
  let held0 = receiver.as_shader().as_jobject()
  args.set_obj(0, held0)
  let held1 = block.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_shader_kt__transform.invoke_static_void(args)
  m_shader_kt__transform.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ShaderKt::cast(obj : T) -> ShaderKt? {
  @JniRuntime.cast(obj.as_jobject())
}
