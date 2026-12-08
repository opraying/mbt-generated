///|
/// Docs: <https://developer.android.com/reference/android/text/method/SingleLineTransformationMethod>
/// java: android.text.method.SingleLineTransformationMethod
pub struct SingleLineTransformationMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SingleLineTransformationMethod with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SingleLineTransformationMethod with fn from_jobject(
  obj,
) {
  SingleLineTransformationMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for SingleLineTransformationMethod with fn static_class_name() {
  Some(b"android/text/method/SingleLineTransformationMethod")
}

///|
pub impl Eq for SingleLineTransformationMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SingleLineTransformationMethod with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SingleLineTransformationMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SingleLineTransformationMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SingleLineTransformationMethod with Eq::{equal, not_equal}

///|
pub extend SingleLineTransformationMethod with Hash::{hash_combine, hash}

///|
pub extend SingleLineTransformationMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for SingleLineTransformationMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SingleLineTransformationMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SingleLineTransformationMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsSingleLineTransformationMethod {
  fn as_single_line_transformation_method(Self) -> SingleLineTransformationMethod
}

///|
pub impl IsSingleLineTransformationMethod for SingleLineTransformationMethod with fn as_single_line_transformation_method(
  self,
) {
  self
}

///|
pub extend SingleLineTransformationMethod with IsSingleLineTransformationMethod::{
  as_single_line_transformation_method,
}

///|
pub impl IsReplacementTransformationMethod for SingleLineTransformationMethod with fn as_replacement_transformation_method(
  self,
) {
  ReplacementTransformationMethod::from_jobject(self.0)
}

///|
pub extend SingleLineTransformationMethod with IsReplacementTransformationMethod::{
  as_replacement_transformation_method,
}

///|
pub impl IsTransformationMethod for SingleLineTransformationMethod with fn as_transformation_method(
  self,
) {
  TransformationMethod::from_jobject(self.0)
}

///|
pub extend SingleLineTransformationMethod with IsTransformationMethod::{
  as_transformation_method,
}

///|
pub impl @JavaLang.IsObject for SingleLineTransformationMethod with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SingleLineTransformationMethod with @JavaLang.IsObject::{as_object}

///|
let m_single_line_transformation_method__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/SingleLineTransformationMethod", b"getInstance", b"()Landroid/text/method/SingleLineTransformationMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/SingleLineTransformationMethod#getInstance()>
pub fn SingleLineTransformationMethod::instance() -> SingleLineTransformationMethod? {
  let value = m_single_line_transformation_method__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(SingleLineTransformationMethod::from_jobject(obj))
  }
}

///|
let m_single_line_transformation_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/SingleLineTransformationMethod", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/SingleLineTransformationMethod#SingleLineTransformationMethod()>
pub fn SingleLineTransformationMethod::new() -> SingleLineTransformationMethod {
  let made = m_single_line_transformation_method__new.invoke_new_0()
  match made {
    Some(obj) => SingleLineTransformationMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SingleLineTransformationMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_single_line_transformation_method__original : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/SingleLineTransformationMethod", b"getOriginal", b"()[C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/SingleLineTransformationMethod#getOriginal()>
pub fn SingleLineTransformationMethod::original(
  self : SingleLineTransformationMethod,
) -> @JniRuntime.JCharArray? {
  let value = m_single_line_transformation_method__original.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_single_line_transformation_method__replacement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/SingleLineTransformationMethod", b"getReplacement", b"()[C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/SingleLineTransformationMethod#getReplacement()>
pub fn SingleLineTransformationMethod::replacement(
  self : SingleLineTransformationMethod,
) -> @JniRuntime.JCharArray? {
  let value = m_single_line_transformation_method__replacement.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SingleLineTransformationMethod::cast(
  obj : T,
) -> SingleLineTransformationMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#getTransformation(java.lang.CharSequence,%20android.view.View)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidView.IsView] SingleLineTransformationMethod::get_transformation(
  self : SingleLineTransformationMethod,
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
] SingleLineTransformationMethod::on_focus_changed(
  self : SingleLineTransformationMethod,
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
