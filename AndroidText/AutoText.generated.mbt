///|
/// This class accesses a dictionary of corrections to frequent misspellings.
/// Docs: <https://developer.android.com/reference/android/text/AutoText>
/// java: android.text.AutoText
pub struct AutoText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutoText with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutoText with fn from_jobject(obj) {
  AutoText(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutoText with fn static_class_name() {
  Some(b"android/text/AutoText")
}

///|
pub impl Eq for AutoText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutoText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutoText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutoText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutoText with Eq::{equal, not_equal}

///|
pub extend AutoText with Hash::{hash_combine, hash}

///|
pub extend AutoText with Show::{output, to_string}

///|
pub impl @debug.Debug for AutoText with fn to_repr(self) {
  @debug.Repr::opaque_("AutoText", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AutoText with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutoText {
  fn as_auto_text(Self) -> AutoText
}

///|
pub impl IsAutoText for AutoText with fn as_auto_text(self) {
  self
}

///|
pub extend AutoText with IsAutoText::{as_auto_text}

///|
pub impl @JavaLang.IsObject for AutoText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutoText with @JavaLang.IsObject::{as_object}

///|
let m_auto_text__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AutoText", b"get", b"(Ljava/lang/CharSequence;IILandroid/view/View;)Ljava/lang/String;",
  true,
)

///|
/// Retrieves a possible spelling correction for the specified range of text.
/// Docs: <https://developer.android.com/reference/android/text/AutoText#get(java.lang.CharSequence,%20int,%20int,%20android.view.View)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : @AndroidView.IsView] AutoText::get(
  src : T0,
  start : Int32,
  end : Int32,
  view : T3,
) -> String? {
  let args = m_auto_text__get.borrow_args(4)
  let held0 = src.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = view.as_view().as_jobject()
  args.set_obj(3, held3)
  let value = m_auto_text__get.invoke_static_string(args)
  m_auto_text__get.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_auto_text__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AutoText", b"getSize", b"(Landroid/view/View;)I", true,
)

///|
/// Returns the size of the auto text dictionary.
/// Docs: <https://developer.android.com/reference/android/text/AutoText#getSize(android.view.View)>
pub fn[T : @AndroidView.IsView] AutoText::get_size(view : T) -> Int32 {
  let value = m_auto_text__get_size.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AutoText::cast(obj : T) -> AutoText? {
  @JniRuntime.cast(obj.as_jobject())
}
