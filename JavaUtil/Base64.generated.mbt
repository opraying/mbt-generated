///|
/// This class consists exclusively of static methods for obtaining encoders and decoders for the Base64 encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64>
/// java: java.util.Base64
pub struct Base64(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Base64 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Base64 with fn from_jobject(obj) {
  Base64(obj)
}

///|
pub impl @JniRuntime.JavaObject for Base64 with fn static_class_name() {
  Some(b"java/util/Base64")
}

///|
pub impl Eq for Base64 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Base64 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Base64 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Base64 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Base64 with Eq::{equal, not_equal}

///|
pub extend Base64 with Hash::{hash_combine, hash}

///|
pub extend Base64 with Show::{output, to_string}

///|
pub impl @debug.Debug for Base64 with fn to_repr(self) {
  @debug.Repr::opaque_("Base64", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Base64 with @debug.Debug::{to_repr}

///|
pub(open) trait IsBase64 {
  fn as_base64(Self) -> Base64
}

///|
pub impl IsBase64 for Base64 with fn as_base64(self) {
  self
}

///|
pub extend Base64 with IsBase64::{as_base64}

///|
pub impl @JavaLang.IsObject for Base64 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Base64 with @JavaLang.IsObject::{as_object}

///|
let m_base64__decoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64", b"getDecoder", b"()Ljava/util/Base64$Decoder;", true,
)

///|
/// Returns a `Decoder` that decodes using the Basic type base64 encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64#getDecoder()>
pub fn Base64::decoder() -> Base64_Decoder? {
  let value = m_base64__decoder.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Base64_Decoder::from_jobject(obj))
  }
}

///|
let m_base64__encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64", b"getEncoder", b"()Ljava/util/Base64$Encoder;", true,
)

///|
/// Returns a `Encoder` that encodes using the Basic type base64 encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64#getEncoder()>
pub fn Base64::encoder() -> Base64_Encoder? {
  let value = m_base64__encoder.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Base64_Encoder::from_jobject(obj))
  }
}

///|
let m_base64__get_mime_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64", b"getMimeEncoder", b"(I[B)Ljava/util/Base64$Encoder;", true,
)

///|
/// Returns a `Encoder` that encodes using the MIME type base64 encoding scheme with specified line length and line separators.
/// Docs: <https://developer.android.com/reference/java/util/Base64#getMimeEncoder(int,%20byte[])>
pub fn Base64::get_mime_encoder(
  line_length : Int32,
  line_separator : @JniRuntime.JByteArray,
) -> Base64_Encoder? {
  let args = m_base64__get_mime_encoder.borrow_args(2)
  args.set_i32(0, line_length)
  let held1 = line_separator.as_jobject()
  args.set_obj(1, held1)
  let value = m_base64__get_mime_encoder.invoke_static_obj(args)
  m_base64__get_mime_encoder.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Base64_Encoder::from_jobject(obj))
  }
}

///|
let m_base64__mime_decoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64", b"getMimeDecoder", b"()Ljava/util/Base64$Decoder;", true,
)

///|
/// Returns a `Decoder` that decodes using the MIME type base64 decoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64#getMimeDecoder()>
pub fn Base64::mime_decoder() -> Base64_Decoder? {
  let value = m_base64__mime_decoder.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Base64_Decoder::from_jobject(obj))
  }
}

///|
let m_base64__mime_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64", b"getMimeEncoder", b"()Ljava/util/Base64$Encoder;", true,
)

///|
/// Returns a `Encoder` that encodes using the MIME type base64 encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64#getMimeEncoder()>
pub fn Base64::mime_encoder() -> Base64_Encoder? {
  let value = m_base64__mime_encoder.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Base64_Encoder::from_jobject(obj))
  }
}

///|
let m_base64__url_decoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64", b"getUrlDecoder", b"()Ljava/util/Base64$Decoder;", true,
)

///|
/// Returns a `Decoder` that decodes using the URL and Filename safe type base64 encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64#getUrlDecoder()>
pub fn Base64::url_decoder() -> Base64_Decoder? {
  let value = m_base64__url_decoder.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Base64_Decoder::from_jobject(obj))
  }
}

///|
let m_base64__url_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Base64", b"getUrlEncoder", b"()Ljava/util/Base64$Encoder;", true,
)

///|
/// Returns a `Encoder` that encodes using the URL and Filename safe type base64 encoding scheme.
/// Docs: <https://developer.android.com/reference/java/util/Base64#getUrlEncoder()>
pub fn Base64::url_encoder() -> Base64_Encoder? {
  let value = m_base64__url_encoder.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Base64_Encoder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Base64::cast(obj : T) -> Base64? {
  @JniRuntime.cast(obj.as_jobject())
}
