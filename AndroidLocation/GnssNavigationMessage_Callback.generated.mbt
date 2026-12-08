///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage.Callback>
/// java: android.location.GnssNavigationMessage$Callback
pub struct GnssNavigationMessage_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssNavigationMessage_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssNavigationMessage_Callback with fn from_jobject(
  obj,
) {
  GnssNavigationMessage_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssNavigationMessage_Callback with fn static_class_name() {
  Some(b"android/location/GnssNavigationMessage$Callback")
}

///|
pub impl Eq for GnssNavigationMessage_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssNavigationMessage_Callback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssNavigationMessage_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssNavigationMessage_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssNavigationMessage_Callback with Eq::{equal, not_equal}

///|
pub extend GnssNavigationMessage_Callback with Hash::{hash_combine, hash}

///|
pub extend GnssNavigationMessage_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssNavigationMessage_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssNavigationMessage_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssNavigationMessage_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssNavigationMessage_Callback {
  fn as_gnss_navigation_message_callback(Self) -> GnssNavigationMessage_Callback
}

///|
pub impl IsGnssNavigationMessage_Callback for GnssNavigationMessage_Callback with fn as_gnss_navigation_message_callback(
  self,
) {
  self
}

///|
pub extend GnssNavigationMessage_Callback with IsGnssNavigationMessage_Callback::{
  as_gnss_navigation_message_callback,
}

///|
pub impl @JavaLang.IsObject for GnssNavigationMessage_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssNavigationMessage_Callback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage.Callback#STATUS_LOCATION_DISABLED>
pub const GnssNavigationMessage_Callback_STATUS_LOCATION_DISABLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage.Callback#STATUS_NOT_SUPPORTED>
pub const GnssNavigationMessage_Callback_STATUS_NOT_SUPPORTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage.Callback#STATUS_READY>
pub const GnssNavigationMessage_Callback_STATUS_READY : Int32 = 1

///|
let m_gnss_navigation_message_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage.Callback#Callback()>
pub fn GnssNavigationMessage_Callback::new() -> GnssNavigationMessage_Callback {
  let made = m_gnss_navigation_message_callback__new.invoke_new_0()
  match made {
    Some(obj) => GnssNavigationMessage_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssNavigationMessage_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gnss_navigation_message_callback__on_gnss_navigation_message_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage$Callback", b"onGnssNavigationMessageReceived",
  b"(Landroid/location/GnssNavigationMessage;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage.Callback#onGnssNavigationMessageReceived(android.location.GnssNavigationMessage)>
pub fn[T : IsGnssNavigationMessage] GnssNavigationMessage_Callback::on_gnss_navigation_message_received(
  self : GnssNavigationMessage_Callback,
  event : T,
) -> Unit {
  m_gnss_navigation_message_callback__on_gnss_navigation_message_received.invoke_void_obj(
    self.0,
    event.as_gnss_navigation_message().as_jobject(),
  )
}

///|
let m_gnss_navigation_message_callback__on_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage$Callback", b"onStatusChanged", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage.Callback#onStatusChanged(int)>
pub fn GnssNavigationMessage_Callback::on_status_changed(
  self : GnssNavigationMessage_Callback,
  status : Int32,
) -> Unit {
  m_gnss_navigation_message_callback__on_status_changed.invoke_void_i32(
    self.0,
    status,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssNavigationMessage_Callback::cast(
  obj : T,
) -> GnssNavigationMessage_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
