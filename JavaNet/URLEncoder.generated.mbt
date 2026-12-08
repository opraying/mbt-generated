///|
/// Docs: <https://developer.android.com/reference/java/net/URLEncoder>
/// java: java.net.URLEncoder
pub struct URLEncoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLEncoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLEncoder with fn from_jobject(obj) {
  URLEncoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLEncoder with fn static_class_name() {
  Some(b"java/net/URLEncoder")
}

///|
pub impl Eq for URLEncoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLEncoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLEncoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLEncoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLEncoder with Eq::{equal, not_equal}

///|
pub extend URLEncoder with Hash::{hash_combine, hash}

///|
pub extend URLEncoder with Show::{output, to_string}

///|
pub impl @debug.Debug for URLEncoder with fn to_repr(self) {
  @debug.Repr::opaque_("URLEncoder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend URLEncoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLEncoder {
  fn as_url_encoder(Self) -> URLEncoder
}

///|
pub impl IsURLEncoder for URLEncoder with fn as_url_encoder(self) {
  self
}

///|
pub extend URLEncoder with IsURLEncoder::{as_url_encoder}

///|
pub impl @JavaLang.IsObject for URLEncoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLEncoder with @JavaLang.IsObject::{as_object}

///|
let m_url_encoder__encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLEncoder", b"encode", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLEncoder#encode(java.lang.String)>
pub fn URLEncoder::encode(s : String) -> String? {
  let args = m_url_encoder__encode.borrow_args(1)
  args.set_string(0, s)
  let value = m_url_encoder__encode.invoke_static_string(args)
  args.drop_locals()
  m_url_encoder__encode.release_args()
  value
}

///|
let m_url_encoder__encode_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLEncoder", b"encode", b"(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/URLEncoder#encode(java.lang.String,%20java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] URLEncoder::encode_charset(
  s : String,
  charset : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_url_encoder__encode_charset.borrow_args(2)
  args.set_string(0, s)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let value = m_url_encoder__encode_charset.invoke_static_string(args)
  args.drop_locals()
  m_url_encoder__encode_charset.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn URLEncoder::encode_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_url_encoder__encode_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLEncoder", b"encode", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLEncoder#encode(java.lang.String,%20java.lang.String)>
pub fn URLEncoder::encode_string(
  s : String,
  enc : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_url_encoder__encode_string.borrow_args(2)
  args.set_string(0, s)
  args.set_string(1, enc)
  let value = m_url_encoder__encode_string.invoke_static_string(args)
  args.drop_locals()
  m_url_encoder__encode_string.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] URLEncoder::cast(obj : T) -> URLEncoder? {
  @JniRuntime.cast(obj.as_jobject())
}
