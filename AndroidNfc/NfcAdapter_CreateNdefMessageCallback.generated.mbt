///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.CreateNdefMessageCallback>
/// java: android.nfc.NfcAdapter$CreateNdefMessageCallback
pub struct NfcAdapter_CreateNdefMessageCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_CreateNdefMessageCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_CreateNdefMessageCallback with fn from_jobject(
  obj,
) {
  NfcAdapter_CreateNdefMessageCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_CreateNdefMessageCallback with fn static_class_name() {
  Some(b"android/nfc/NfcAdapter$CreateNdefMessageCallback")
}

///|
pub impl Eq for NfcAdapter_CreateNdefMessageCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcAdapter_CreateNdefMessageCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcAdapter_CreateNdefMessageCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcAdapter_CreateNdefMessageCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcAdapter_CreateNdefMessageCallback with Eq::{equal, not_equal}

///|
pub extend NfcAdapter_CreateNdefMessageCallback with Hash::{hash_combine, hash}

///|
pub extend NfcAdapter_CreateNdefMessageCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcAdapter_CreateNdefMessageCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NfcAdapter_CreateNdefMessageCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NfcAdapter_CreateNdefMessageCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcAdapter_CreateNdefMessageCallback {
  fn as_nfc_adapter_create_ndef_message_callback(Self) -> NfcAdapter_CreateNdefMessageCallback
}

///|
pub impl IsNfcAdapter_CreateNdefMessageCallback for NfcAdapter_CreateNdefMessageCallback with fn as_nfc_adapter_create_ndef_message_callback(
  self,
) {
  self
}

///|
pub extend NfcAdapter_CreateNdefMessageCallback with IsNfcAdapter_CreateNdefMessageCallback::{
  as_nfc_adapter_create_ndef_message_callback,
}

///|
pub impl @JavaLang.IsObject for NfcAdapter_CreateNdefMessageCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcAdapter_CreateNdefMessageCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_nfc_adapter_create_ndef_message_callback__create_ndef_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter$CreateNdefMessageCallback", b"createNdefMessage", b"(Landroid/nfc/NfcEvent;)Landroid/nfc/NdefMessage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.CreateNdefMessageCallback#createNdefMessage(android.nfc.NfcEvent)>
pub fn[T : IsNfcEvent] NfcAdapter_CreateNdefMessageCallback::create_ndef_message(
  self : NfcAdapter_CreateNdefMessageCallback,
  arg0 : T,
) -> NdefMessage? {
  let value = m_nfc_adapter_create_ndef_message_callback__create_ndef_message.invoke_obj_obj(
    self.0,
    arg0.as_nfc_event().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NdefMessage::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcAdapter_CreateNdefMessageCallback::cast(
  obj : T,
) -> NfcAdapter_CreateNdefMessageCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.nfc.NfcAdapter$CreateNdefMessageCallback.createNdefMessage`.
pub fn NfcAdapter_CreateNdefMessageCallback::implement(
  create_ndef_message : (NfcEvent?) -> NdefMessage? raise?,
) -> NfcAdapter_CreateNdefMessageCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/nfc/NfcAdapter$CreateNdefMessageCallback"],
    (__sig, __args) => {
      if __sig ==
        "createNdefMessage(Landroid/nfc/NfcEvent;)Landroid/nfc/NdefMessage;" &&
        __args.length() >= 1 {
        let __a0 : NfcEvent? = match __args[0] {
          None => None
          Some(obj) => Some(NfcEvent::from_jobject(obj))
        }
        match create_ndef_message(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  NfcAdapter_CreateNdefMessageCallback::from_jobject(__proxy)
}
