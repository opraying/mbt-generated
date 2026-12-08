///|
/// Base class defines a factory object that is called each time the drawable is resized (has a new width or height).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable.ShaderFactory>
/// java: android.graphics.drawable.ShapeDrawable$ShaderFactory
pub struct ShapeDrawable_ShaderFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShapeDrawable_ShaderFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShapeDrawable_ShaderFactory with fn from_jobject(
  obj,
) {
  ShapeDrawable_ShaderFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShapeDrawable_ShaderFactory with fn static_class_name() {
  Some(b"android/graphics/drawable/ShapeDrawable$ShaderFactory")
}

///|
pub impl Eq for ShapeDrawable_ShaderFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShapeDrawable_ShaderFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShapeDrawable_ShaderFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShapeDrawable_ShaderFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShapeDrawable_ShaderFactory with Eq::{equal, not_equal}

///|
pub extend ShapeDrawable_ShaderFactory with Hash::{hash_combine, hash}

///|
pub extend ShapeDrawable_ShaderFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for ShapeDrawable_ShaderFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShapeDrawable_ShaderFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShapeDrawable_ShaderFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsShapeDrawable_ShaderFactory {
  fn as_shape_drawable_shader_factory(Self) -> ShapeDrawable_ShaderFactory
}

///|
pub impl IsShapeDrawable_ShaderFactory for ShapeDrawable_ShaderFactory with fn as_shape_drawable_shader_factory(
  self,
) {
  self
}

///|
pub extend ShapeDrawable_ShaderFactory with IsShapeDrawable_ShaderFactory::{
  as_shape_drawable_shader_factory,
}

///|
pub impl @JavaLang.IsObject for ShapeDrawable_ShaderFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShapeDrawable_ShaderFactory with @JavaLang.IsObject::{as_object}

///|
let m_shape_drawable_shader_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable$ShaderFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable.ShaderFactory#ShaderFactory()>
pub fn ShapeDrawable_ShaderFactory::new() -> ShapeDrawable_ShaderFactory {
  let made = m_shape_drawable_shader_factory__new.invoke_new_0()
  match made {
    Some(obj) => ShapeDrawable_ShaderFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShapeDrawable_ShaderFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_shape_drawable_shader_factory__resize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ShapeDrawable$ShaderFactory", b"resize", b"(II)Landroid/graphics/Shader;",
  false,
)

///|
/// Returns the Shader to be drawn when a Drawable is drawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable.ShaderFactory#resize(int,%20int)>
pub fn ShapeDrawable_ShaderFactory::resize(
  self : ShapeDrawable_ShaderFactory,
  width : Int32,
  height : Int32,
) -> @AndroidGraphics.Shader? {
  let value = m_shape_drawable_shader_factory__resize.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Shader::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ShapeDrawable_ShaderFactory::cast(
  obj : T,
) -> ShapeDrawable_ShaderFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
