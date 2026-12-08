///|
/// Callback to be invoked when the visibility of a FloatingActionButton changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.OnVisibilityChangedListener>
/// java: com.google.android.material.floatingactionbutton.FloatingActionButton$OnVisibilityChangedListener
pub struct FloatingActionButton_OnVisibilityChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_OnVisibilityChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_OnVisibilityChangedListener with fn from_jobject(
  obj,
) {
  FloatingActionButton_OnVisibilityChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_OnVisibilityChangedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/floatingactionbutton/FloatingActionButton$OnVisibilityChangedListener",
  )
}

///|
pub impl Eq for FloatingActionButton_OnVisibilityChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FloatingActionButton_OnVisibilityChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatingActionButton_OnVisibilityChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatingActionButton_OnVisibilityChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatingActionButton_OnVisibilityChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend FloatingActionButton_OnVisibilityChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FloatingActionButton_OnVisibilityChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FloatingActionButton_OnVisibilityChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FloatingActionButton_OnVisibilityChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatingActionButton_OnVisibilityChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFloatingActionButton_OnVisibilityChangedListener {
  fn as_floating_action_button_on_visibility_changed_listener(Self) -> FloatingActionButton_OnVisibilityChangedListener
}

///|
pub impl IsFloatingActionButton_OnVisibilityChangedListener for FloatingActionButton_OnVisibilityChangedListener with fn as_floating_action_button_on_visibility_changed_listener(
  self,
) {
  self
}

///|
pub extend FloatingActionButton_OnVisibilityChangedListener with IsFloatingActionButton_OnVisibilityChangedListener::{
  as_floating_action_button_on_visibility_changed_listener,
}

///|
pub impl @JavaLang.IsObject for FloatingActionButton_OnVisibilityChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatingActionButton_OnVisibilityChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_floating_action_button_on_visibility_changed_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$OnVisibilityChangedListener",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.OnVisibilityChangedListener#OnVisibilityChangedListener()>
pub fn FloatingActionButton_OnVisibilityChangedListener::new() -> FloatingActionButton_OnVisibilityChangedListener {
  let made = m_floating_action_button_on_visibility_changed_listener__new.invoke_new_0()
  match made {
    Some(obj) =>
      FloatingActionButton_OnVisibilityChangedListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton_OnVisibilityChangedListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_floating_action_button_on_visibility_changed_listener__on_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$OnVisibilityChangedListener",
  b"onHidden", b"(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V",
  false,
)

///|
/// Called when a FloatingActionButton has been `#hide(OnVisibilityChangedListener)` hidden}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.OnVisibilityChangedListener#onHidden(com.google.android.material.floatingactionbutton.FloatingActionButton)>
pub fn[T : IsFloatingActionButton] FloatingActionButton_OnVisibilityChangedListener::on_hidden(
  self : FloatingActionButton_OnVisibilityChangedListener,
  fab : T,
) -> Unit {
  m_floating_action_button_on_visibility_changed_listener__on_hidden.invoke_void_obj(
    self.0,
    fab.as_floating_action_button().as_jobject(),
  )
}

///|
let m_floating_action_button_on_visibility_changed_listener__on_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$OnVisibilityChangedListener",
  b"onShown", b"(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V",
  false,
)

///|
/// Called when a FloatingActionButton has been `#show(OnVisibilityChangedListener) shown`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.OnVisibilityChangedListener#onShown(com.google.android.material.floatingactionbutton.FloatingActionButton)>
pub fn[T : IsFloatingActionButton] FloatingActionButton_OnVisibilityChangedListener::on_shown(
  self : FloatingActionButton_OnVisibilityChangedListener,
  fab : T,
) -> Unit {
  m_floating_action_button_on_visibility_changed_listener__on_shown.invoke_void_obj(
    self.0,
    fab.as_floating_action_button().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FloatingActionButton_OnVisibilityChangedListener::cast(
  obj : T,
) -> FloatingActionButton_OnVisibilityChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}
