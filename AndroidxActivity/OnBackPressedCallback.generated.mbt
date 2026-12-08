///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback>
/// java: androidx.activity.OnBackPressedCallback
pub struct OnBackPressedCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackPressedCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedCallback with fn from_jobject(
  obj,
) {
  OnBackPressedCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackPressedCallback with fn static_class_name() {
  Some(b"androidx/activity/OnBackPressedCallback")
}

///|
pub impl Eq for OnBackPressedCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackPressedCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackPressedCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackPressedCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackPressedCallback with Eq::{equal, not_equal}

///|
pub extend OnBackPressedCallback with Hash::{hash_combine, hash}

///|
pub extend OnBackPressedCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for OnBackPressedCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnBackPressedCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackPressedCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnBackPressedCallback {
  fn as_on_back_pressed_callback(Self) -> OnBackPressedCallback
}

///|
pub impl IsOnBackPressedCallback for OnBackPressedCallback with fn as_on_back_pressed_callback(
  self,
) {
  self
}

///|
pub extend OnBackPressedCallback with IsOnBackPressedCallback::{
  as_on_back_pressed_callback,
}

///|
pub impl @JavaLang.IsObject for OnBackPressedCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackPressedCallback with @JavaLang.IsObject::{as_object}

///|
let m_on_back_pressed_callback__handle_on_back_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"handleOnBackCancelled", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#handleOnBackCancelled()>
pub fn OnBackPressedCallback::handle_on_back_cancelled(
  self : OnBackPressedCallback,
) -> Unit {
  m_on_back_pressed_callback__handle_on_back_cancelled.invoke_void_0(self.0)
}

///|
let m_on_back_pressed_callback__handle_on_back_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"handleOnBackPressed", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#handleOnBackPressed()>
pub fn OnBackPressedCallback::handle_on_back_pressed(
  self : OnBackPressedCallback,
) -> Unit {
  m_on_back_pressed_callback__handle_on_back_pressed.invoke_void_0(self.0)
}

///|
let m_on_back_pressed_callback__handle_on_back_progressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"handleOnBackProgressed", b"(Landroidx/activity/BackEventCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#handleOnBackProgressed(androidx.activity.BackEventCompat)>
pub fn[T : IsBackEventCompat] OnBackPressedCallback::handle_on_back_progressed(
  self : OnBackPressedCallback,
  back_event : T,
) -> Unit {
  m_on_back_pressed_callback__handle_on_back_progressed.invoke_void_obj(
    self.0,
    back_event.as_back_event_compat().as_jobject(),
  )
}

///|
let m_on_back_pressed_callback__handle_on_back_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"handleOnBackStarted", b"(Landroidx/activity/BackEventCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#handleOnBackStarted(androidx.activity.BackEventCompat)>
pub fn[T : IsBackEventCompat] OnBackPressedCallback::handle_on_back_started(
  self : OnBackPressedCallback,
  back_event : T,
) -> Unit {
  m_on_back_pressed_callback__handle_on_back_started.invoke_void_obj(
    self.0,
    back_event.as_back_event_compat().as_jobject(),
  )
}

///|
let m_on_back_pressed_callback__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#isEnabled()>
pub fn OnBackPressedCallback::is_enabled(self : OnBackPressedCallback) -> Bool {
  let value = m_on_back_pressed_callback__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_on_back_pressed_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#OnBackPressedCallback(boolean)>
pub fn OnBackPressedCallback::new(enabled : Bool) -> OnBackPressedCallback {
  let args = m_on_back_pressed_callback__new.borrow_args(1)
  args.set_bool(0, enabled)
  let made = m_on_back_pressed_callback__new.invoke_new(args)
  m_on_back_pressed_callback__new.release_args()
  match made {
    Some(obj) => OnBackPressedCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OnBackPressedCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_on_back_pressed_callback__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"remove", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#remove()>
pub fn OnBackPressedCallback::remove(self : OnBackPressedCallback) -> Unit {
  m_on_back_pressed_callback__remove.invoke_void_0(self.0)
}

///|
let m_on_back_pressed_callback__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/OnBackPressedCallback", b"setEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/OnBackPressedCallback#setEnabled(boolean)>
pub fn OnBackPressedCallback::set_enabled(
  self : OnBackPressedCallback,
  value : Bool,
) -> Unit {
  m_on_back_pressed_callback__set_enabled.invoke_void_bool(self.0, value)
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackPressedCallback::cast(
  obj : T,
) -> OnBackPressedCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
