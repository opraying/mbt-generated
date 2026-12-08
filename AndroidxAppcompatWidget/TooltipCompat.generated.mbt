///|
/// Helper class used to emulate the behavior of `View#setTooltipText(CharSequence)` prior to API level 26.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TooltipCompat>
/// java: androidx.appcompat.widget.TooltipCompat
pub struct TooltipCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TooltipCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TooltipCompat with fn from_jobject(obj) {
  TooltipCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for TooltipCompat with fn static_class_name() {
  Some(b"androidx/appcompat/widget/TooltipCompat")
}

///|
pub impl Eq for TooltipCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TooltipCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TooltipCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TooltipCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TooltipCompat with Eq::{equal, not_equal}

///|
pub extend TooltipCompat with Hash::{hash_combine, hash}

///|
pub extend TooltipCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for TooltipCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TooltipCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TooltipCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsTooltipCompat {
  fn as_tooltip_compat(Self) -> TooltipCompat
}

///|
pub impl IsTooltipCompat for TooltipCompat with fn as_tooltip_compat(self) {
  self
}

///|
pub extend TooltipCompat with IsTooltipCompat::{as_tooltip_compat}

///|
pub impl @JavaLang.IsObject for TooltipCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TooltipCompat with @JavaLang.IsObject::{as_object}

///|
let m_tooltip_compat__set_tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TooltipCompat", b"setTooltipText", b"(Landroid/view/View;Ljava/lang/CharSequence;)V",
  true,
)

///|
/// Sets the tooltip text for the view.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TooltipCompat#setTooltipText(android.view.View,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.ToCharSequence] TooltipCompat::set_tooltip_text(
  view : T0,
  tooltip_text : T1,
) -> Unit {
  let args = m_tooltip_compat__set_tooltip_text.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = tooltip_text.to_char_sequence()
  args.set_obj(1, held1)
  m_tooltip_compat__set_tooltip_text.invoke_static_void(args)
  m_tooltip_compat__set_tooltip_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] TooltipCompat::cast(
  obj : T,
) -> TooltipCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
