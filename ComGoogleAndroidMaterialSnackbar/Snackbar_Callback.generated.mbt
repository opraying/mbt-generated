///|
/// Callback class for `Snackbar` instances.
/// signature: Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<Lcom/google/android/material/snackbar/Snackbar;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback>
/// java: com.google.android.material.snackbar.Snackbar$Callback
pub struct Snackbar_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Snackbar_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Snackbar_Callback with fn from_jobject(obj) {
  Snackbar_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Snackbar_Callback with fn static_class_name() {
  Some(b"com/google/android/material/snackbar/Snackbar$Callback")
}

///|
pub impl Eq for Snackbar_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Snackbar_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Snackbar_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Snackbar_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Snackbar_Callback with Eq::{equal, not_equal}

///|
pub extend Snackbar_Callback with Hash::{hash_combine, hash}

///|
pub extend Snackbar_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for Snackbar_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Snackbar_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Snackbar_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsSnackbar_Callback {
  fn as_snackbar_callback(Self) -> Snackbar_Callback
}

///|
pub impl IsSnackbar_Callback for Snackbar_Callback with fn as_snackbar_callback(
  self,
) {
  self
}

///|
pub extend Snackbar_Callback with IsSnackbar_Callback::{as_snackbar_callback}

///|
pub impl IsBaseTransientBottomBar_BaseCallback for Snackbar_Callback with fn as_base_transient_bottom_bar_base_callback(
  self,
) {
  BaseTransientBottomBar_BaseCallback::from_jobject(self.0)
}

///|
pub extend Snackbar_Callback with IsBaseTransientBottomBar_BaseCallback::{
  as_base_transient_bottom_bar_base_callback,
}

///|
pub impl @JavaLang.IsObject for Snackbar_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Snackbar_Callback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#DISMISS_EVENT_ACTION>
pub const Snackbar_Callback_DISMISS_EVENT_ACTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#DISMISS_EVENT_CONSECUTIVE>
pub const Snackbar_Callback_DISMISS_EVENT_CONSECUTIVE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#DISMISS_EVENT_MANUAL>
pub const Snackbar_Callback_DISMISS_EVENT_MANUAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#DISMISS_EVENT_SWIPE>
pub const Snackbar_Callback_DISMISS_EVENT_SWIPE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#DISMISS_EVENT_TIMEOUT>
pub const Snackbar_Callback_DISMISS_EVENT_TIMEOUT : Int32 = 2

///|
let m_snackbar_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#Callback()>
pub fn Snackbar_Callback::new() -> Snackbar_Callback {
  let made = m_snackbar_callback__new.invoke_new_0()
  match made {
    Some(obj) => Snackbar_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Snackbar_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_snackbar_callback__on_dismissed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar$Callback", b"onDismissed", b"(Lcom/google/android/material/snackbar/Snackbar;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#onDismissed(com.google.android.material.snackbar.Snackbar,%20int)>
pub fn[T : IsSnackbar] Snackbar_Callback::on_dismissed(
  self : Snackbar_Callback,
  transient_bottom_bar : T,
  event : Int32,
) -> Unit {
  m_snackbar_callback__on_dismissed.invoke_void_obj_i32(
    self.0,
    transient_bottom_bar.as_snackbar().as_jobject(),
    event,
  )
}

///|
let m_snackbar_callback__on_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar$Callback", b"onShown", b"(Lcom/google/android/material/snackbar/Snackbar;)V",
  false,
)

///|
/// Called when the given `Snackbar` is visible.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar.Callback#onShown(com.google.android.material.snackbar.Snackbar)>
pub fn[T : IsSnackbar] Snackbar_Callback::on_shown(
  self : Snackbar_Callback,
  sb : T,
) -> Unit {
  m_snackbar_callback__on_shown.invoke_void_obj(
    self.0,
    sb.as_snackbar().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Snackbar_Callback::cast(
  obj : T,
) -> Snackbar_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
