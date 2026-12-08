///|
/// Docs: <https://developer.android.com/reference/android/text/method/HideReturnsTransformationMethod>
/// java: android.text.method.HideReturnsTransformationMethod
pub struct HideReturnsTransformationMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HideReturnsTransformationMethod with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HideReturnsTransformationMethod with fn from_jobject(
  obj,
) {
  HideReturnsTransformationMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for HideReturnsTransformationMethod with fn static_class_name() {
  Some(b"android/text/method/HideReturnsTransformationMethod")
}

///|
pub impl Eq for HideReturnsTransformationMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HideReturnsTransformationMethod with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HideReturnsTransformationMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HideReturnsTransformationMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HideReturnsTransformationMethod with Eq::{equal, not_equal}

///|
pub extend HideReturnsTransformationMethod with Hash::{hash_combine, hash}

///|
pub extend HideReturnsTransformationMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for HideReturnsTransformationMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HideReturnsTransformationMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HideReturnsTransformationMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsHideReturnsTransformationMethod {
  fn as_hide_returns_transformation_method(Self) -> HideReturnsTransformationMethod
}

///|
pub impl IsHideReturnsTransformationMethod for HideReturnsTransformationMethod with fn as_hide_returns_transformation_method(
  self,
) {
  self
}

///|
pub extend HideReturnsTransformationMethod with IsHideReturnsTransformationMethod::{
  as_hide_returns_transformation_method,
}

///|
pub impl IsReplacementTransformationMethod for HideReturnsTransformationMethod with fn as_replacement_transformation_method(
  self,
) {
  ReplacementTransformationMethod::from_jobject(self.0)
}

///|
pub extend HideReturnsTransformationMethod with IsReplacementTransformationMethod::{
  as_replacement_transformation_method,
}

///|
pub impl IsTransformationMethod for HideReturnsTransformationMethod with fn as_transformation_method(
  self,
) {
  TransformationMethod::from_jobject(self.0)
}

///|
pub extend HideReturnsTransformationMethod with IsTransformationMethod::{
  as_transformation_method,
}

///|
pub impl @JavaLang.IsObject for HideReturnsTransformationMethod with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HideReturnsTransformationMethod with @JavaLang.IsObject::{as_object}

///|
let m_hide_returns_transformation_method__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/HideReturnsTransformationMethod", b"getInstance", b"()Landroid/text/method/HideReturnsTransformationMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/HideReturnsTransformationMethod#getInstance()>
pub fn HideReturnsTransformationMethod::instance() -> HideReturnsTransformationMethod? {
  let value = m_hide_returns_transformation_method__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(HideReturnsTransformationMethod::from_jobject(obj))
  }
}

///|
let m_hide_returns_transformation_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/HideReturnsTransformationMethod", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/HideReturnsTransformationMethod#HideReturnsTransformationMethod()>
pub fn HideReturnsTransformationMethod::new() -> HideReturnsTransformationMethod {
  let made = m_hide_returns_transformation_method__new.invoke_new_0()
  match made {
    Some(obj) => HideReturnsTransformationMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HideReturnsTransformationMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_hide_returns_transformation_method__original : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/HideReturnsTransformationMethod", b"getOriginal", b"()[C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/HideReturnsTransformationMethod#getOriginal()>
pub fn HideReturnsTransformationMethod::original(
  self : HideReturnsTransformationMethod,
) -> @JniRuntime.JCharArray? {
  let value = m_hide_returns_transformation_method__original.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_hide_returns_transformation_method__replacement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/HideReturnsTransformationMethod", b"getReplacement", b"()[C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/HideReturnsTransformationMethod#getReplacement()>
pub fn HideReturnsTransformationMethod::replacement(
  self : HideReturnsTransformationMethod,
) -> @JniRuntime.JCharArray? {
  let value = m_hide_returns_transformation_method__replacement.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] HideReturnsTransformationMethod::cast(
  obj : T,
) -> HideReturnsTransformationMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#getTransformation(java.lang.CharSequence,%20android.view.View)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidView.IsView] HideReturnsTransformationMethod::get_transformation(
  self : HideReturnsTransformationMethod,
  source : T0,
  v : T1,
) -> @JavaLang.CharSequence? {
  self.as_replacement_transformation_method().get_transformation(source, v)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#onFocusChanged(android.view.View,%20java.lang.CharSequence,%20boolean,%20int,%20android.graphics.Rect)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @JavaLang.ToCharSequence,
  T4 : @AndroidGraphics.IsRect,
] HideReturnsTransformationMethod::on_focus_changed(
  self : HideReturnsTransformationMethod,
  view : T0,
  source_text : T1,
  focused : Bool,
  direction : Int32,
  previously_focused_rect : T4,
) -> Unit {
  self
  .as_replacement_transformation_method()
  .on_focus_changed(
    view, source_text, focused, direction, previously_focused_rect,
  )
}
