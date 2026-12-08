///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation>
/// java: android.view.animation.Transformation
pub struct Transformation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Transformation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Transformation with fn from_jobject(obj) {
  Transformation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Transformation with fn static_class_name() {
  Some(b"android/view/animation/Transformation")
}

///|
pub impl Eq for Transformation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Transformation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Transformation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Transformation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Transformation with Eq::{equal, not_equal}

///|
pub extend Transformation with Hash::{hash_combine, hash}

///|
pub extend Transformation with Show::{output, to_string}

///|
pub impl @debug.Debug for Transformation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Transformation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Transformation with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransformation {
  fn as_transformation(Self) -> Transformation
}

///|
pub impl IsTransformation for Transformation with fn as_transformation(self) {
  self
}

///|
pub extend Transformation with IsTransformation::{as_transformation}

///|
pub impl @JavaLang.IsObject for Transformation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Transformation with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#TYPE_ALPHA>
pub const Transformation_TYPE_ALPHA : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#TYPE_BOTH>
pub const Transformation_TYPE_BOTH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#TYPE_IDENTITY>
pub const Transformation_TYPE_IDENTITY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#TYPE_MATRIX>
pub const Transformation_TYPE_MATRIX : Int32 = 2

///|
let f_transformation__m_alpha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/Transformation", b"mAlpha", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#mAlpha>
pub fn Transformation::get_m_alpha(self : Transformation) -> Float {
  f_transformation__m_alpha.get_f32(self.0)
}

///|
pub fn Transformation::set_m_alpha(
  self : Transformation,
  value : Float,
) -> Unit {
  f_transformation__m_alpha.set_f32(self.0, value)
}

///|
let f_transformation__m_matrix : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/Transformation", b"mMatrix", b"Landroid/graphics/Matrix;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#mMatrix>
pub fn Transformation::get_m_matrix(
  self : Transformation,
) -> @AndroidGraphics.Matrix? {
  match f_transformation__m_matrix.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphics.Matrix::from_jobject(obj))
  }
}

///|
pub fn Transformation::set_m_matrix(
  self : Transformation,
  value : @AndroidGraphics.Matrix,
) -> Unit {
  f_transformation__m_matrix.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_transformation__m_transformation_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/Transformation", b"mTransformationType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#mTransformationType>
pub fn Transformation::get_m_transformation_type(
  self : Transformation,
) -> Int32 {
  f_transformation__m_transformation_type.get_i32(self.0)
}

///|
pub fn Transformation::set_m_transformation_type(
  self : Transformation,
  value : Int32,
) -> Unit {
  f_transformation__m_transformation_type.set_i32(self.0, value)
}

///|
let m_transformation__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"getAlpha", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#getAlpha()>
pub fn Transformation::alpha(self : Transformation) -> Float {
  let value = m_transformation__alpha.invoke_f32_0(self.0)
  value
}

///|
let m_transformation__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#clear()>
pub fn Transformation::clear(self : Transformation) -> Unit {
  m_transformation__clear.invoke_void_0(self.0)
}

///|
let m_transformation__compose : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"compose", b"(Landroid/view/animation/Transformation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#compose(android.view.animation.Transformation)>
pub fn[T : IsTransformation] Transformation::compose(
  self : Transformation,
  t : T,
) -> Unit {
  m_transformation__compose.invoke_void_obj(
    self.0,
    t.as_transformation().as_jobject(),
  )
}

///|
let m_transformation__matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"getMatrix", b"()Landroid/graphics/Matrix;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#getMatrix()>
pub fn Transformation::matrix(
  self : Transformation,
) -> @AndroidGraphics.Matrix? {
  let value = m_transformation__matrix.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Matrix::from_jobject(obj))
  }
}

///|
let m_transformation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#Transformation()>
pub fn Transformation::new() -> Transformation {
  let made = m_transformation__new.invoke_new_0()
  match made {
    Some(obj) => Transformation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Transformation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_transformation__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"set", b"(Landroid/view/animation/Transformation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#set(android.view.animation.Transformation)>
pub fn[T : IsTransformation] Transformation::set(
  self : Transformation,
  t : T,
) -> Unit {
  m_transformation__set.invoke_void_obj(
    self.0,
    t.as_transformation().as_jobject(),
  )
}

///|
let m_transformation__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"setAlpha", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#setAlpha(float)>
pub fn Transformation::set_alpha(self : Transformation, alpha : Float) -> Unit {
  m_transformation__set_alpha.invoke_void_f32(self.0, alpha)
}

///|
let m_transformation__set_transformation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"setTransformationType", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#setTransformationType(int)>
pub fn Transformation::set_transformation_type(
  self : Transformation,
  transformation_type : Int32,
) -> Unit {
  m_transformation__set_transformation_type.invoke_void_i32(
    self.0,
    transformation_type,
  )
}

///|
let m_transformation__to_short_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"toShortString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#toShortString()>
pub fn Transformation::to_short_string(self : Transformation) -> String? {
  let value = m_transformation__to_short_string.invoke_string_0(self.0)
  value
}

///|
let m_transformation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#toString()>
pub fn Transformation::to_string_(self : Transformation) -> String? {
  let value = m_transformation__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_transformation__transformation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Transformation", b"getTransformationType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Transformation#getTransformationType()>
pub fn Transformation::transformation_type(self : Transformation) -> Int32 {
  let value = m_transformation__transformation_type.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Transformation::cast(
  obj : T,
) -> Transformation? {
  @JniRuntime.cast(obj.as_jobject())
}
