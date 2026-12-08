///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream>
/// java: java.security.DigestOutputStream
pub struct DigestOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DigestOutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DigestOutputStream with fn from_jobject(obj) {
  DigestOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for DigestOutputStream with fn static_class_name() {
  Some(b"java/security/DigestOutputStream")
}

///|
pub impl Eq for DigestOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DigestOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DigestOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DigestOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DigestOutputStream with Eq::{equal, not_equal}

///|
pub extend DigestOutputStream with Hash::{hash_combine, hash}

///|
pub extend DigestOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for DigestOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DigestOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DigestOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsDigestOutputStream {
  fn as_digest_output_stream(Self) -> DigestOutputStream
}

///|
pub impl IsDigestOutputStream for DigestOutputStream with fn as_digest_output_stream(
  self,
) {
  self
}

///|
pub extend DigestOutputStream with IsDigestOutputStream::{
  as_digest_output_stream,
}

///|
pub fn DigestOutputStream::as_closeable(
  self : DigestOutputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestOutputStream::as_filter_output_stream(
  self : DigestOutputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestOutputStream::as_flushable(
  self : DigestOutputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestOutputStream::as_output_stream(
  self : DigestOutputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestOutputStream::as_auto_closeable(
  self : DigestOutputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestOutputStream::as_object(
  self : DigestOutputStream,
) -> @JniRuntime.JObject {
  self.0
}

///|
let f_digest_output_stream__digest : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/DigestOutputStream", b"digest", b"Ljava/security/MessageDigest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#digest>
pub fn DigestOutputStream::get_digest(
  self : DigestOutputStream,
) -> MessageDigest? {
  match f_digest_output_stream__digest.get_obj(self.0) {
    None => None
    Some(obj) => Some(MessageDigest::from_jobject(obj))
  }
}

///|
pub fn DigestOutputStream::set_digest(
  self : DigestOutputStream,
  value : MessageDigest,
) -> Unit {
  f_digest_output_stream__digest.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_digest_output_stream__message_digest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestOutputStream", b"getMessageDigest", b"()Ljava/security/MessageDigest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#getMessageDigest()>
pub fn DigestOutputStream::message_digest(
  self : DigestOutputStream,
) -> MessageDigest? {
  let value = m_digest_output_stream__message_digest.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessageDigest::from_jobject(obj))
  }
}

///|
let m_digest_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestOutputStream", b"<init>", b"(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#DigestOutputStream(java.io.OutputStream,%20java.security.MessageDigest)>
pub fn[T : IsMessageDigest] DigestOutputStream::new(
  stream : @JniRuntime.JObject,
  digest : T,
) -> DigestOutputStream {
  let args = m_digest_output_stream__new.borrow_args(2)
  let held0 = stream.as_jobject()
  args.set_obj(0, held0)
  let held1 = digest.as_message_digest().as_jobject()
  args.set_obj(1, held1)
  let made = m_digest_output_stream__new.invoke_new(args)
  m_digest_output_stream__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DigestOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigestOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digest_output_stream__on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestOutputStream", b"on", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#on(boolean)>
pub fn DigestOutputStream::on(self : DigestOutputStream, on : Bool) -> Unit {
  m_digest_output_stream__on.invoke_void_bool(self.0, on)
}

///|
let m_digest_output_stream__set_message_digest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestOutputStream", b"setMessageDigest", b"(Ljava/security/MessageDigest;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#setMessageDigest(java.security.MessageDigest)>
pub fn[T : IsMessageDigest] DigestOutputStream::set_message_digest(
  self : DigestOutputStream,
  digest : T,
) -> Unit {
  m_digest_output_stream__set_message_digest.invoke_void_obj(
    self.0,
    digest.as_message_digest().as_jobject(),
  )
}

///|
let m_digest_output_stream__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestOutputStream", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#toString()>
pub fn DigestOutputStream::to_string_(self : DigestOutputStream) -> String? {
  let value = m_digest_output_stream__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_digest_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#write(int)>
pub fn DigestOutputStream::write_int(
  self : DigestOutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_digest_output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_digest_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestOutputStream#write(byte[],%20int,%20int)>
pub fn DigestOutputStream::write_int_int(
  self : DigestOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_digest_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] DigestOutputStream::cast(
  obj : T,
) -> DigestOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}
