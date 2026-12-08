///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.CreateBeamUrisCallback>
/// java: android.nfc.NfcAdapter$CreateBeamUrisCallback
pub struct NfcAdapter_CreateBeamUrisCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_CreateBeamUrisCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_CreateBeamUrisCallback with fn from_jobject(
  obj,
) {
  NfcAdapter_CreateBeamUrisCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_CreateBeamUrisCallback with fn static_class_name() {
  Some(b"android/nfc/NfcAdapter$CreateBeamUrisCallback")
}

///|
pub impl Eq for NfcAdapter_CreateBeamUrisCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcAdapter_CreateBeamUrisCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcAdapter_CreateBeamUrisCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcAdapter_CreateBeamUrisCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcAdapter_CreateBeamUrisCallback with Eq::{equal, not_equal}

///|
pub extend NfcAdapter_CreateBeamUrisCallback with Hash::{hash_combine, hash}

///|
pub extend NfcAdapter_CreateBeamUrisCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcAdapter_CreateBeamUrisCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NfcAdapter_CreateBeamUrisCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NfcAdapter_CreateBeamUrisCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcAdapter_CreateBeamUrisCallback {
  fn as_nfc_adapter_create_beam_uris_callback(Self) -> NfcAdapter_CreateBeamUrisCallback
}

///|
pub impl IsNfcAdapter_CreateBeamUrisCallback for NfcAdapter_CreateBeamUrisCallback with fn as_nfc_adapter_create_beam_uris_callback(
  self,
) {
  self
}

///|
pub extend NfcAdapter_CreateBeamUrisCallback with IsNfcAdapter_CreateBeamUrisCallback::{
  as_nfc_adapter_create_beam_uris_callback,
}

///|
pub impl @JavaLang.IsObject for NfcAdapter_CreateBeamUrisCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcAdapter_CreateBeamUrisCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_nfc_adapter_create_beam_uris_callback__create_beam_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter$CreateBeamUrisCallback", b"createBeamUris", b"(Landroid/nfc/NfcEvent;)[Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.CreateBeamUrisCallback#createBeamUris(android.nfc.NfcEvent)>
pub fn[T : IsNfcEvent] NfcAdapter_CreateBeamUrisCallback::create_beam_uris(
  self : NfcAdapter_CreateBeamUrisCallback,
  arg0 : T,
) -> @JniRuntime.JObjectArray[@AndroidNet.Uri]? {
  let value = m_nfc_adapter_create_beam_uris_callback__create_beam_uris.invoke_obj_obj(
    self.0,
    arg0.as_nfc_event().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcAdapter_CreateBeamUrisCallback::cast(
  obj : T,
) -> NfcAdapter_CreateBeamUrisCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.nfc.NfcAdapter$CreateBeamUrisCallback.createBeamUris`.
pub fn NfcAdapter_CreateBeamUrisCallback::implement(
  create_beam_uris : (NfcEvent?) -> @JniRuntime.JObjectArray[@AndroidNet.Uri]? raise?,
) -> NfcAdapter_CreateBeamUrisCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/nfc/NfcAdapter$CreateBeamUrisCallback"],
    (__sig, __args) => {
      if __sig == "createBeamUris(Landroid/nfc/NfcEvent;)[Landroid/net/Uri;" &&
        __args.length() >= 1 {
        let __a0 : NfcEvent? = match __args[0] {
          None => None
          Some(obj) => Some(NfcEvent::from_jobject(obj))
        }
        match create_beam_uris(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  NfcAdapter_CreateBeamUrisCallback::from_jobject(__proxy)
}
