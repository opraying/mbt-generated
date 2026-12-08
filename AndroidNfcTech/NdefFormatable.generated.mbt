///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable>
/// java: android.nfc.tech.NdefFormatable
pub struct NdefFormatable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NdefFormatable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NdefFormatable with fn from_jobject(obj) {
  NdefFormatable(obj)
}

///|
pub impl @JniRuntime.JavaObject for NdefFormatable with fn static_class_name() {
  Some(b"android/nfc/tech/NdefFormatable")
}

///|
pub impl Eq for NdefFormatable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NdefFormatable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NdefFormatable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NdefFormatable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NdefFormatable with Eq::{equal, not_equal}

///|
pub extend NdefFormatable with Hash::{hash_combine, hash}

///|
pub extend NdefFormatable with Show::{output, to_string}

///|
pub impl @debug.Debug for NdefFormatable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NdefFormatable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NdefFormatable with @debug.Debug::{to_repr}

///|
pub(open) trait IsNdefFormatable {
  fn as_ndef_formatable(Self) -> NdefFormatable
}

///|
pub impl IsNdefFormatable for NdefFormatable with fn as_ndef_formatable(self) {
  self
}

///|
pub extend NdefFormatable with IsNdefFormatable::{as_ndef_formatable}

///|
pub impl IsTagTechnology for NdefFormatable with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend NdefFormatable with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for NdefFormatable with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend NdefFormatable with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for NdefFormatable with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend NdefFormatable with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for NdefFormatable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NdefFormatable with @JavaLang.IsObject::{as_object}

///|
let m_ndef_formatable__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NdefFormatable", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable#close()>
pub fn NdefFormatable::close(
  self : NdefFormatable,
) -> Unit raise @JniRuntime.JniError {
  m_ndef_formatable__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_ndef_formatable__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NdefFormatable", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable#connect()>
pub fn NdefFormatable::connect(
  self : NdefFormatable,
) -> Unit raise @JniRuntime.JniError {
  m_ndef_formatable__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_ndef_formatable__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NdefFormatable", b"format", b"(Landroid/nfc/NdefMessage;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable#format(android.nfc.NdefMessage)>
pub fn[T : @AndroidNfc.IsNdefMessage] NdefFormatable::format(
  self : NdefFormatable,
  first_message : T,
) -> Unit raise @JniRuntime.JniError {
  m_ndef_formatable__format.invoke_void_obj(
    self.0,
    first_message.as_ndef_message().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_ndef_formatable__format_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NdefFormatable", b"formatReadOnly", b"(Landroid/nfc/NdefMessage;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable#formatReadOnly(android.nfc.NdefMessage)>
pub fn[T : @AndroidNfc.IsNdefMessage] NdefFormatable::format_read_only(
  self : NdefFormatable,
  first_message : T,
) -> Unit raise @JniRuntime.JniError {
  m_ndef_formatable__format_read_only.invoke_void_obj(
    self.0,
    first_message.as_ndef_message().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_ndef_formatable__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NdefFormatable", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/NdefFormatable;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] NdefFormatable::get(tag : T) -> NdefFormatable? {
  let value = m_ndef_formatable__get.invoke_static_obj_obj(
    tag.as_tag().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NdefFormatable::from_jobject(obj))
  }
}

///|
let m_ndef_formatable__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NdefFormatable", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable#isConnected()>
pub fn NdefFormatable::is_connected(self : NdefFormatable) -> Bool {
  let value = m_ndef_formatable__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_ndef_formatable__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/NdefFormatable", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/NdefFormatable#getTag()>
pub fn NdefFormatable::tag(self : NdefFormatable) -> @AndroidNfc.Tag? {
  let value = m_ndef_formatable__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NdefFormatable::cast(
  obj : T,
) -> NdefFormatable? {
  @JniRuntime.cast(obj.as_jobject())
}
