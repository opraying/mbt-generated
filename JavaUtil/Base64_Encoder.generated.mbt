///|
/// This class implements an encoder for encoding byte data using the Base64 encoding scheme as specified in RFC 4648 and RFC 2045.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Encoder>
/// java: java.util.Base64$Encoder
pub struct Base64_Encoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Base64_Encoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Base64_Encoder with fn from_jobject(obj) {
  Base64_Encoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Base64_Encoder with fn static_class_name() {
  Some(b"java/util/Base64$Encoder")
}

///|
pub impl Eq for Base64_Encoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Base64_Encoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Base64_Encoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Base64_Encoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Base64_Encoder with Eq::{equal, not_equal}

///|
pub extend Base64_Encoder with Hash::{hash_combine, hash}

///|
pub extend Base64_Encoder with Show::{output, to_string}

///|
pub impl @debug.Debug for Base64_Encoder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Base64_Encoder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Base64_Encoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBase64_Encoder {
  fn as_base64_encoder(Self) -> Base64_Encoder
}

///|
pub impl IsBase64_Encoder for Base64_Encoder with fn as_base64_encoder(self) {
  self
}

///|
pub extend Base64_Encoder with IsBase64_Encoder::{as_base64_encoder}

///|
pub impl @JavaLang.IsObject for Base64_Encoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Base64_Encoder with @JavaLang.IsObject::{as_object}

///|
let m_base64_encoder__encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Encoder", b"encode", b"(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Encodes all remaining bytes from the specified byte buffer into a newly-allocated ByteBuffer using the `Base64` encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Encoder#encode(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] Base64_Encoder::encode(
  self : Base64_Encoder,
  buffer : T,
) -> @JavaNio.ByteBuffer? {
  let value = m_base64_encoder__encode.invoke_obj_obj(
    self.0,
    buffer.as_byte_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_base64_encoder__encode_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Encoder", b"encode", b"([B)[B", false,
)

///|
/// Encodes all bytes from the specified byte array into a newly-allocated byte array using the `Base64` encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Encoder#encode(byte[])>
pub fn Base64_Encoder::encode_array_byte(
  self : Base64_Encoder,
  src : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? {
  let value = m_base64_encoder__encode_array_byte.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64_encoder__encode_array_byte_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Encoder", b"encode", b"([B[B)I", false,
)

///|
/// Encodes all bytes from the specified byte array using the `Base64` encoding scheme, writing the resulting bytes to the given output byte array, starting at offset 0.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Encoder#encode(byte[],%20byte[])>
pub fn Base64_Encoder::encode_array_byte_array_byte(
  self : Base64_Encoder,
  src : @JniRuntime.JByteArray,
  dst : @JniRuntime.JByteArray,
) -> Int32 {
  let args = m_base64_encoder__encode_array_byte_array_byte.borrow_args(2)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  let value = m_base64_encoder__encode_array_byte_array_byte.invoke_i32(
    self.0,
    args,
  )
  m_base64_encoder__encode_array_byte_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base64_encoder__encode_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Encoder", b"encodeToString", b"([B)Ljava/lang/String;", false,
)

///|
/// Encodes the specified byte array into a String using the `Base64` encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Encoder#encodeToString(byte[])>
pub fn Base64_Encoder::encode_to_string(
  self : Base64_Encoder,
  src : @JniRuntime.JByteArray,
) -> String? {
  let value = m_base64_encoder__encode_to_string.invoke_string_obj(
    self.0,
    src.as_jobject(),
  )
  value
}

///|
let m_base64_encoder__without_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Encoder", b"withoutPadding", b"()Ljava/util/Base64$Encoder;",
  false,
)

///|
/// Returns an encoder instance that encodes equivalently to this one, but without adding any padding character at the end of the encoded byte data.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Encoder#withoutPadding()>
pub fn Base64_Encoder::without_padding(
  self : Base64_Encoder,
) -> Base64_Encoder? {
  let value = m_base64_encoder__without_padding.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Base64_Encoder::from_jobject(obj))
  }
}

///|
let m_base64_encoder__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Encoder", b"wrap", b"(Ljava/io/OutputStream;)Ljava/io/OutputStream;",
  false,
)

///|
/// Wraps an output stream for encoding byte data using the `Base64` encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Encoder#wrap(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] Base64_Encoder::wrap(
  self : Base64_Encoder,
  os : T,
) -> @JavaIo.OutputStream? {
  let value = m_base64_encoder__wrap.invoke_obj_obj(
    self.0,
    os.as_output_stream().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Base64_Encoder::cast(
  obj : T,
) -> Base64_Encoder? {
  @JniRuntime.cast(obj.as_jobject())
}
