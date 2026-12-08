///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep>
/// java: android.nfc.tech.IsoDep
pub struct IsoDep(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IsoDep with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IsoDep with fn from_jobject(obj) {
  IsoDep(obj)
}

///|
pub impl @JniRuntime.JavaObject for IsoDep with fn static_class_name() {
  Some(b"android/nfc/tech/IsoDep")
}

///|
pub impl Eq for IsoDep with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IsoDep with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IsoDep with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IsoDep with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IsoDep with Eq::{equal, not_equal}

///|
pub extend IsoDep with Hash::{hash_combine, hash}

///|
pub extend IsoDep with Show::{output, to_string}

///|
pub impl @debug.Debug for IsoDep with fn to_repr(self) {
  @debug.Repr::opaque_("IsoDep", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IsoDep with @debug.Debug::{to_repr}

///|
pub(open) trait IsIsoDep {
  fn as_iso_dep(Self) -> IsoDep
}

///|
pub impl IsIsoDep for IsoDep with fn as_iso_dep(self) {
  self
}

///|
pub extend IsoDep with IsIsoDep::{as_iso_dep}

///|
pub impl IsTagTechnology for IsoDep with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend IsoDep with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for IsoDep with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend IsoDep with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for IsoDep with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend IsoDep with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for IsoDep with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IsoDep with @JavaLang.IsObject::{as_object}

///|
let m_iso_dep__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#close()>
pub fn IsoDep::close(self : IsoDep) -> Unit raise @JniRuntime.JniError {
  m_iso_dep__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_iso_dep__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#connect()>
pub fn IsoDep::connect(self : IsoDep) -> Unit raise @JniRuntime.JniError {
  m_iso_dep__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_iso_dep__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/IsoDep;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] IsoDep::get(tag : T) -> IsoDep? {
  let value = m_iso_dep__get.invoke_static_obj_obj(tag.as_tag().as_jobject())
  match value {
    None => None
    Some(obj) => Some(IsoDep::from_jobject(obj))
  }
}

///|
let m_iso_dep__hi_layer_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"getHiLayerResponse", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#getHiLayerResponse()>
pub fn IsoDep::hi_layer_response(self : IsoDep) -> @JniRuntime.JByteArray? {
  let value = m_iso_dep__hi_layer_response.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_iso_dep__historical_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"getHistoricalBytes", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#getHistoricalBytes()>
pub fn IsoDep::historical_bytes(self : IsoDep) -> @JniRuntime.JByteArray? {
  let value = m_iso_dep__historical_bytes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_iso_dep__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#isConnected()>
pub fn IsoDep::is_connected(self : IsoDep) -> Bool {
  let value = m_iso_dep__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_iso_dep__is_extended_length_apdu_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"isExtendedLengthApduSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#isExtendedLengthApduSupported()>
pub fn IsoDep::is_extended_length_apdu_supported(self : IsoDep) -> Bool {
  let value = m_iso_dep__is_extended_length_apdu_supported.invoke_bool_0(self.0)
  value
}

///|
let m_iso_dep__max_transceive_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"getMaxTransceiveLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#getMaxTransceiveLength()>
pub fn IsoDep::max_transceive_length(self : IsoDep) -> Int32 {
  let value = m_iso_dep__max_transceive_length.invoke_i32_0(self.0)
  value
}

///|
let m_iso_dep__set_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"setTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#setTimeout(int)>
pub fn IsoDep::set_timeout(self : IsoDep, timeout : Int32) -> Unit {
  m_iso_dep__set_timeout.invoke_void_i32(self.0, timeout)
}

///|
let m_iso_dep__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#getTag()>
pub fn IsoDep::tag(self : IsoDep) -> @AndroidNfc.Tag? {
  let value = m_iso_dep__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_iso_dep__timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"getTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#getTimeout()>
pub fn IsoDep::timeout(self : IsoDep) -> Int32 {
  let value = m_iso_dep__timeout.invoke_i32_0(self.0)
  value
}

///|
let m_iso_dep__transceive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/IsoDep", b"transceive", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/IsoDep#transceive(byte[])>
pub fn IsoDep::transceive(
  self : IsoDep,
  data : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_iso_dep__transceive.invoke_obj_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IsoDep::cast(obj : T) -> IsoDep? {
  @JniRuntime.cast(obj.as_jobject())
}
