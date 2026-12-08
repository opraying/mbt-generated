///|
/// Docs: <https://developer.android.com/reference/java/net/URLDecoder>
/// java: java.net.URLDecoder
pub struct URLDecoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLDecoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLDecoder with fn from_jobject(obj) {
  URLDecoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLDecoder with fn static_class_name() {
  Some(b"java/net/URLDecoder")
}

///|
pub impl Eq for URLDecoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLDecoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLDecoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLDecoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLDecoder with Eq::{equal, not_equal}

///|
pub extend URLDecoder with Hash::{hash_combine, hash}

///|
pub extend URLDecoder with Show::{output, to_string}

///|
pub impl @debug.Debug for URLDecoder with fn to_repr(self) {
  @debug.Repr::opaque_("URLDecoder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend URLDecoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLDecoder {
  fn as_url_decoder(Self) -> URLDecoder
}

///|
pub impl IsURLDecoder for URLDecoder with fn as_url_decoder(self) {
  self
}

///|
pub extend URLDecoder with IsURLDecoder::{as_url_decoder}

///|
pub impl @JavaLang.IsObject for URLDecoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLDecoder with @JavaLang.IsObject::{as_object}

///|
let m_url_decoder__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLDecoder", b"decode", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLDecoder#decode(java.lang.String)>
pub fn URLDecoder::decode(s : String) -> String? {
  let args = m_url_decoder__decode.borrow_args(1)
  args.set_string(0, s)
  let value = m_url_decoder__decode.invoke_static_string(args)
  args.drop_locals()
  m_url_decoder__decode.release_args()
  value
}

///|
let m_url_decoder__decode_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLDecoder", b"decode", b"(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/URLDecoder#decode(java.lang.String,%20java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] URLDecoder::decode_charset(
  s : String,
  charset : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_url_decoder__decode_charset.borrow_args(2)
  args.set_string(0, s)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let value = m_url_decoder__decode_charset.invoke_static_string(args)
  args.drop_locals()
  m_url_decoder__decode_charset.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn URLDecoder::decode_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_url_decoder__decode_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLDecoder", b"decode", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLDecoder#decode(java.lang.String,%20java.lang.String)>
pub fn URLDecoder::decode_string(
  s : String,
  enc : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_url_decoder__decode_string.borrow_args(2)
  args.set_string(0, s)
  args.set_string(1, enc)
  let value = m_url_decoder__decode_string.invoke_static_string(args)
  args.drop_locals()
  m_url_decoder__decode_string.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_url_decoder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLDecoder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLDecoder#URLDecoder()>
pub fn URLDecoder::new() -> URLDecoder {
  let made = m_url_decoder__new.invoke_new_0()
  match made {
    Some(obj) => URLDecoder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLDecoder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] URLDecoder::cast(obj : T) -> URLDecoder? {
  @JniRuntime.cast(obj.as_jobject())
}
