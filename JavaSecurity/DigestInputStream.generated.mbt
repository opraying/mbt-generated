///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream>
/// java: java.security.DigestInputStream
pub struct DigestInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DigestInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DigestInputStream with fn from_jobject(obj) {
  DigestInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for DigestInputStream with fn static_class_name() {
  Some(b"java/security/DigestInputStream")
}

///|
pub impl Eq for DigestInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DigestInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DigestInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DigestInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DigestInputStream with Eq::{equal, not_equal}

///|
pub extend DigestInputStream with Hash::{hash_combine, hash}

///|
pub extend DigestInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for DigestInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DigestInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DigestInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsDigestInputStream {
  fn as_digest_input_stream(Self) -> DigestInputStream
}

///|
pub impl IsDigestInputStream for DigestInputStream with fn as_digest_input_stream(
  self,
) {
  self
}

///|
pub extend DigestInputStream with IsDigestInputStream::{as_digest_input_stream}

///|
pub fn DigestInputStream::as_closeable(
  self : DigestInputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestInputStream::as_filter_input_stream(
  self : DigestInputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestInputStream::as_input_stream(
  self : DigestInputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestInputStream::as_auto_closeable(
  self : DigestInputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestInputStream::as_object(
  self : DigestInputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
let f_digest_input_stream__digest : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/DigestInputStream", b"digest", b"Ljava/security/MessageDigest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#digest>
pub fn DigestInputStream::get_digest(
  self : DigestInputStream,
) -> MessageDigest? {
  match f_digest_input_stream__digest.get_obj(self.0) {
    None => None
    Some(obj) => Some(MessageDigest::from_jobject(obj))
  }
}

///|
pub fn DigestInputStream::set_digest(
  self : DigestInputStream,
  value : MessageDigest,
) -> Unit {
  f_digest_input_stream__digest.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_digest_input_stream__message_digest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestInputStream", b"getMessageDigest", b"()Ljava/security/MessageDigest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#getMessageDigest()>
pub fn DigestInputStream::message_digest(
  self : DigestInputStream,
) -> MessageDigest? {
  let value = m_digest_input_stream__message_digest.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessageDigest::from_jobject(obj))
  }
}

///|
let m_digest_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestInputStream", b"<init>", b"(Ljava/io/InputStream;Ljava/security/MessageDigest;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#DigestInputStream(java.io.InputStream,%20java.security.MessageDigest)>
pub fn[T : IsMessageDigest] DigestInputStream::new(
  stream : @JniRuntime.JObject,
  digest : T,
) -> DigestInputStream {
  let args = m_digest_input_stream__new.borrow_args(2)
  let held0 = stream.as_jobject()
  args.set_obj(0, held0)
  let held1 = digest.as_message_digest().as_jobject()
  args.set_obj(1, held1)
  let made = m_digest_input_stream__new.invoke_new(args)
  m_digest_input_stream__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DigestInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigestInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digest_input_stream__on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestInputStream", b"on", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#on(boolean)>
pub fn DigestInputStream::on(self : DigestInputStream, on : Bool) -> Unit {
  m_digest_input_stream__on.invoke_void_bool(self.0, on)
}

///|
let m_digest_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#read()>
pub fn DigestInputStream::read(
  self : DigestInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_digest_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_digest_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#read(byte[],%20int,%20int)>
pub fn DigestInputStream::read_array_byte_int_int(
  self : DigestInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_digest_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_digest_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_digest_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_digest_input_stream__set_message_digest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestInputStream", b"setMessageDigest", b"(Ljava/security/MessageDigest;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#setMessageDigest(java.security.MessageDigest)>
pub fn[T : IsMessageDigest] DigestInputStream::set_message_digest(
  self : DigestInputStream,
  digest : T,
) -> Unit {
  m_digest_input_stream__set_message_digest.invoke_void_obj(
    self.0,
    digest.as_message_digest().as_jobject(),
  )
}

///|
let m_digest_input_stream__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestInputStream", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestInputStream#toString()>
pub fn DigestInputStream::to_string_(self : DigestInputStream) -> String? {
  let value = m_digest_input_stream__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DigestInputStream::cast(
  obj : T,
) -> DigestInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}
