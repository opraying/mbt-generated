///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcEvent>
/// java: android.nfc.NfcEvent
pub struct NfcEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcEvent with fn from_jobject(obj) {
  NfcEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcEvent with fn static_class_name() {
  Some(b"android/nfc/NfcEvent")
}

///|
pub impl Eq for NfcEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcEvent with Eq::{equal, not_equal}

///|
pub extend NfcEvent with Hash::{hash_combine, hash}

///|
pub extend NfcEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcEvent with fn to_repr(self) {
  @debug.Repr::opaque_("NfcEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcEvent {
  fn as_nfc_event(Self) -> NfcEvent
}

///|
pub impl IsNfcEvent for NfcEvent with fn as_nfc_event(self) {
  self
}

///|
pub extend NfcEvent with IsNfcEvent::{as_nfc_event}

///|
pub impl @JavaLang.IsObject for NfcEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcEvent with @JavaLang.IsObject::{as_object}

///|
let f_nfc_event__nfc_adapter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NfcEvent", b"nfcAdapter", b"Landroid/nfc/NfcAdapter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcEvent#nfcAdapter>
pub fn NfcEvent::get_nfc_adapter(self : NfcEvent) -> NfcAdapter? {
  match f_nfc_event__nfc_adapter.get_obj(self.0) {
    None => None
    Some(obj) => Some(NfcAdapter::from_jobject(obj))
  }
}

///|
let f_nfc_event__peer_llcp_major_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NfcEvent", b"peerLlcpMajorVersion", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcEvent#peerLlcpMajorVersion>
pub fn NfcEvent::get_peer_llcp_major_version(self : NfcEvent) -> Int32 {
  f_nfc_event__peer_llcp_major_version.get_i32(self.0)
}

///|
let f_nfc_event__peer_llcp_minor_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NfcEvent", b"peerLlcpMinorVersion", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcEvent#peerLlcpMinorVersion>
pub fn NfcEvent::get_peer_llcp_minor_version(self : NfcEvent) -> Int32 {
  f_nfc_event__peer_llcp_minor_version.get_i32(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcEvent::cast(obj : T) -> NfcEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
