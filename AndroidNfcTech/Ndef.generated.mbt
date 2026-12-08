///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef>
/// java: android.nfc.tech.Ndef
pub struct Ndef(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Ndef with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Ndef with fn from_jobject(obj) {
  Ndef(obj)
}

///|
pub impl @JniRuntime.JavaObject for Ndef with fn static_class_name() {
  Some(b"android/nfc/tech/Ndef")
}

///|
pub impl Eq for Ndef with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Ndef with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Ndef with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Ndef with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Ndef with Eq::{equal, not_equal}

///|
pub extend Ndef with Hash::{hash_combine, hash}

///|
pub extend Ndef with Show::{output, to_string}

///|
pub impl @debug.Debug for Ndef with fn to_repr(self) {
  @debug.Repr::opaque_("Ndef", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Ndef with @debug.Debug::{to_repr}

///|
pub(open) trait IsNdef {
  fn as_ndef(Self) -> Ndef
}

///|
pub impl IsNdef for Ndef with fn as_ndef(self) {
  self
}

///|
pub extend Ndef with IsNdef::{as_ndef}

///|
pub impl IsTagTechnology for Ndef with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend Ndef with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for Ndef with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend Ndef with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for Ndef with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Ndef with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Ndef with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Ndef with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#MIFARE_CLASSIC>
pub const Ndef_MIFARE_CLASSIC : String = "com.nxp.ndef.mifareclassic"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#NFC_FORUM_TYPE_1>
pub const Ndef_NFC_FORUM_TYPE_1 : String = "org.nfcforum.ndef.type1"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#NFC_FORUM_TYPE_2>
pub const Ndef_NFC_FORUM_TYPE_2 : String = "org.nfcforum.ndef.type2"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#NFC_FORUM_TYPE_3>
pub const Ndef_NFC_FORUM_TYPE_3 : String = "org.nfcforum.ndef.type3"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#NFC_FORUM_TYPE_4>
pub const Ndef_NFC_FORUM_TYPE_4 : String = "org.nfcforum.ndef.type4"

///|
let m_ndef__cached_ndef_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"getCachedNdefMessage", b"()Landroid/nfc/NdefMessage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#getCachedNdefMessage()>
pub fn Ndef::cached_ndef_message(self : Ndef) -> @AndroidNfc.NdefMessage? {
  let value = m_ndef__cached_ndef_message.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.NdefMessage::from_jobject(obj))
  }
}

///|
let m_ndef__can_make_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"canMakeReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#canMakeReadOnly()>
pub fn Ndef::can_make_read_only(self : Ndef) -> Bool {
  let value = m_ndef__can_make_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_ndef__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#close()>
pub fn Ndef::close(self : Ndef) -> Unit raise @JniRuntime.JniError {
  m_ndef__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_ndef__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#connect()>
pub fn Ndef::connect(self : Ndef) -> Unit raise @JniRuntime.JniError {
  m_ndef__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_ndef__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/Ndef;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] Ndef::get(tag : T) -> Ndef? {
  let value = m_ndef__get.invoke_static_obj_obj(tag.as_tag().as_jobject())
  match value {
    None => None
    Some(obj) => Some(Ndef::from_jobject(obj))
  }
}

///|
let m_ndef__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"getType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#getType()>
pub fn Ndef::get_type(self : Ndef) -> String? {
  let value = m_ndef__get_type.invoke_string_0(self.0)
  value
}

///|
let m_ndef__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#isConnected()>
pub fn Ndef::is_connected(self : Ndef) -> Bool {
  let value = m_ndef__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_ndef__is_writable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"isWritable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#isWritable()>
pub fn Ndef::is_writable(self : Ndef) -> Bool {
  let value = m_ndef__is_writable.invoke_bool_0(self.0)
  value
}

///|
let m_ndef__make_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"makeReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#makeReadOnly()>
pub fn Ndef::make_read_only(self : Ndef) -> Bool raise @JniRuntime.JniError {
  let value = m_ndef__make_read_only.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_ndef__max_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"getMaxSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#getMaxSize()>
pub fn Ndef::max_size(self : Ndef) -> Int32 {
  let value = m_ndef__max_size.invoke_i32_0(self.0)
  value
}

///|
let m_ndef__ndef_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"getNdefMessage", b"()Landroid/nfc/NdefMessage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#getNdefMessage()>
pub fn Ndef::ndef_message(
  self : Ndef,
) -> @AndroidNfc.NdefMessage? raise @JniRuntime.JniError {
  let value = m_ndef__ndef_message.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.NdefMessage::from_jobject(obj))
  }
}

///|
let m_ndef__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#getTag()>
pub fn Ndef::tag(self : Ndef) -> @AndroidNfc.Tag? {
  let value = m_ndef__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_ndef__write_ndef_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/Ndef", b"writeNdefMessage", b"(Landroid/nfc/NdefMessage;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/Ndef#writeNdefMessage(android.nfc.NdefMessage)>
pub fn[T : @AndroidNfc.IsNdefMessage] Ndef::write_ndef_message(
  self : Ndef,
  msg : T,
) -> Unit raise @JniRuntime.JniError {
  m_ndef__write_ndef_message.invoke_void_obj(
    self.0,
    msg.as_ndef_message().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Ndef::cast(obj : T) -> Ndef? {
  @JniRuntime.cast(obj.as_jobject())
}
