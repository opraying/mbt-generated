///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV>
/// java: android.nfc.tech.NfcV
pub struct NfcV(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcV with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcV with fn from_jobject(obj) {
  NfcV(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcV with fn static_class_name() {
  Some(b"android/nfc/tech/NfcV")
}

///|
pub impl Eq for NfcV with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcV with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcV with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcV with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcV with Eq::{equal, not_equal}

///|
pub extend NfcV with Hash::{hash_combine, hash}

///|
pub extend NfcV with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcV with fn to_repr(self) {
  @debug.Repr::opaque_("NfcV", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcV with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcV {
  fn as_nfc_v(Self) -> NfcV
}

///|
pub impl IsNfcV for NfcV with fn as_nfc_v(self) {
  self
}

///|
pub extend NfcV with IsNfcV::{as_nfc_v}

///|
pub impl IsTagTechnology for NfcV with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend NfcV with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for NfcV with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend NfcV with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for NfcV with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend NfcV with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for NfcV with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcV with @JavaLang.IsObject::{as_object}

///|
let m_nfc_v__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#close()>
pub fn NfcV::close(self : NfcV) -> Unit raise @JniRuntime.JniError {
  m_nfc_v__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_v__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#connect()>
pub fn NfcV::connect(self : NfcV) -> Unit raise @JniRuntime.JniError {
  m_nfc_v__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_v__dsf_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"getDsfId", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#getDsfId()>
pub fn NfcV::dsf_id(self : NfcV) -> Byte {
  let value = m_nfc_v__dsf_id.invoke_byte_0(self.0)
  value
}

///|
let m_nfc_v__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/NfcV;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] NfcV::get(tag : T) -> NfcV? {
  let value = m_nfc_v__get.invoke_static_obj_obj(tag.as_tag().as_jobject())
  match value {
    None => None
    Some(obj) => Some(NfcV::from_jobject(obj))
  }
}

///|
let m_nfc_v__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#isConnected()>
pub fn NfcV::is_connected(self : NfcV) -> Bool {
  let value = m_nfc_v__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_nfc_v__max_transceive_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"getMaxTransceiveLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#getMaxTransceiveLength()>
pub fn NfcV::max_transceive_length(self : NfcV) -> Int32 {
  let value = m_nfc_v__max_transceive_length.invoke_i32_0(self.0)
  value
}

///|
let m_nfc_v__response_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"getResponseFlags", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#getResponseFlags()>
pub fn NfcV::response_flags(self : NfcV) -> Byte {
  let value = m_nfc_v__response_flags.invoke_byte_0(self.0)
  value
}

///|
let m_nfc_v__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#getTag()>
pub fn NfcV::tag(self : NfcV) -> @AndroidNfc.Tag? {
  let value = m_nfc_v__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_nfc_v__transceive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcV", b"transceive", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcV#transceive(byte[])>
pub fn NfcV::transceive(
  self : NfcV,
  data : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_nfc_v__transceive.invoke_obj_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcV::cast(obj : T) -> NfcV? {
  @JniRuntime.cast(obj.as_jobject())
}
