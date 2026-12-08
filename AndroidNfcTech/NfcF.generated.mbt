///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF>
/// java: android.nfc.tech.NfcF
pub struct NfcF(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcF with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcF with fn from_jobject(obj) {
  NfcF(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcF with fn static_class_name() {
  Some(b"android/nfc/tech/NfcF")
}

///|
pub impl Eq for NfcF with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcF with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcF with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcF with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcF with Eq::{equal, not_equal}

///|
pub extend NfcF with Hash::{hash_combine, hash}

///|
pub extend NfcF with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcF with fn to_repr(self) {
  @debug.Repr::opaque_("NfcF", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcF with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcF {
  fn as_nfc_f(Self) -> NfcF
}

///|
pub impl IsNfcF for NfcF with fn as_nfc_f(self) {
  self
}

///|
pub extend NfcF with IsNfcF::{as_nfc_f}

///|
pub impl IsTagTechnology for NfcF with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend NfcF with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for NfcF with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend NfcF with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for NfcF with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend NfcF with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for NfcF with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcF with @JavaLang.IsObject::{as_object}

///|
let m_nfc_f__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#close()>
pub fn NfcF::close(self : NfcF) -> Unit raise @JniRuntime.JniError {
  m_nfc_f__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_f__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#connect()>
pub fn NfcF::connect(self : NfcF) -> Unit raise @JniRuntime.JniError {
  m_nfc_f__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_f__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/NfcF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] NfcF::get(tag : T) -> NfcF? {
  let value = m_nfc_f__get.invoke_static_obj_obj(tag.as_tag().as_jobject())
  match value {
    None => None
    Some(obj) => Some(NfcF::from_jobject(obj))
  }
}

///|
let m_nfc_f__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#isConnected()>
pub fn NfcF::is_connected(self : NfcF) -> Bool {
  let value = m_nfc_f__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_nfc_f__manufacturer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"getManufacturer", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#getManufacturer()>
pub fn NfcF::manufacturer(self : NfcF) -> @JniRuntime.JByteArray? {
  let value = m_nfc_f__manufacturer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_nfc_f__max_transceive_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"getMaxTransceiveLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#getMaxTransceiveLength()>
pub fn NfcF::max_transceive_length(self : NfcF) -> Int32 {
  let value = m_nfc_f__max_transceive_length.invoke_i32_0(self.0)
  value
}

///|
let m_nfc_f__set_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"setTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#setTimeout(int)>
pub fn NfcF::set_timeout(self : NfcF, timeout : Int32) -> Unit {
  m_nfc_f__set_timeout.invoke_void_i32(self.0, timeout)
}

///|
let m_nfc_f__system_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"getSystemCode", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#getSystemCode()>
pub fn NfcF::system_code(self : NfcF) -> @JniRuntime.JByteArray? {
  let value = m_nfc_f__system_code.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_nfc_f__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#getTag()>
pub fn NfcF::tag(self : NfcF) -> @AndroidNfc.Tag? {
  let value = m_nfc_f__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_nfc_f__timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"getTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#getTimeout()>
pub fn NfcF::timeout(self : NfcF) -> Int32 {
  let value = m_nfc_f__timeout.invoke_i32_0(self.0)
  value
}

///|
let m_nfc_f__transceive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcF", b"transceive", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcF#transceive(byte[])>
pub fn NfcF::transceive(
  self : NfcF,
  data : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_nfc_f__transceive.invoke_obj_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcF::cast(obj : T) -> NfcF? {
  @JniRuntime.cast(obj.as_jobject())
}
