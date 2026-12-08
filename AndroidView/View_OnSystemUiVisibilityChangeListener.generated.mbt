///|
/// Interface definition for a callback to be invoked when the status bar changes visibility.
/// Docs: <https://developer.android.com/reference/android/view/View.OnSystemUiVisibilityChangeListener>
/// java: android.view.View$OnSystemUiVisibilityChangeListener
pub struct View_OnSystemUiVisibilityChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnSystemUiVisibilityChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnSystemUiVisibilityChangeListener with fn from_jobject(
  obj,
) {
  View_OnSystemUiVisibilityChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnSystemUiVisibilityChangeListener with fn static_class_name() {
  Some(b"android/view/View$OnSystemUiVisibilityChangeListener")
}

///|
pub impl Eq for View_OnSystemUiVisibilityChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnSystemUiVisibilityChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnSystemUiVisibilityChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnSystemUiVisibilityChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnSystemUiVisibilityChangeListener with Eq::{equal, not_equal}

///|
pub extend View_OnSystemUiVisibilityChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend View_OnSystemUiVisibilityChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for View_OnSystemUiVisibilityChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "View_OnSystemUiVisibilityChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnSystemUiVisibilityChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnSystemUiVisibilityChangeListener {
  fn as_view_on_system_ui_visibility_change_listener(Self) -> View_OnSystemUiVisibilityChangeListener
}

///|
pub impl IsView_OnSystemUiVisibilityChangeListener for View_OnSystemUiVisibilityChangeListener with fn as_view_on_system_ui_visibility_change_listener(
  self,
) {
  self
}

///|
pub extend View_OnSystemUiVisibilityChangeListener with IsView_OnSystemUiVisibilityChangeListener::{
  as_view_on_system_ui_visibility_change_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnSystemUiVisibilityChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnSystemUiVisibilityChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_on_system_ui_visibility_change_listener__on_system_ui_visibility_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnSystemUiVisibilityChangeListener", b"onSystemUiVisibilityChange",
  b"(I)V", false,
)

///|
/// Called when the status bar changes visibility because of a call to `View#setSystemUiVisibility(int)`.
/// Docs: <https://developer.android.com/reference/android/view/View.OnSystemUiVisibilityChangeListener#onSystemUiVisibilityChange(int)>
pub fn View_OnSystemUiVisibilityChangeListener::on_system_ui_visibility_change(
  self : View_OnSystemUiVisibilityChangeListener,
  visibility : Int32,
) -> Unit {
  m_view_on_system_ui_visibility_change_listener__on_system_ui_visibility_change.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnSystemUiVisibilityChangeListener::cast(
  obj : T,
) -> View_OnSystemUiVisibilityChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnSystemUiVisibilityChangeListener.onSystemUiVisibilityChange`.
pub fn View_OnSystemUiVisibilityChangeListener::implement(
  on_system_ui_visibility_change : (Int32) -> Unit raise?,
) -> View_OnSystemUiVisibilityChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnSystemUiVisibilityChangeListener"],
    (__sig, __args) => {
      if __sig == "onSystemUiVisibilityChange(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_system_ui_visibility_change(__a0)
        None
      } else {
        None
      }
    },
  )
  View_OnSystemUiVisibilityChangeListener::from_jobject(__proxy)
}
