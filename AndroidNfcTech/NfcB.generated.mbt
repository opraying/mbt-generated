///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB>
/// java: android.nfc.tech.NfcB
pub struct NfcB(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcB with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcB with fn from_jobject(obj) {
  NfcB(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcB with fn static_class_name() {
  Some(b"android/nfc/tech/NfcB")
}

///|
pub impl Eq for NfcB with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcB with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcB with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcB with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcB with Eq::{equal, not_equal}

///|
pub extend NfcB with Hash::{hash_combine, hash}

///|
pub extend NfcB with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcB with fn to_repr(self) {
  @debug.Repr::opaque_("NfcB", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcB with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcB {
  fn as_nfc_b(Self) -> NfcB
}

///|
pub impl IsNfcB for NfcB with fn as_nfc_b(self) {
  self
}

///|
pub extend NfcB with IsNfcB::{as_nfc_b}

///|
pub impl IsTagTechnology for NfcB with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend NfcB with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for NfcB with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend NfcB with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for NfcB with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend NfcB with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for NfcB with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcB with @JavaLang.IsObject::{as_object}

///|
let m_nfc_b__application_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"getApplicationData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#getApplicationData()>
pub fn NfcB::application_data(self : NfcB) -> @JniRuntime.JByteArray? {
  let value = m_nfc_b__application_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_nfc_b__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#close()>
pub fn NfcB::close(self : NfcB) -> Unit raise @JniRuntime.JniError {
  m_nfc_b__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_b__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#connect()>
pub fn NfcB::connect(self : NfcB) -> Unit raise @JniRuntime.JniError {
  m_nfc_b__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_b__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/NfcB;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] NfcB::get(tag : T) -> NfcB? {
  let value = m_nfc_b__get.invoke_static_obj_obj(tag.as_tag().as_jobject())
  match value {
    None => None
    Some(obj) => Some(NfcB::from_jobject(obj))
  }
}

///|
let m_nfc_b__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#isConnected()>
pub fn NfcB::is_connected(self : NfcB) -> Bool {
  let value = m_nfc_b__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_nfc_b__max_transceive_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"getMaxTransceiveLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#getMaxTransceiveLength()>
pub fn NfcB::max_transceive_length(self : NfcB) -> Int32 {
  let value = m_nfc_b__max_transceive_length.invoke_i32_0(self.0)
  value
}

///|
let m_nfc_b__protocol_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"getProtocolInfo", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#getProtocolInfo()>
pub fn NfcB::protocol_info(self : NfcB) -> @JniRuntime.JByteArray? {
  let value = m_nfc_b__protocol_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_nfc_b__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#getTag()>
pub fn NfcB::tag(self : NfcB) -> @AndroidNfc.Tag? {
  let value = m_nfc_b__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_nfc_b__transceive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcB", b"transceive", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcB#transceive(byte[])>
pub fn NfcB::transceive(
  self : NfcB,
  data : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_nfc_b__transceive.invoke_obj_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcB::cast(obj : T) -> NfcB? {
  @JniRuntime.cast(obj.as_jobject())
}
