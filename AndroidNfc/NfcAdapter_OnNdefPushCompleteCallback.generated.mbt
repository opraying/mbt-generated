///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.OnNdefPushCompleteCallback>
/// java: android.nfc.NfcAdapter$OnNdefPushCompleteCallback
pub struct NfcAdapter_OnNdefPushCompleteCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_OnNdefPushCompleteCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_OnNdefPushCompleteCallback with fn from_jobject(
  obj,
) {
  NfcAdapter_OnNdefPushCompleteCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_OnNdefPushCompleteCallback with fn static_class_name() {
  Some(b"android/nfc/NfcAdapter$OnNdefPushCompleteCallback")
}

///|
pub impl Eq for NfcAdapter_OnNdefPushCompleteCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcAdapter_OnNdefPushCompleteCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcAdapter_OnNdefPushCompleteCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcAdapter_OnNdefPushCompleteCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcAdapter_OnNdefPushCompleteCallback with Eq::{equal, not_equal}

///|
pub extend NfcAdapter_OnNdefPushCompleteCallback with Hash::{hash_combine, hash}

///|
pub extend NfcAdapter_OnNdefPushCompleteCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcAdapter_OnNdefPushCompleteCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NfcAdapter_OnNdefPushCompleteCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NfcAdapter_OnNdefPushCompleteCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcAdapter_OnNdefPushCompleteCallback {
  fn as_nfc_adapter_on_ndef_push_complete_callback(Self) -> NfcAdapter_OnNdefPushCompleteCallback
}

///|
pub impl IsNfcAdapter_OnNdefPushCompleteCallback for NfcAdapter_OnNdefPushCompleteCallback with fn as_nfc_adapter_on_ndef_push_complete_callback(
  self,
) {
  self
}

///|
pub extend NfcAdapter_OnNdefPushCompleteCallback with IsNfcAdapter_OnNdefPushCompleteCallback::{
  as_nfc_adapter_on_ndef_push_complete_callback,
}

///|
pub impl @JavaLang.IsObject for NfcAdapter_OnNdefPushCompleteCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcAdapter_OnNdefPushCompleteCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_nfc_adapter_on_ndef_push_complete_callback__on_ndef_push_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter$OnNdefPushCompleteCallback", b"onNdefPushComplete", b"(Landroid/nfc/NfcEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.OnNdefPushCompleteCallback#onNdefPushComplete(android.nfc.NfcEvent)>
pub fn[T : IsNfcEvent] NfcAdapter_OnNdefPushCompleteCallback::on_ndef_push_complete(
  self : NfcAdapter_OnNdefPushCompleteCallback,
  arg0 : T,
) -> Unit {
  m_nfc_adapter_on_ndef_push_complete_callback__on_ndef_push_complete.invoke_void_obj(
    self.0,
    arg0.as_nfc_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcAdapter_OnNdefPushCompleteCallback::cast(
  obj : T,
) -> NfcAdapter_OnNdefPushCompleteCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.nfc.NfcAdapter$OnNdefPushCompleteCallback.onNdefPushComplete`.
pub fn NfcAdapter_OnNdefPushCompleteCallback::implement(
  on_ndef_push_complete : (NfcEvent?) -> Unit raise?,
) -> NfcAdapter_OnNdefPushCompleteCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/nfc/NfcAdapter$OnNdefPushCompleteCallback"],
    (__sig, __args) => {
      if __sig == "onNdefPushComplete(Landroid/nfc/NfcEvent;)V" &&
        __args.length() >= 1 {
        let __a0 : NfcEvent? = match __args[0] {
          None => None
          Some(obj) => Some(NfcEvent::from_jobject(obj))
        }
        on_ndef_push_complete(__a0)
        None
      } else {
        None
      }
    },
  )
  NfcAdapter_OnNdefPushCompleteCallback::from_jobject(__proxy)
}
