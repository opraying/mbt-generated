///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback>
/// java: android.bluetooth.le.AdvertiseCallback
pub struct AdvertiseCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertiseCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseCallback with fn from_jobject(obj) {
  AdvertiseCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseCallback with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertiseCallback")
}

///|
pub impl Eq for AdvertiseCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertiseCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertiseCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertiseCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertiseCallback with Eq::{equal, not_equal}

///|
pub extend AdvertiseCallback with Hash::{hash_combine, hash}

///|
pub extend AdvertiseCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertiseCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertiseCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertiseCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertiseCallback {
  fn as_advertise_callback(Self) -> AdvertiseCallback
}

///|
pub impl IsAdvertiseCallback for AdvertiseCallback with fn as_advertise_callback(
  self,
) {
  self
}

///|
pub extend AdvertiseCallback with IsAdvertiseCallback::{as_advertise_callback}

///|
pub impl @JavaLang.IsObject for AdvertiseCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertiseCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#ADVERTISE_FAILED_ALREADY_STARTED>
pub const AdvertiseCallback_ADVERTISE_FAILED_ALREADY_STARTED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#ADVERTISE_FAILED_DATA_TOO_LARGE>
pub const AdvertiseCallback_ADVERTISE_FAILED_DATA_TOO_LARGE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#ADVERTISE_FAILED_FEATURE_UNSUPPORTED>
pub const AdvertiseCallback_ADVERTISE_FAILED_FEATURE_UNSUPPORTED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#ADVERTISE_FAILED_INTERNAL_ERROR>
pub const AdvertiseCallback_ADVERTISE_FAILED_INTERNAL_ERROR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#ADVERTISE_FAILED_TOO_MANY_ADVERTISERS>
pub const AdvertiseCallback_ADVERTISE_FAILED_TOO_MANY_ADVERTISERS : Int32 = 2

///|
let m_advertise_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#AdvertiseCallback()>
pub fn AdvertiseCallback::new() -> AdvertiseCallback {
  let made = m_advertise_callback__new.invoke_new_0()
  match made {
    Some(obj) => AdvertiseCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdvertiseCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_advertise_callback__on_start_failure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseCallback", b"onStartFailure", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#onStartFailure(int)>
pub fn AdvertiseCallback::on_start_failure(
  self : AdvertiseCallback,
  error_code : Int32,
) -> Unit {
  m_advertise_callback__on_start_failure.invoke_void_i32(self.0, error_code)
}

///|
let m_advertise_callback__on_start_success : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseCallback", b"onStartSuccess", b"(Landroid/bluetooth/le/AdvertiseSettings;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseCallback#onStartSuccess(android.bluetooth.le.AdvertiseSettings)>
pub fn[T : IsAdvertiseSettings] AdvertiseCallback::on_start_success(
  self : AdvertiseCallback,
  settings_in_effect : T,
) -> Unit {
  m_advertise_callback__on_start_success.invoke_void_obj(
    self.0,
    settings_in_effect.as_advertise_settings().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertiseCallback::cast(
  obj : T,
) -> AdvertiseCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
