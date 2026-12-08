///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.ReaderCallback>
/// java: android.nfc.NfcAdapter$ReaderCallback
pub struct NfcAdapter_ReaderCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_ReaderCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_ReaderCallback with fn from_jobject(
  obj,
) {
  NfcAdapter_ReaderCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter_ReaderCallback with fn static_class_name() {
  Some(b"android/nfc/NfcAdapter$ReaderCallback")
}

///|
pub impl Eq for NfcAdapter_ReaderCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcAdapter_ReaderCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcAdapter_ReaderCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcAdapter_ReaderCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcAdapter_ReaderCallback with Eq::{equal, not_equal}

///|
pub extend NfcAdapter_ReaderCallback with Hash::{hash_combine, hash}

///|
pub extend NfcAdapter_ReaderCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcAdapter_ReaderCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NfcAdapter_ReaderCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NfcAdapter_ReaderCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcAdapter_ReaderCallback {
  fn as_nfc_adapter_reader_callback(Self) -> NfcAdapter_ReaderCallback
}

///|
pub impl IsNfcAdapter_ReaderCallback for NfcAdapter_ReaderCallback with fn as_nfc_adapter_reader_callback(
  self,
) {
  self
}

///|
pub extend NfcAdapter_ReaderCallback with IsNfcAdapter_ReaderCallback::{
  as_nfc_adapter_reader_callback,
}

///|
pub impl @JavaLang.IsObject for NfcAdapter_ReaderCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcAdapter_ReaderCallback with @JavaLang.IsObject::{as_object}

///|
let m_nfc_adapter_reader_callback__on_tag_discovered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter$ReaderCallback", b"onTagDiscovered", b"(Landroid/nfc/Tag;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter.ReaderCallback#onTagDiscovered(android.nfc.Tag)>
pub fn[T : IsTag] NfcAdapter_ReaderCallback::on_tag_discovered(
  self : NfcAdapter_ReaderCallback,
  arg0 : T,
) -> Unit {
  m_nfc_adapter_reader_callback__on_tag_discovered.invoke_void_obj(
    self.0,
    arg0.as_tag().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcAdapter_ReaderCallback::cast(
  obj : T,
) -> NfcAdapter_ReaderCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.nfc.NfcAdapter$ReaderCallback.onTagDiscovered`.
pub fn NfcAdapter_ReaderCallback::implement(
  on_tag_discovered : (Tag?) -> Unit raise?,
) -> NfcAdapter_ReaderCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/nfc/NfcAdapter$ReaderCallback"],
    (__sig, __args) => {
      if __sig == "onTagDiscovered(Landroid/nfc/Tag;)V" && __args.length() >= 1 {
        let __a0 : Tag? = match __args[0] {
          None => None
          Some(obj) => Some(Tag::from_jobject(obj))
        }
        on_tag_discovered(__a0)
        None
      } else {
        None
      }
    },
  )
  NfcAdapter_ReaderCallback::from_jobject(__proxy)
}
