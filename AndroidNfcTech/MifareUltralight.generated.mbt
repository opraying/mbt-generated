///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight>
/// java: android.nfc.tech.MifareUltralight
pub struct MifareUltralight(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MifareUltralight with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MifareUltralight with fn from_jobject(obj) {
  MifareUltralight(obj)
}

///|
pub impl @JniRuntime.JavaObject for MifareUltralight with fn static_class_name() {
  Some(b"android/nfc/tech/MifareUltralight")
}

///|
pub impl Eq for MifareUltralight with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MifareUltralight with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MifareUltralight with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MifareUltralight with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MifareUltralight with Eq::{equal, not_equal}

///|
pub extend MifareUltralight with Hash::{hash_combine, hash}

///|
pub extend MifareUltralight with Show::{output, to_string}

///|
pub impl @debug.Debug for MifareUltralight with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MifareUltralight",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MifareUltralight with @debug.Debug::{to_repr}

///|
pub(open) trait IsMifareUltralight {
  fn as_mifare_ultralight(Self) -> MifareUltralight
}

///|
pub impl IsMifareUltralight for MifareUltralight with fn as_mifare_ultralight(
  self,
) {
  self
}

///|
pub extend MifareUltralight with IsMifareUltralight::{as_mifare_ultralight}

///|
pub impl IsTagTechnology for MifareUltralight with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend MifareUltralight with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for MifareUltralight with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend MifareUltralight with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for MifareUltralight with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MifareUltralight with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MifareUltralight with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MifareUltralight with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#PAGE_SIZE>
pub const MifareUltralight_PAGE_SIZE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#TYPE_ULTRALIGHT>
pub const MifareUltralight_TYPE_ULTRALIGHT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#TYPE_ULTRALIGHT_C>
pub const MifareUltralight_TYPE_ULTRALIGHT_C : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#TYPE_UNKNOWN>
pub const MifareUltralight_TYPE_UNKNOWN : Int32 = -1

///|
let m_mifare_ultralight__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#close()>
pub fn MifareUltralight::close(
  self : MifareUltralight,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_ultralight__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_mifare_ultralight__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#connect()>
pub fn MifareUltralight::connect(
  self : MifareUltralight,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_ultralight__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_mifare_ultralight__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareUltralight;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] MifareUltralight::get(
  tag : T,
) -> MifareUltralight? {
  let value = m_mifare_ultralight__get.invoke_static_obj_obj(
    tag.as_tag().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MifareUltralight::from_jobject(obj))
  }
}

///|
let m_mifare_ultralight__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#getType()>
pub fn MifareUltralight::get_type(self : MifareUltralight) -> Int32 {
  let value = m_mifare_ultralight__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_ultralight__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#isConnected()>
pub fn MifareUltralight::is_connected(self : MifareUltralight) -> Bool {
  let value = m_mifare_ultralight__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_mifare_ultralight__max_transceive_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"getMaxTransceiveLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#getMaxTransceiveLength()>
pub fn MifareUltralight::max_transceive_length(
  self : MifareUltralight,
) -> Int32 {
  let value = m_mifare_ultralight__max_transceive_length.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_ultralight__read_pages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"readPages", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#readPages(int)>
pub fn MifareUltralight::read_pages(
  self : MifareUltralight,
  page_offset : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_mifare_ultralight__read_pages.invoke_obj_i32(
    self.0,
    page_offset,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_mifare_ultralight__set_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"setTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#setTimeout(int)>
pub fn MifareUltralight::set_timeout(
  self : MifareUltralight,
  timeout : Int32,
) -> Unit {
  m_mifare_ultralight__set_timeout.invoke_void_i32(self.0, timeout)
}

///|
let m_mifare_ultralight__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#getTag()>
pub fn MifareUltralight::tag(self : MifareUltralight) -> @AndroidNfc.Tag? {
  let value = m_mifare_ultralight__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_mifare_ultralight__timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"getTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#getTimeout()>
pub fn MifareUltralight::timeout(self : MifareUltralight) -> Int32 {
  let value = m_mifare_ultralight__timeout.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_ultralight__transceive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"transceive", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#transceive(byte[])>
pub fn MifareUltralight::transceive(
  self : MifareUltralight,
  data : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_mifare_ultralight__transceive.invoke_obj_obj(
    self.0,
    data.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_mifare_ultralight__write_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareUltralight", b"writePage", b"(I[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareUltralight#writePage(int,%20byte[])>
pub fn MifareUltralight::write_page(
  self : MifareUltralight,
  page_offset : Int32,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_ultralight__write_page.invoke_void_i32_obj(
    self.0,
    page_offset,
    data.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] MifareUltralight::cast(
  obj : T,
) -> MifareUltralight? {
  @JniRuntime.cast(obj.as_jobject())
}
