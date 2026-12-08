///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest>
/// java: java.security.MessageDigest
pub struct MessageDigest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageDigest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageDigest with fn from_jobject(obj) {
  MessageDigest(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageDigest with fn static_class_name() {
  Some(b"java/security/MessageDigest")
}

///|
pub impl Eq for MessageDigest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessageDigest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageDigest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageDigest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageDigest with Eq::{equal, not_equal}

///|
pub extend MessageDigest with Hash::{hash_combine, hash}

///|
pub extend MessageDigest with Show::{output, to_string}

///|
pub impl @debug.Debug for MessageDigest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessageDigest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessageDigest with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessageDigest {
  fn as_message_digest(Self) -> MessageDigest
}

///|
pub impl IsMessageDigest for MessageDigest with fn as_message_digest(self) {
  self
}

///|
pub extend MessageDigest with IsMessageDigest::{as_message_digest}

///|
pub fn MessageDigest::as_object(self : MessageDigest) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsMessageDigestSpi for MessageDigest with fn as_message_digest_spi(
  self,
) {
  MessageDigestSpi::from_jobject(self.0)
}

///|
pub extend MessageDigest with IsMessageDigestSpi::{as_message_digest_spi}

///|
let m_message_digest__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#getAlgorithm()>
pub fn MessageDigest::algorithm(self : MessageDigest) -> String {
  let value = m_message_digest__algorithm.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_message_digest__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#clone()>
pub fn MessageDigest::clone(
  self : MessageDigest,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  let value = m_message_digest__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_message_digest__digest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"digest", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#digest()>
pub fn MessageDigest::digest(self : MessageDigest) -> @JniRuntime.JByteArray {
  let value = m_message_digest__digest.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_message_digest__digest_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"digest", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#digest(byte[])>
pub fn MessageDigest::digest_array_byte(
  self : MessageDigest,
  input : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray {
  let value = m_message_digest__digest_array_byte.invoke_obj_obj(
    self.0,
    input.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_message_digest__digest_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"digest", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#digest(byte[],%20int,%20int)>
pub fn MessageDigest::digest_array_byte_int_int(
  self : MessageDigest,
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_message_digest__digest_array_byte_int_int.borrow_args(3)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  let value = m_message_digest__digest_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_message_digest__digest_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_message_digest__digest_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"getDigestLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#getDigestLength()>
pub fn MessageDigest::digest_length(self : MessageDigest) -> Int32 {
  let value = m_message_digest__digest_length.invoke_i32_0(self.0)
  value
}

///|
let m_message_digest__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"getInstance", b"(Ljava/lang/String;)Ljava/security/MessageDigest;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#getInstance(java.lang.String)>
pub fn MessageDigest::get_instance(
  algorithm : String,
) -> MessageDigest raise @JniRuntime.JniError {
  let args = m_message_digest__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_message_digest__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_message_digest__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MessageDigest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessageDigest::from_jobject(obj)
  }
}

///|
let m_message_digest__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/MessageDigest;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] MessageDigest::get_instance_provider(
  algorithm : String,
  provider : T,
) -> MessageDigest raise @JniRuntime.JniError {
  let args = m_message_digest__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_message_digest__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_message_digest__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MessageDigest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessageDigest::from_jobject(obj)
  }
}

///|
let m_message_digest__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/MessageDigest;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#getInstance(java.lang.String,%20java.lang.String)>
pub fn MessageDigest::get_instance_string(
  algorithm : String,
  provider : String,
) -> MessageDigest raise @JniRuntime.JniError {
  let args = m_message_digest__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_message_digest__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_message_digest__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MessageDigest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessageDigest::from_jobject(obj)
  }
}

///|
let m_message_digest__is_equal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"isEqual", b"([B[B)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#isEqual(byte[],%20byte[])>
pub fn MessageDigest::is_equal(
  digesta : @JniRuntime.JByteArray?,
  digestb : @JniRuntime.JByteArray?,
) -> Bool {
  let args = m_message_digest__is_equal.borrow_args(2)
  let held0 = match digesta {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match digestb {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_message_digest__is_equal.invoke_static_bool(args)
  m_message_digest__is_equal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_message_digest__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#MessageDigest(java.lang.String)>
pub fn MessageDigest::new(algorithm : String) -> MessageDigest {
  let args = m_message_digest__new.borrow_args(1)
  args.set_string(0, algorithm)
  let made = m_message_digest__new.invoke_new(args)
  args.drop_locals()
  m_message_digest__new.release_args()
  match made {
    Some(obj) => MessageDigest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessageDigest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_digest__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"getProvider", b"()Ljava/security/Provider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#getProvider()>
pub fn MessageDigest::provider(self : MessageDigest) -> Provider {
  let value = m_message_digest__provider.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Provider::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Provider::from_jobject(obj)
  }
}

///|
let m_message_digest__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#reset()>
pub fn MessageDigest::reset(self : MessageDigest) -> Unit {
  m_message_digest__reset.invoke_void_0(self.0)
}

///|
let m_message_digest__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#toString()>
pub fn MessageDigest::to_string_(self : MessageDigest) -> String {
  let value = m_message_digest__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_message_digest__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"update", b"(Ljava/nio/ByteBuffer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#update(java.nio.ByteBuffer)>
pub fn MessageDigest::update(
  self : MessageDigest,
  input : @JniRuntime.JObject,
) -> Unit {
  m_message_digest__update.invoke_void_obj(self.0, input.as_jobject())
}

///|
let m_message_digest__update_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"update", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#update(byte[])>
pub fn MessageDigest::update_array_byte(
  self : MessageDigest,
  input : @JniRuntime.JByteArray,
) -> Unit {
  m_message_digest__update_array_byte.invoke_void_obj(
    self.0,
    input.as_jobject(),
  )
}

///|
let m_message_digest__update_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"update", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#update(byte[],%20int,%20int)>
pub fn MessageDigest::update_array_byte_int_int(
  self : MessageDigest,
  input : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Unit {
  m_message_digest__update_array_byte_int_int.invoke_void_obj_i32_i32(
    self.0,
    input.as_jobject(),
    offset,
    len,
  )
}

///|
let m_message_digest__update_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/MessageDigest", b"update", b"(B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigest#update(byte)>
pub fn MessageDigest::update_byte(self : MessageDigest, input : Byte) -> Unit {
  let args = m_message_digest__update_byte.borrow_args(1)
  args.set_byte(0, input)
  m_message_digest__update_byte.invoke_void(self.0, args)
  m_message_digest__update_byte.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageDigest::cast(
  obj : T,
) -> MessageDigest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineGetDigestLength()>
pub fn MessageDigest::engine_get_digest_length(self : MessageDigest) -> Int32 {
  self.as_message_digest_spi().engine_get_digest_length()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineUpdate(byte)>
pub fn MessageDigest::engine_update_byte(
  self : MessageDigest,
  arg0 : Byte,
) -> Unit {
  self.as_message_digest_spi().engine_update_byte(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineUpdate(byte[],%20int,%20int)>
pub fn MessageDigest::engine_update_array_byte_int_int(
  self : MessageDigest,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit {
  self
  .as_message_digest_spi()
  .engine_update_array_byte_int_int(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineUpdate(java.nio.ByteBuffer)>
pub fn MessageDigest::engine_update(
  self : MessageDigest,
  input : @JniRuntime.JObject,
) -> Unit {
  self.as_message_digest_spi().engine_update(input)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineDigest()>
pub fn MessageDigest::engine_digest(
  self : MessageDigest,
) -> @JniRuntime.JByteArray? {
  self.as_message_digest_spi().engine_digest()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineDigest(byte[],%20int,%20int)>
pub fn MessageDigest::engine_digest_array_byte_int_int(
  self : MessageDigest,
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_message_digest_spi()
  .engine_digest_array_byte_int_int(buf, offset, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/MessageDigestSpi#engineReset()>
pub fn MessageDigest::engine_reset(self : MessageDigest) -> Unit {
  self.as_message_digest_spi().engine_reset()
}
