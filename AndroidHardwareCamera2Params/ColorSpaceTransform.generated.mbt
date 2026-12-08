///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform>
/// java: android.hardware.camera2.params.ColorSpaceTransform
pub struct ColorSpaceTransform(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpaceTransform with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpaceTransform with fn from_jobject(
  obj,
) {
  ColorSpaceTransform(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpaceTransform with fn static_class_name() {
  Some(b"android/hardware/camera2/params/ColorSpaceTransform")
}

///|
pub impl Eq for ColorSpaceTransform with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpaceTransform with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpaceTransform with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpaceTransform with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpaceTransform with Eq::{equal, not_equal}

///|
pub extend ColorSpaceTransform with Hash::{hash_combine, hash}

///|
pub extend ColorSpaceTransform with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpaceTransform with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpaceTransform",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpaceTransform with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpaceTransform {
  fn as_color_space_transform(Self) -> ColorSpaceTransform
}

///|
pub impl IsColorSpaceTransform for ColorSpaceTransform with fn as_color_space_transform(
  self,
) {
  self
}

///|
pub extend ColorSpaceTransform with IsColorSpaceTransform::{
  as_color_space_transform,
}

///|
pub impl @JavaLang.IsObject for ColorSpaceTransform with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpaceTransform with @JavaLang.IsObject::{as_object}

///|
let m_color_space_transform__copy_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"copyElements", b"([II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#copyElements(int[],%20int)>
pub fn ColorSpaceTransform::copy_elements(
  self : ColorSpaceTransform,
  destination : @JniRuntime.JIntArray,
  offset : Int32,
) -> Unit {
  m_color_space_transform__copy_elements.invoke_void_obj_i32(
    self.0,
    destination.as_jobject(),
    offset,
  )
}

///|
let m_color_space_transform__copy_elements_array_rational_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"copyElements", b"([Landroid/util/Rational;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#copyElements(android.util.Rational[],%20int)>
pub fn ColorSpaceTransform::copy_elements_array_rational_int(
  self : ColorSpaceTransform,
  destination : @JniRuntime.JObjectArray[@AndroidUtil.Rational],
  offset : Int32,
) -> Unit {
  m_color_space_transform__copy_elements_array_rational_int.invoke_void_obj_i32(
    self.0,
    destination.as_jobject(),
    offset,
  )
}

///|
let m_color_space_transform__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpaceTransform::equals(
  self : ColorSpaceTransform,
  obj : T,
) -> Bool {
  let value = m_color_space_transform__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_color_space_transform__get_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"getElement", b"(II)Landroid/util/Rational;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#getElement(int,%20int)>
pub fn ColorSpaceTransform::get_element(
  self : ColorSpaceTransform,
  column : Int32,
  row : Int32,
) -> @AndroidUtil.Rational? {
  let value = m_color_space_transform__get_element.invoke_obj_i32_i32(
    self.0,
    column,
    row,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Rational::from_jobject(obj))
  }
}

///|
let m_color_space_transform__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#hashCode()>
pub fn ColorSpaceTransform::hash_code(self : ColorSpaceTransform) -> Int32 {
  let value = m_color_space_transform__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_color_space_transform__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"<init>", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#ColorSpaceTransform(int[])>
pub fn ColorSpaceTransform::new(
  elements : @JniRuntime.JIntArray,
) -> ColorSpaceTransform {
  let made = m_color_space_transform__new.invoke_new_obj(elements.as_jobject())
  match made {
    Some(obj) => ColorSpaceTransform::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpaceTransform::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_transform__new_array_rational : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"<init>", b"([Landroid/util/Rational;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#ColorSpaceTransform(android.util.Rational[])>
pub fn ColorSpaceTransform::new_array_rational(
  elements : @JniRuntime.JObjectArray[@AndroidUtil.Rational],
) -> ColorSpaceTransform {
  let made = m_color_space_transform__new_array_rational.invoke_new_obj(
    elements.as_jobject(),
  )
  match made {
    Some(obj) => ColorSpaceTransform::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpaceTransform::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_transform__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceTransform", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceTransform#toString()>
pub fn ColorSpaceTransform::to_string_(self : ColorSpaceTransform) -> String? {
  let value = m_color_space_transform__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpaceTransform::cast(
  obj : T,
) -> ColorSpaceTransform? {
  @JniRuntime.cast(obj.as_jobject())
}
