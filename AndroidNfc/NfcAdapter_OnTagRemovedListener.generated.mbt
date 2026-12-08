///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.OnTagRemovedListener>
/// java: android.nfc.NfcAdapter$OnTagRemovedListener
pub struct NfcAdapter_OnTagRemovedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_OnTagRemovedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_OnTagRemovedListener with fn from_jobject(
  obj,
) {
  NfcAdapter_OnTagRemovedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_OnTagRemovedListener with fn static_class_name() {
  Some(b"android/nfc/NfcAdapter$OnTagRemovedListener")
}

///|
pub impl Eq for NfcAdapter_OnTagRemovedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcAdapter_OnTagRemovedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcAdapter_OnTagRemovedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcAdapter_OnTagRemovedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcAdapter_OnTagRemovedListener with Eq::{equal, not_equal}

///|
pub extend NfcAdapter_OnTagRemovedListener with Hash::{hash_combine, hash}

///|
pub extend NfcAdapter_OnTagRemovedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcAdapter_OnTagRemovedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NfcAdapter_OnTagRemovedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NfcAdapter_OnTagRemovedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcAdapter_OnTagRemovedListener {
  fn as_nfc_adapter_on_tag_removed_listener(Self) -> NfcAdapter_OnTagRemovedListener
}

///|
pub impl IsNfcAdapter_OnTagRemovedListener for NfcAdapter_OnTagRemovedListener with fn as_nfc_adapter_on_tag_removed_listener(
  self,
) {
  self
}

///|
pub extend NfcAdapter_OnTagRemovedListener with IsNfcAdapter_OnTagRemovedListener::{
  as_nfc_adapter_on_tag_removed_listener,
}

///|
pub impl @JavaLang.IsObject for NfcAdapter_OnTagRemovedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcAdapter_OnTagRemovedListener with @JavaLang.IsObject::{as_object}

///|
let m_nfc_adapter_on_tag_removed_listener__on_tag_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter$OnTagRemovedListener", b"onTagRemoved", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.OnTagRemovedListener#onTagRemoved()>
pub fn NfcAdapter_OnTagRemovedListener::on_tag_removed(
  self : NfcAdapter_OnTagRemovedListener,
) -> Unit {
  m_nfc_adapter_on_tag_removed_listener__on_tag_removed.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcAdapter_OnTagRemovedListener::cast(
  obj : T,
) -> NfcAdapter_OnTagRemovedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.nfc.NfcAdapter$OnTagRemovedListener.onTagRemoved`.
pub fn NfcAdapter_OnTagRemovedListener::implement(
  on_tag_removed : () -> Unit raise?,
) -> NfcAdapter_OnTagRemovedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/nfc/NfcAdapter$OnTagRemovedListener"],
    (__sig, _args) => {
      if __sig == "onTagRemoved()V" {
        on_tag_removed()
        None
      } else {
        None
      }
    },
  )
  NfcAdapter_OnTagRemovedListener::from_jobject(__proxy)
}
