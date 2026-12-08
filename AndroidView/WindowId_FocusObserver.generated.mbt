///|
/// Subclass for observing changes to the focus state of an `WindowId`.
/// Docs: <https://developer.android.com/reference/android/view/WindowId.FocusObserver>
/// java: android.view.WindowId$FocusObserver
pub struct WindowId_FocusObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowId_FocusObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowId_FocusObserver with fn from_jobject(
  obj,
) {
  WindowId_FocusObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowId_FocusObserver with fn static_class_name() {
  Some(b"android/view/WindowId$FocusObserver")
}

///|
pub impl Eq for WindowId_FocusObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowId_FocusObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowId_FocusObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowId_FocusObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowId_FocusObserver with Eq::{equal, not_equal}

///|
pub extend WindowId_FocusObserver with Hash::{hash_combine, hash}

///|
pub extend WindowId_FocusObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowId_FocusObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowId_FocusObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowId_FocusObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowId_FocusObserver {
  fn as_window_id_focus_observer(Self) -> WindowId_FocusObserver
}

///|
pub impl IsWindowId_FocusObserver for WindowId_FocusObserver with fn as_window_id_focus_observer(
  self,
) {
  self
}

///|
pub extend WindowId_FocusObserver with IsWindowId_FocusObserver::{
  as_window_id_focus_observer,
}

///|
pub impl @JavaLang.IsObject for WindowId_FocusObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowId_FocusObserver with @JavaLang.IsObject::{as_object}

///|
let m_window_id_focus_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId$FocusObserver", b"<init>", b"()V", false,
)

///|
/// Construct a new observer.
/// Docs: <https://developer.android.com/reference/android/view/WindowId.FocusObserver#FocusObserver()>
pub fn WindowId_FocusObserver::new() -> WindowId_FocusObserver {
  let made = m_window_id_focus_observer__new.invoke_new_0()
  match made {
    Some(obj) => WindowId_FocusObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowId_FocusObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_id_focus_observer__on_focus_gained : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId$FocusObserver", b"onFocusGained", b"(Landroid/view/WindowId;)V",
  false,
)

///|
/// Called when one of the monitored windows gains input focus.
/// Docs: <https://developer.android.com/reference/android/view/WindowId.FocusObserver#onFocusGained(android.view.WindowId)>
pub fn[T : IsWindowId] WindowId_FocusObserver::on_focus_gained(
  self : WindowId_FocusObserver,
  token : T,
) -> Unit {
  m_window_id_focus_observer__on_focus_gained.invoke_void_obj(
    self.0,
    token.as_window_id().as_jobject(),
  )
}

///|
let m_window_id_focus_observer__on_focus_lost : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId$FocusObserver", b"onFocusLost", b"(Landroid/view/WindowId;)V",
  false,
)

///|
/// Called when one of the monitored windows loses input focus.
/// Docs: <https://developer.android.com/reference/android/view/WindowId.FocusObserver#onFocusLost(android.view.WindowId)>
pub fn[T : IsWindowId] WindowId_FocusObserver::on_focus_lost(
  self : WindowId_FocusObserver,
  token : T,
) -> Unit {
  m_window_id_focus_observer__on_focus_lost.invoke_void_obj(
    self.0,
    token.as_window_id().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowId_FocusObserver::cast(
  obj : T,
) -> WindowId_FocusObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
