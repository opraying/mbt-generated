///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcManager>
/// java: android.nfc.NfcManager
pub struct NfcManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcManager with fn from_jobject(obj) {
  NfcManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcManager with fn static_class_name() {
  Some(b"android/nfc/NfcManager")
}

///|
pub impl Eq for NfcManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcManager with Eq::{equal, not_equal}

///|
pub extend NfcManager with Hash::{hash_combine, hash}

///|
pub extend NfcManager with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcManager with fn to_repr(self) {
  @debug.Repr::opaque_("NfcManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcManager {
  fn as_nfc_manager(Self) -> NfcManager
}

///|
pub impl IsNfcManager for NfcManager with fn as_nfc_manager(self) {
  self
}

///|
pub extend NfcManager with IsNfcManager::{as_nfc_manager}

///|
pub impl @JavaLang.IsObject for NfcManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcManager with @JavaLang.IsObject::{as_object}

///|
let m_nfc_manager__default_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcManager", b"getDefaultAdapter", b"()Landroid/nfc/NfcAdapter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcManager#getDefaultAdapter()>
pub fn NfcManager::default_adapter(self : NfcManager) -> NfcAdapter? {
  let value = m_nfc_manager__default_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NfcAdapter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcManager::cast(obj : T) -> NfcManager? {
  @JniRuntime.cast(obj.as_jobject())
}
