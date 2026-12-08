///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA>
/// java: android.nfc.tech.NfcA
pub struct NfcA(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcA with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcA with fn from_jobject(obj) {
  NfcA(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcA with fn static_class_name() {
  Some(b"android/nfc/tech/NfcA")
}

///|
pub impl Eq for NfcA with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcA with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcA with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcA with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcA with Eq::{equal, not_equal}

///|
pub extend NfcA with Hash::{hash_combine, hash}

///|
pub extend NfcA with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcA with fn to_repr(self) {
  @debug.Repr::opaque_("NfcA", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcA with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcA {
  fn as_nfc_a(Self) -> NfcA
}

///|
pub impl IsNfcA for NfcA with fn as_nfc_a(self) {
  self
}

///|
pub extend NfcA with IsNfcA::{as_nfc_a}

///|
pub impl IsTagTechnology for NfcA with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend NfcA with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for NfcA with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend NfcA with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for NfcA with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend NfcA with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for NfcA with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcA with @JavaLang.IsObject::{as_object}

///|
let m_nfc_a__atqa : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"getAtqa", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#getAtqa()>
pub fn NfcA::atqa(self : NfcA) -> @JniRuntime.JByteArray? {
  let value = m_nfc_a__atqa.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_nfc_a__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#close()>
pub fn NfcA::close(self : NfcA) -> Unit raise @JniRuntime.JniError {
  m_nfc_a__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_a__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#connect()>
pub fn NfcA::connect(self : NfcA) -> Unit raise @JniRuntime.JniError {
  m_nfc_a__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_a__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/NfcA;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] NfcA::get(tag : T) -> NfcA? {
  let value = m_nfc_a__get.invoke_static_obj_obj(tag.as_tag().as_jobject())
  match value {
    None => None
    Some(obj) => Some(NfcA::from_jobject(obj))
  }
}

///|
let m_nfc_a__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#isConnected()>
pub fn NfcA::is_connected(self : NfcA) -> Bool {
  let value = m_nfc_a__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_nfc_a__max_transceive_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"getMaxTransceiveLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#getMaxTransceiveLength()>
pub fn NfcA::max_transceive_length(self : NfcA) -> Int32 {
  let value = m_nfc_a__max_transceive_length.invoke_i32_0(self.0)
  value
}

///|
let m_nfc_a__sak : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"getSak", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#getSak()>
pub fn NfcA::sak(self : NfcA) -> Int16 {
  let value = m_nfc_a__sak.invoke_i16_0(self.0)
  value
}

///|
let m_nfc_a__set_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"setTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#setTimeout(int)>
pub fn NfcA::set_timeout(self : NfcA, timeout : Int32) -> Unit {
  m_nfc_a__set_timeout.invoke_void_i32(self.0, timeout)
}

///|
let m_nfc_a__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#getTag()>
pub fn NfcA::tag(self : NfcA) -> @AndroidNfc.Tag? {
  let value = m_nfc_a__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_nfc_a__timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"getTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#getTimeout()>
pub fn NfcA::timeout(self : NfcA) -> Int32 {
  let value = m_nfc_a__timeout.invoke_i32_0(self.0)
  value
}

///|
let m_nfc_a__transceive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcA", b"transceive", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcA#transceive(byte[])>
pub fn NfcA::transceive(
  self : NfcA,
  data : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_nfc_a__transceive.invoke_obj_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcA::cast(obj : T) -> NfcA? {
  @JniRuntime.cast(obj.as_jobject())
}
