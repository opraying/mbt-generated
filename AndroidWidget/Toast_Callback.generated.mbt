///|
/// Callback object to be called when the toast is shown or hidden.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Toast.Callback>
/// java: android.widget.Toast$Callback
pub struct Toast_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Toast_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Toast_Callback with fn from_jobject(obj) {
  Toast_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Toast_Callback with fn static_class_name() {
  Some(b"android/widget/Toast$Callback")
}

///|
pub impl Eq for Toast_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Toast_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Toast_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Toast_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Toast_Callback with Eq::{equal, not_equal}

///|
pub extend Toast_Callback with Hash::{hash_combine, hash}

///|
pub extend Toast_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for Toast_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Toast_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Toast_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsToast_Callback {
  fn as_toast_callback(Self) -> Toast_Callback
}

///|
pub impl IsToast_Callback for Toast_Callback with fn as_toast_callback(self) {
  self
}

///|
pub extend Toast_Callback with IsToast_Callback::{as_toast_callback}

///|
pub impl @JavaLang.IsObject for Toast_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Toast_Callback with @JavaLang.IsObject::{as_object}

///|
let m_toast_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast$Callback", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Toast.Callback#Callback()>
pub fn Toast_Callback::new() -> Toast_Callback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_toast_callback__new.invoke_new_0()
  match made {
    Some(obj) => Toast_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toast_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Toast_Callback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_toast_callback__on_toast_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast$Callback", b"onToastHidden", b"()V", false,
)

///|
/// Called when the toast is hidden.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Toast.Callback#onToastHidden()>
pub fn Toast_Callback::on_toast_hidden(
  self : Toast_Callback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_toast_callback__on_toast_hidden.invoke_void_0(self.0)
}

///|
pub fn Toast_Callback::on_toast_hidden_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_toast_callback__on_toast_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast$Callback", b"onToastShown", b"()V", false,
)

///|
/// Called when the toast is displayed on the screen.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Toast.Callback#onToastShown()>
pub fn Toast_Callback::on_toast_shown(
  self : Toast_Callback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_toast_callback__on_toast_shown.invoke_void_0(self.0)
}

///|
pub fn Toast_Callback::on_toast_shown_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Toast_Callback::cast(
  obj : T,
) -> Toast_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
