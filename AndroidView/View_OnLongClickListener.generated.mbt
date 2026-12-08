///|
/// Interface definition for a callback to be invoked when a view has been clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View.OnLongClickListener>
/// java: android.view.View$OnLongClickListener
pub struct View_OnLongClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnLongClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnLongClickListener with fn from_jobject(
  obj,
) {
  View_OnLongClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnLongClickListener with fn static_class_name() {
  Some(b"android/view/View$OnLongClickListener")
}

///|
pub impl Eq for View_OnLongClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnLongClickListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnLongClickListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnLongClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnLongClickListener with Eq::{equal, not_equal}

///|
pub extend View_OnLongClickListener with Hash::{hash_combine, hash}

///|
pub extend View_OnLongClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnLongClickListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnLongClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnLongClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnLongClickListener {
  fn as_view_on_long_click_listener(Self) -> View_OnLongClickListener
}

///|
pub impl IsView_OnLongClickListener for View_OnLongClickListener with fn as_view_on_long_click_listener(
  self,
) {
  self
}

///|
pub extend View_OnLongClickListener with IsView_OnLongClickListener::{
  as_view_on_long_click_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnLongClickListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnLongClickListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_long_click_listener__on_long_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnLongClickListener", b"onLongClick", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Called when a view has been clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View.OnLongClickListener#onLongClick(android.view.View)>
pub fn[T : IsView] View_OnLongClickListener::on_long_click(
  self : View_OnLongClickListener,
  v : T,
) -> Bool {
  let value = m_view_on_long_click_listener__on_long_click.invoke_bool_obj(
    self.0,
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_view_on_long_click_listener__on_long_click_use_default_haptic_feedback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnLongClickListener", b"onLongClickUseDefaultHapticFeedback",
  b"(Landroid/view/View;)Z", false,
)

///|
/// Returns whether the default `HapticFeedbackConstants#LONG_PRESS` haptic feedback is performed when this listener has consumed the long click.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View.OnLongClickListener#onLongClickUseDefaultHapticFeedback(android.view.View)>
pub fn[T : IsView] View_OnLongClickListener::on_long_click_use_default_haptic_feedback(
  self : View_OnLongClickListener,
  v : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view_on_long_click_listener__on_long_click_use_default_haptic_feedback.invoke_bool_obj(
    self.0,
    v.as_view().as_jobject(),
  )
  value
}

///|
pub fn View_OnLongClickListener::on_long_click_use_default_haptic_feedback_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnLongClickListener::cast(
  obj : T,
) -> View_OnLongClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnLongClickListener.onLongClick`.
pub fn View_OnLongClickListener::implement(
  on_long_click : (View?) -> Bool raise?,
) -> View_OnLongClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnLongClickListener"],
    (__sig, __args) => {
      if __sig == "onLongClick(Landroid/view/View;)Z" && __args.length() >= 1 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_long_click(__a0)))
      } else {
        None
      }
    },
  )
  View_OnLongClickListener::from_jobject(__proxy)
}
