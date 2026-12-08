///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod>
/// java: android.text.method.ReplacementTransformationMethod
pub struct ReplacementTransformationMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReplacementTransformationMethod with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReplacementTransformationMethod with fn from_jobject(
  obj,
) {
  ReplacementTransformationMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReplacementTransformationMethod with fn static_class_name() {
  Some(b"android/text/method/ReplacementTransformationMethod")
}

///|
pub impl Eq for ReplacementTransformationMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReplacementTransformationMethod with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReplacementTransformationMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReplacementTransformationMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReplacementTransformationMethod with Eq::{equal, not_equal}

///|
pub extend ReplacementTransformationMethod with Hash::{hash_combine, hash}

///|
pub extend ReplacementTransformationMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for ReplacementTransformationMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReplacementTransformationMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReplacementTransformationMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsReplacementTransformationMethod {
  fn as_replacement_transformation_method(Self) -> ReplacementTransformationMethod
}

///|
pub impl IsReplacementTransformationMethod for ReplacementTransformationMethod with fn as_replacement_transformation_method(
  self,
) {
  self
}

///|
pub extend ReplacementTransformationMethod with IsReplacementTransformationMethod::{
  as_replacement_transformation_method,
}

///|
pub impl IsTransformationMethod for ReplacementTransformationMethod with fn as_transformation_method(
  self,
) {
  TransformationMethod::from_jobject(self.0)
}

///|
pub extend ReplacementTransformationMethod with IsTransformationMethod::{
  as_transformation_method,
}

///|
pub impl @JavaLang.IsObject for ReplacementTransformationMethod with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReplacementTransformationMethod with @JavaLang.IsObject::{as_object}

///|
let m_replacement_transformation_method__get_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ReplacementTransformationMethod", b"getTransformation", b"(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#getTransformation(java.lang.CharSequence,%20android.view.View)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidView.IsView] ReplacementTransformationMethod::get_transformation(
  self : ReplacementTransformationMethod,
  source : T0,
  v : T1,
) -> @JavaLang.CharSequence? {
  let value = m_replacement_transformation_method__get_transformation.invoke_obj_obj_obj(
    self.0,
    source.to_char_sequence(),
    v.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_replacement_transformation_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ReplacementTransformationMethod", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#ReplacementTransformationMethod()>
pub fn ReplacementTransformationMethod::new() -> ReplacementTransformationMethod {
  let made = m_replacement_transformation_method__new.invoke_new_0()
  match made {
    Some(obj) => ReplacementTransformationMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReplacementTransformationMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_replacement_transformation_method__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ReplacementTransformationMethod", b"onFocusChanged", b"(Landroid/view/View;Ljava/lang/CharSequence;ZILandroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#onFocusChanged(android.view.View,%20java.lang.CharSequence,%20boolean,%20int,%20android.graphics.Rect)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @JavaLang.ToCharSequence,
  T4 : @AndroidGraphics.IsRect,
] ReplacementTransformationMethod::on_focus_changed(
  self : ReplacementTransformationMethod,
  view : T0,
  source_text : T1,
  focused : Bool,
  direction : Int32,
  previously_focused_rect : T4,
) -> Unit {
  let args = m_replacement_transformation_method__on_focus_changed.borrow_args(
    5,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = source_text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_bool(2, focused)
  args.set_i32(3, direction)
  let held4 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(4, held4)
  m_replacement_transformation_method__on_focus_changed.invoke_void(
    self.0,
    args,
  )
  m_replacement_transformation_method__on_focus_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
let m_replacement_transformation_method__original : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ReplacementTransformationMethod", b"getOriginal", b"()[C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#getOriginal()>
pub fn ReplacementTransformationMethod::original(
  self : ReplacementTransformationMethod,
) -> @JniRuntime.JCharArray? {
  let value = m_replacement_transformation_method__original.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_replacement_transformation_method__replacement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ReplacementTransformationMethod", b"getReplacement", b"()[C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ReplacementTransformationMethod#getReplacement()>
pub fn ReplacementTransformationMethod::replacement(
  self : ReplacementTransformationMethod,
) -> @JniRuntime.JCharArray? {
  let value = m_replacement_transformation_method__replacement.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ReplacementTransformationMethod::cast(
  obj : T,
) -> ReplacementTransformationMethod? {
  @JniRuntime.cast(obj.as_jobject())
}
