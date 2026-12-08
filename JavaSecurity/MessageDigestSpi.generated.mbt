///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi>
/// java: java.security.MessageDigestSpi
pub struct MessageDigestSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageDigestSpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageDigestSpi with fn from_jobject(obj) {
  MessageDigestSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageDigestSpi with fn static_class_name() {
  Some(b"java/security/MessageDigestSpi")
}

///|
pub impl Eq for MessageDigestSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessageDigestSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageDigestSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageDigestSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageDigestSpi with Eq::{equal, not_equal}

///|
pub extend MessageDigestSpi with Hash::{hash_combine, hash}

///|
pub extend MessageDigestSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for MessageDigestSpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessageDigestSpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessageDigestSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessageDigestSpi {
  fn as_message_digest_spi(Self) -> MessageDigestSpi
}

///|
pub impl IsMessageDigestSpi for MessageDigestSpi with fn as_message_digest_spi(
  self,
) {
  self
}

///|
pub extend MessageDigestSpi with IsMessageDigestSpi::{as_message_digest_spi}

///|
pub fn MessageDigestSpi::as_object(
  self : MessageDigestSpi,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_message_digest_spi__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#clone()>
pub fn MessageDigestSpi::clone(
  self : MessageDigestSpi,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let value = m_message_digest_spi__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_message_digest_spi__engine_digest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"engineDigest", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineDigest()>
pub fn MessageDigestSpi::engine_digest(
  self : MessageDigestSpi,
) -> @JniRuntime.JByteArray? {
  let value = m_message_digest_spi__engine_digest.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_message_digest_spi__engine_digest_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"engineDigest", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineDigest(byte[],%20int,%20int)>
pub fn MessageDigestSpi::engine_digest_array_byte_int_int(
  self : MessageDigestSpi,
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_message_digest_spi__engine_digest_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  let value = m_message_digest_spi__engine_digest_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_message_digest_spi__engine_digest_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_message_digest_spi__engine_get_digest_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"engineGetDigestLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineGetDigestLength()>
pub fn MessageDigestSpi::engine_get_digest_length(
  self : MessageDigestSpi,
) -> Int32 {
  let value = m_message_digest_spi__engine_get_digest_length.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_message_digest_spi__engine_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"engineReset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineReset()>
pub fn MessageDigestSpi::engine_reset(self : MessageDigestSpi) -> Unit {
  m_message_digest_spi__engine_reset.invoke_void_0(self.0)
}

///|
let m_message_digest_spi__engine_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"engineUpdate", b"(Ljava/nio/ByteBuffer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineUpdate(java.nio.ByteBuffer)>
pub fn MessageDigestSpi::engine_update(
  self : MessageDigestSpi,
  input : @JniRuntime.JObject,
) -> Unit {
  m_message_digest_spi__engine_update.invoke_void_obj(
    self.0,
    input.as_jobject(),
  )
}

///|
let m_message_digest_spi__engine_update_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"engineUpdate", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineUpdate(byte[],%20int,%20int)>
pub fn MessageDigestSpi::engine_update_array_byte_int_int(
  self : MessageDigestSpi,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit {
  m_message_digest_spi__engine_update_array_byte_int_int.invoke_void_obj_i32_i32(
    self.0,
    arg0.as_jobject(),
    arg1,
    arg2,
  )
}

///|
let m_message_digest_spi__engine_update_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"engineUpdate", b"(B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineUpdate(byte)>
pub fn MessageDigestSpi::engine_update_byte(
  self : MessageDigestSpi,
  arg0 : Byte,
) -> Unit {
  let args = m_message_digest_spi__engine_update_byte.borrow_args(1)
  args.set_byte(0, arg0)
  m_message_digest_spi__engine_update_byte.invoke_void(self.0, args)
  m_message_digest_spi__engine_update_byte.release_args()
}

///|
let m_message_digest_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigestSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#MessageDigestSpi()>
pub fn MessageDigestSpi::new() -> MessageDigestSpi {
  let made = m_message_digest_spi__new.invoke_new_0()
  match made {
    Some(obj) => MessageDigestSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessageDigestSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageDigestSpi::cast(
  obj : T,
) -> MessageDigestSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
