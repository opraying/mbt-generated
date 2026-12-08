///|
/// Callback to be invoked when the visibility or the state of an ExtendedFloatingActionButton changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.OnChangedCallback>
/// java: com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton$OnChangedCallback
pub struct ExtendedFloatingActionButton_OnChangedCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExtendedFloatingActionButton_OnChangedCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExtendedFloatingActionButton_OnChangedCallback with fn from_jobject(
  obj,
) {
  ExtendedFloatingActionButton_OnChangedCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExtendedFloatingActionButton_OnChangedCallback with fn static_class_name() {
  Some(
    b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback",
  )
}

///|
pub impl Eq for ExtendedFloatingActionButton_OnChangedCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ExtendedFloatingActionButton_OnChangedCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExtendedFloatingActionButton_OnChangedCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExtendedFloatingActionButton_OnChangedCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExtendedFloatingActionButton_OnChangedCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend ExtendedFloatingActionButton_OnChangedCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExtendedFloatingActionButton_OnChangedCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ExtendedFloatingActionButton_OnChangedCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExtendedFloatingActionButton_OnChangedCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExtendedFloatingActionButton_OnChangedCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsExtendedFloatingActionButton_OnChangedCallback {
  fn as_extended_floating_action_button_on_changed_callback(Self) -> ExtendedFloatingActionButton_OnChangedCallback
}

///|
pub impl IsExtendedFloatingActionButton_OnChangedCallback for ExtendedFloatingActionButton_OnChangedCallback with fn as_extended_floating_action_button_on_changed_callback(
  self,
) {
  self
}

///|
pub extend ExtendedFloatingActionButton_OnChangedCallback with IsExtendedFloatingActionButton_OnChangedCallback::{
  as_extended_floating_action_button_on_changed_callback,
}

///|
pub impl @JavaLang.IsObject for ExtendedFloatingActionButton_OnChangedCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExtendedFloatingActionButton_OnChangedCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_extended_floating_action_button_on_changed_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.OnChangedCallback#OnChangedCallback()>
pub fn ExtendedFloatingActionButton_OnChangedCallback::new() -> ExtendedFloatingActionButton_OnChangedCallback {
  let made = m_extended_floating_action_button_on_changed_callback__new.invoke_new_0()
  match made {
    Some(obj) =>
      ExtendedFloatingActionButton_OnChangedCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExtendedFloatingActionButton_OnChangedCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_extended_floating_action_button_on_changed_callback__on_extended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback",
  b"onExtended", b"(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V",
  false,
)

///|
/// Called when a ExtendedFloatingActionButton has been #extend(OnChangedCallback) extended} to show the icon and the text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.OnChangedCallback#onExtended(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)>
pub fn[T : IsExtendedFloatingActionButton] ExtendedFloatingActionButton_OnChangedCallback::on_extended(
  self : ExtendedFloatingActionButton_OnChangedCallback,
  extended_fab : T,
) -> Unit {
  m_extended_floating_action_button_on_changed_callback__on_extended.invoke_void_obj(
    self.0,
    extended_fab.as_extended_floating_action_button().as_jobject(),
  )
}

///|
let m_extended_floating_action_button_on_changed_callback__on_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback",
  b"onHidden", b"(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V",
  false,
)

///|
/// Called when a ExtendedFloatingActionButton has been #hide(OnChangedCallback) hidden}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.OnChangedCallback#onHidden(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)>
pub fn[T : IsExtendedFloatingActionButton] ExtendedFloatingActionButton_OnChangedCallback::on_hidden(
  self : ExtendedFloatingActionButton_OnChangedCallback,
  extended_fab : T,
) -> Unit {
  m_extended_floating_action_button_on_changed_callback__on_hidden.invoke_void_obj(
    self.0,
    extended_fab.as_extended_floating_action_button().as_jobject(),
  )
}

///|
let m_extended_floating_action_button_on_changed_callback__on_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback",
  b"onShown", b"(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V",
  false,
)

///|
/// Called when a ExtendedFloatingActionButton has been #show(OnChangedCallback) shown}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.OnChangedCallback#onShown(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)>
pub fn[T : IsExtendedFloatingActionButton] ExtendedFloatingActionButton_OnChangedCallback::on_shown(
  self : ExtendedFloatingActionButton_OnChangedCallback,
  extended_fab : T,
) -> Unit {
  m_extended_floating_action_button_on_changed_callback__on_shown.invoke_void_obj(
    self.0,
    extended_fab.as_extended_floating_action_button().as_jobject(),
  )
}

///|
let m_extended_floating_action_button_on_changed_callback__on_shrunken : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback",
  b"onShrunken", b"(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V",
  false,
)

///|
/// Called when a ExtendedFloatingActionButton has been #shrink(OnChangedCallback) shrunken} to show just the icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.OnChangedCallback#onShrunken(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)>
pub fn[T : IsExtendedFloatingActionButton] ExtendedFloatingActionButton_OnChangedCallback::on_shrunken(
  self : ExtendedFloatingActionButton_OnChangedCallback,
  extended_fab : T,
) -> Unit {
  m_extended_floating_action_button_on_changed_callback__on_shrunken.invoke_void_obj(
    self.0,
    extended_fab.as_extended_floating_action_button().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ExtendedFloatingActionButton_OnChangedCallback::cast(
  obj : T,
) -> ExtendedFloatingActionButton_OnChangedCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
