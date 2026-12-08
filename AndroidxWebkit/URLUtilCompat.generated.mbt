///|
/// Compatibility versions of methods in `android.webkit.URLUtil`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/URLUtilCompat>
/// java: androidx.webkit.URLUtilCompat
pub struct URLUtilCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLUtilCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLUtilCompat with fn from_jobject(obj) {
  URLUtilCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLUtilCompat with fn static_class_name() {
  Some(b"androidx/webkit/URLUtilCompat")
}

///|
pub impl Eq for URLUtilCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLUtilCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLUtilCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLUtilCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLUtilCompat with Eq::{equal, not_equal}

///|
pub extend URLUtilCompat with Hash::{hash_combine, hash}

///|
pub extend URLUtilCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for URLUtilCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "URLUtilCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend URLUtilCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLUtilCompat {
  fn as_url_util_compat(Self) -> URLUtilCompat
}

///|
pub impl IsURLUtilCompat for URLUtilCompat with fn as_url_util_compat(self) {
  self
}

///|
pub extend URLUtilCompat with IsURLUtilCompat::{as_url_util_compat}

///|
pub impl @JavaLang.IsObject for URLUtilCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLUtilCompat with @JavaLang.IsObject::{as_object}

///|
let m_url_util_compat__get_filename_from_content_disposition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/URLUtilCompat", b"getFilenameFromContentDisposition", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Extract filename from a `Content-Disposition` header value.
/// Docs: <https://developer.android.com/reference/androidx/webkit/URLUtilCompat#getFilenameFromContentDisposition(java.lang.String)>
pub fn URLUtilCompat::get_filename_from_content_disposition(
  content_disposition : String,
) -> String? {
  let args = m_url_util_compat__get_filename_from_content_disposition.borrow_args(
    1,
  )
  args.set_string(0, content_disposition)
  let value = m_url_util_compat__get_filename_from_content_disposition.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_url_util_compat__get_filename_from_content_disposition.release_args()
  value
}

///|
let m_url_util_compat__guess_file_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/URLUtilCompat", b"guessFileName", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Guesses canonical filename that a download would have, using the URL and contentDisposition.
/// Docs: <https://developer.android.com/reference/androidx/webkit/URLUtilCompat#guessFileName(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URLUtilCompat::guess_file_name(
  url : String,
  content_disposition : String?,
  mime_type : String?,
) -> String {
  let args = m_url_util_compat__guess_file_name.borrow_args(3)
  args.set_string(0, url)
  args.set_string_opt(1, content_disposition)
  args.set_string_opt(2, mime_type)
  let value = m_url_util_compat__guess_file_name.invoke_static_string(args)
  args.drop_locals()
  m_url_util_compat__guess_file_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] URLUtilCompat::cast(
  obj : T,
) -> URLUtilCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
