///|
/// Listener that is called when this popup window is dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow.OnDismissListener>
/// java: android.widget.PopupWindow$OnDismissListener
pub struct PopupWindow_OnDismissListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PopupWindow_OnDismissListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PopupWindow_OnDismissListener with fn from_jobject(
  obj,
) {
  PopupWindow_OnDismissListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PopupWindow_OnDismissListener with fn static_class_name() {
  Some(b"android/widget/PopupWindow$OnDismissListener")
}

///|
pub impl Eq for PopupWindow_OnDismissListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PopupWindow_OnDismissListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PopupWindow_OnDismissListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PopupWindow_OnDismissListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PopupWindow_OnDismissListener with Eq::{equal, not_equal}

///|
pub extend PopupWindow_OnDismissListener with Hash::{hash_combine, hash}

///|
pub extend PopupWindow_OnDismissListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PopupWindow_OnDismissListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PopupWindow_OnDismissListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PopupWindow_OnDismissListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPopupWindow_OnDismissListener {
  fn as_popup_window_on_dismiss_listener(Self) -> PopupWindow_OnDismissListener
}

///|
pub impl IsPopupWindow_OnDismissListener for PopupWindow_OnDismissListener with fn as_popup_window_on_dismiss_listener(
  self,
) {
  self
}

///|
pub extend PopupWindow_OnDismissListener with IsPopupWindow_OnDismissListener::{
  as_popup_window_on_dismiss_listener,
}

///|
pub impl @JavaLang.IsObject for PopupWindow_OnDismissListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PopupWindow_OnDismissListener with @JavaLang.IsObject::{as_object}

///|
let m_popup_window_on_dismiss_listener__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow$OnDismissListener", b"onDismiss", b"()V", false,
)

///|
/// Called when this popup window is dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow.OnDismissListener#onDismiss()>
pub fn PopupWindow_OnDismissListener::on_dismiss(
  self : PopupWindow_OnDismissListener,
) -> Unit {
  m_popup_window_on_dismiss_listener__on_dismiss.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] PopupWindow_OnDismissListener::cast(
  obj : T,
) -> PopupWindow_OnDismissListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.PopupWindow$OnDismissListener.onDismiss`.
pub fn PopupWindow_OnDismissListener::implement(
  on_dismiss : () -> Unit raise?,
) -> PopupWindow_OnDismissListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/PopupWindow$OnDismissListener"],
    (__sig, _args) => {
      if __sig == "onDismiss()V" {
        on_dismiss()
        None
      } else {
        None
      }
    },
  )
  PopupWindow_OnDismissListener::from_jobject(__proxy)
}
