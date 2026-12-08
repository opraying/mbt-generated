///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode>
/// java: android.nfc.tech.NfcBarcode
pub struct NfcBarcode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcBarcode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcBarcode with fn from_jobject(obj) {
  NfcBarcode(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcBarcode with fn static_class_name() {
  Some(b"android/nfc/tech/NfcBarcode")
}

///|
pub impl Eq for NfcBarcode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcBarcode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcBarcode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcBarcode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcBarcode with Eq::{equal, not_equal}

///|
pub extend NfcBarcode with Hash::{hash_combine, hash}

///|
pub extend NfcBarcode with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcBarcode with fn to_repr(self) {
  @debug.Repr::opaque_("NfcBarcode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcBarcode with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcBarcode {
  fn as_nfc_barcode(Self) -> NfcBarcode
}

///|
pub impl IsNfcBarcode for NfcBarcode with fn as_nfc_barcode(self) {
  self
}

///|
pub extend NfcBarcode with IsNfcBarcode::{as_nfc_barcode}

///|
pub impl IsTagTechnology for NfcBarcode with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend NfcBarcode with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for NfcBarcode with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend NfcBarcode with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for NfcBarcode with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend NfcBarcode with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for NfcBarcode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcBarcode with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#TYPE_KOVIO>
pub const NfcBarcode_TYPE_KOVIO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#TYPE_UNKNOWN>
pub const NfcBarcode_TYPE_UNKNOWN : Int32 = -1

///|
let m_nfc_barcode__barcode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcBarcode", b"getBarcode", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#getBarcode()>
pub fn NfcBarcode::barcode(self : NfcBarcode) -> @JniRuntime.JByteArray? {
  let value = m_nfc_barcode__barcode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_nfc_barcode__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcBarcode", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#close()>
pub fn NfcBarcode::close(self : NfcBarcode) -> Unit raise @JniRuntime.JniError {
  m_nfc_barcode__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_barcode__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcBarcode", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#connect()>
pub fn NfcBarcode::connect(
  self : NfcBarcode,
) -> Unit raise @JniRuntime.JniError {
  m_nfc_barcode__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nfc_barcode__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcBarcode", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/NfcBarcode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] NfcBarcode::get(tag : T) -> NfcBarcode? {
  let value = m_nfc_barcode__get.invoke_static_obj_obj(
    tag.as_tag().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NfcBarcode::from_jobject(obj))
  }
}

///|
let m_nfc_barcode__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcBarcode", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#getType()>
pub fn NfcBarcode::get_type(self : NfcBarcode) -> Int32 {
  let value = m_nfc_barcode__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_nfc_barcode__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcBarcode", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#isConnected()>
pub fn NfcBarcode::is_connected(self : NfcBarcode) -> Bool {
  let value = m_nfc_barcode__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_nfc_barcode__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NfcBarcode", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NfcBarcode#getTag()>
pub fn NfcBarcode::tag(self : NfcBarcode) -> @AndroidNfc.Tag? {
  let value = m_nfc_barcode__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcBarcode::cast(obj : T) -> NfcBarcode? {
  @JniRuntime.cast(obj.as_jobject())
}
