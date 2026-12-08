///|
/// Listener to respond to the AutoCompleteTextView's completion list being dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView.OnDismissListener>
/// java: android.widget.AutoCompleteTextView$OnDismissListener
pub struct AutoCompleteTextView_OnDismissListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView_OnDismissListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView_OnDismissListener with fn from_jobject(
  obj,
) {
  AutoCompleteTextView_OnDismissListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView_OnDismissListener with fn static_class_name() {
  Some(b"android/widget/AutoCompleteTextView$OnDismissListener")
}

///|
pub impl Eq for AutoCompleteTextView_OnDismissListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AutoCompleteTextView_OnDismissListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutoCompleteTextView_OnDismissListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutoCompleteTextView_OnDismissListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutoCompleteTextView_OnDismissListener with Eq::{equal, not_equal}

///|
pub extend AutoCompleteTextView_OnDismissListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AutoCompleteTextView_OnDismissListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AutoCompleteTextView_OnDismissListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AutoCompleteTextView_OnDismissListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutoCompleteTextView_OnDismissListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutoCompleteTextView_OnDismissListener {
  fn as_auto_complete_text_view_on_dismiss_listener(Self) -> AutoCompleteTextView_OnDismissListener
}

///|
pub impl IsAutoCompleteTextView_OnDismissListener for AutoCompleteTextView_OnDismissListener with fn as_auto_complete_text_view_on_dismiss_listener(
  self,
) {
  self
}

///|
pub extend AutoCompleteTextView_OnDismissListener with IsAutoCompleteTextView_OnDismissListener::{
  as_auto_complete_text_view_on_dismiss_listener,
}

///|
pub impl @JavaLang.IsObject for AutoCompleteTextView_OnDismissListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView_OnDismissListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_auto_complete_text_view_on_dismiss_listener__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView$OnDismissListener", b"onDismiss", b"()V",
  false,
)

///|
/// This method will be invoked whenever the AutoCompleteTextView's list of completion options has been dismissed and is no longer available for user interaction.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView.OnDismissListener#onDismiss()>
pub fn AutoCompleteTextView_OnDismissListener::on_dismiss(
  self : AutoCompleteTextView_OnDismissListener,
) -> Unit {
  m_auto_complete_text_view_on_dismiss_listener__on_dismiss.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AutoCompleteTextView_OnDismissListener::cast(
  obj : T,
) -> AutoCompleteTextView_OnDismissListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.AutoCompleteTextView$OnDismissListener.onDismiss`.
pub fn AutoCompleteTextView_OnDismissListener::implement(
  on_dismiss : () -> Unit raise?,
) -> AutoCompleteTextView_OnDismissListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AutoCompleteTextView$OnDismissListener"],
    (__sig, _args) => {
      if __sig == "onDismiss()V" {
        on_dismiss()
        None
      } else {
        None
      }
    },
  )
  AutoCompleteTextView_OnDismissListener::from_jobject(__proxy)
}
