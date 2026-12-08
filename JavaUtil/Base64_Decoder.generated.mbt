///|
/// This class implements a decoder for decoding byte data using the Base64 encoding scheme as specified in RFC 4648 and RFC 2045.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Decoder>
/// java: java.util.Base64$Decoder
pub struct Base64_Decoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Base64_Decoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Base64_Decoder with fn from_jobject(obj) {
  Base64_Decoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Base64_Decoder with fn static_class_name() {
  Some(b"java/util/Base64$Decoder")
}

///|
pub impl Eq for Base64_Decoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Base64_Decoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Base64_Decoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Base64_Decoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Base64_Decoder with Eq::{equal, not_equal}

///|
pub extend Base64_Decoder with Hash::{hash_combine, hash}

///|
pub extend Base64_Decoder with Show::{output, to_string}

///|
pub impl @debug.Debug for Base64_Decoder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Base64_Decoder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Base64_Decoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBase64_Decoder {
  fn as_base64_decoder(Self) -> Base64_Decoder
}

///|
pub impl IsBase64_Decoder for Base64_Decoder with fn as_base64_decoder(self) {
  self
}

///|
pub extend Base64_Decoder with IsBase64_Decoder::{as_base64_decoder}

///|
pub impl @JavaLang.IsObject for Base64_Decoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Base64_Decoder with @JavaLang.IsObject::{as_object}

///|
let m_base64_decoder__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Decoder", b"decode", b"(Ljava/lang/String;)[B", false,
)

///|
/// Decodes a Base64 encoded String into a newly-allocated byte array using the `Base64` encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Decoder#decode(java.lang.String)>
pub fn Base64_Decoder::decode(
  self : Base64_Decoder,
  src : String,
) -> @JniRuntime.JByteArray? {
  let args = m_base64_decoder__decode.borrow_args(1)
  args.set_string(0, src)
  let value = m_base64_decoder__decode.invoke_obj(self.0, args)
  args.drop_locals()
  m_base64_decoder__decode.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64_decoder__decode_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Decoder", b"decode", b"([B)[B", false,
)

///|
/// Decodes all bytes from the input byte array using the `Base64` encoding scheme, writing the results into a newly-allocated output byte array.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Decoder#decode(byte[])>
pub fn Base64_Decoder::decode_array_byte(
  self : Base64_Decoder,
  src : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? {
  let value = m_base64_decoder__decode_array_byte.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64_decoder__decode_array_byte_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Decoder", b"decode", b"([B[B)I", false,
)

///|
/// Decodes all bytes from the input byte array using the `Base64` encoding scheme, writing the results into the given output byte array, starting at offset 0.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Decoder#decode(byte[],%20byte[])>
pub fn Base64_Decoder::decode_array_byte_array_byte(
  self : Base64_Decoder,
  src : @JniRuntime.JByteArray,
  dst : @JniRuntime.JByteArray,
) -> Int32 {
  let args = m_base64_decoder__decode_array_byte_array_byte.borrow_args(2)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  let value = m_base64_decoder__decode_array_byte_array_byte.invoke_i32(
    self.0,
    args,
  )
  m_base64_decoder__decode_array_byte_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base64_decoder__decode_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Decoder", b"decode", b"(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Decodes all bytes from the input byte buffer using the `Base64` encoding scheme, writing the results into a newly-allocated ByteBuffer.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Decoder#decode(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] Base64_Decoder::decode_byte_buffer(
  self : Base64_Decoder,
  buffer : T,
) -> @JavaNio.ByteBuffer? {
  let value = m_base64_decoder__decode_byte_buffer.invoke_obj_obj(
    self.0,
    buffer.as_byte_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_base64_decoder__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64$Decoder", b"wrap", b"(Ljava/io/InputStream;)Ljava/io/InputStream;",
  false,
)

///|
/// Returns an input stream for decoding `Base64` encoded byte stream.
/// Docs: <https://developer.android.com/reference/java/util/Base64.Decoder#wrap(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Base64_Decoder::wrap(
  self : Base64_Decoder,
  is_ : T,
) -> @JavaIo.InputStream? {
  let value = m_base64_decoder__wrap.invoke_obj_obj(
    self.0,
    is_.as_input_stream().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Base64_Decoder::cast(
  obj : T,
) -> Base64_Decoder? {
  @JniRuntime.cast(obj.as_jobject())
}
