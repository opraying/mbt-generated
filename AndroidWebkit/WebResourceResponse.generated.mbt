///|
/// Encapsulates a resource response.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse>
/// java: android.webkit.WebResourceResponse
pub struct WebResourceResponse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceResponse with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceResponse with fn from_jobject(
  obj,
) {
  WebResourceResponse(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceResponse with fn static_class_name() {
  Some(b"android/webkit/WebResourceResponse")
}

///|
pub impl Eq for WebResourceResponse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceResponse with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceResponse with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceResponse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceResponse with Eq::{equal, not_equal}

///|
pub extend WebResourceResponse with Hash::{hash_combine, hash}

///|
pub extend WebResourceResponse with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceResponse with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebResourceResponse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceResponse with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceResponse {
  fn as_web_resource_response(Self) -> WebResourceResponse
}

///|
pub impl IsWebResourceResponse for WebResourceResponse with fn as_web_resource_response(
  self,
) {
  self
}

///|
pub extend WebResourceResponse with IsWebResourceResponse::{
  as_web_resource_response,
}

///|
pub impl @JavaLang.IsObject for WebResourceResponse with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebResourceResponse with @JavaLang.IsObject::{as_object}

///|
let m_web_resource_response__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"getData", b"()Ljava/io/InputStream;",
  false,
)

///|
/// Gets the input stream that provides the resource response's data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#getData()>
pub fn WebResourceResponse::data(
  self : WebResourceResponse,
) -> @JavaIo.InputStream? {
  let value = m_web_resource_response__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_web_resource_response__encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"getEncoding", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the resource response's encoding.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#getEncoding()>
pub fn WebResourceResponse::encoding(self : WebResourceResponse) -> String? {
  let value = m_web_resource_response__encoding.invoke_string_0(self.0)
  value
}

///|
let m_web_resource_response__mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"getMimeType", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the resource response's MIME type.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#getMimeType()>
pub fn WebResourceResponse::mime_type(self : WebResourceResponse) -> String? {
  let value = m_web_resource_response__mime_type.invoke_string_0(self.0)
  value
}

///|
let m_web_resource_response__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V",
  false,
)

///|
/// Constructs a resource response with the given MIME type, character encoding, and input stream.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#WebResourceResponse(java.lang.String,%20java.lang.String,%20java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] WebResourceResponse::new(
  mime_type : String,
  encoding : String,
  data : T,
) -> WebResourceResponse {
  let args = m_web_resource_response__new.borrow_args(3)
  args.set_string(0, mime_type)
  args.set_string(1, encoding)
  let held2 = data.as_input_stream().as_jobject()
  args.set_obj(2, held2)
  let made = m_web_resource_response__new.invoke_new(args)
  args.drop_locals()
  m_web_resource_response__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WebResourceResponse::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebResourceResponse::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_resource_response__new_int_string_map_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V",
  false,
)

///|
/// Constructs a resource response with the given parameters.
/// signature: (Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Ljava/io/InputStream;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#WebResourceResponse(java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.util.Map,%20java.io.InputStream)>
pub fn[T4 : @JavaUtil.IsMap, T5 : @JavaIo.IsInputStream] WebResourceResponse::new_int_string_map_input_stream(
  mime_type : String,
  encoding : String,
  status_code : Int32,
  reason_phrase : String,
  response_headers : T4,
  data : T5,
) -> WebResourceResponse {
  let args = m_web_resource_response__new_int_string_map_input_stream.borrow_args(
    6,
  )
  args.set_string(0, mime_type)
  args.set_string(1, encoding)
  args.set_i32(2, status_code)
  args.set_string(3, reason_phrase)
  let held4 = response_headers.as_map().as_jobject()
  args.set_obj(4, held4)
  let held5 = data.as_input_stream().as_jobject()
  args.set_obj(5, held5)
  let made = m_web_resource_response__new_int_string_map_input_stream.invoke_new(
    args,
  )
  args.drop_locals()
  m_web_resource_response__new_int_string_map_input_stream.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => WebResourceResponse::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebResourceResponse::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_resource_response__reason_phrase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"getReasonPhrase", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the description of the resource response's status code.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#getReasonPhrase()>
pub fn WebResourceResponse::reason_phrase(
  self : WebResourceResponse,
) -> String? {
  let value = m_web_resource_response__reason_phrase.invoke_string_0(self.0)
  value
}

///|
let m_web_resource_response__response_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"getResponseHeaders", b"()Ljava/util/Map;",
  false,
)

///|
/// Gets the headers for the resource response.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#getResponseHeaders()>
pub fn WebResourceResponse::response_headers(
  self : WebResourceResponse,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString]? {
  let value = m_web_resource_response__response_headers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_web_resource_response__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"setData", b"(Ljava/io/InputStream;)V",
  false,
)

///|
/// Sets the input stream that provides the resource response's data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#setData(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] WebResourceResponse::set_data(
  self : WebResourceResponse,
  data : T,
) -> Unit {
  m_web_resource_response__set_data.invoke_void_obj(
    self.0,
    data.as_input_stream().as_jobject(),
  )
}

///|
let m_web_resource_response__set_encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"setEncoding", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the resource response's encoding, for example &quot;UTF-8&quot;.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#setEncoding(java.lang.String)>
pub fn WebResourceResponse::set_encoding(
  self : WebResourceResponse,
  encoding : String,
) -> Unit {
  let args = m_web_resource_response__set_encoding.borrow_args(1)
  args.set_string(0, encoding)
  m_web_resource_response__set_encoding.invoke_void(self.0, args)
  args.drop_locals()
  m_web_resource_response__set_encoding.release_args()
}

///|
let m_web_resource_response__set_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"setMimeType", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the resource response's MIME type, for example &quot;text/html&quot;.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#setMimeType(java.lang.String)>
pub fn WebResourceResponse::set_mime_type(
  self : WebResourceResponse,
  mime_type : String,
) -> Unit {
  let args = m_web_resource_response__set_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  m_web_resource_response__set_mime_type.invoke_void(self.0, args)
  args.drop_locals()
  m_web_resource_response__set_mime_type.release_args()
}

///|
let m_web_resource_response__set_response_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"setResponseHeaders", b"(Ljava/util/Map;)V",
  false,
)

///|
/// Sets the headers for the resource response.
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#setResponseHeaders(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] WebResourceResponse::set_response_headers(
  self : WebResourceResponse,
  headers : T,
) -> Unit {
  m_web_resource_response__set_response_headers.invoke_void_obj(
    self.0,
    headers.as_map().as_jobject(),
  )
}

///|
let m_web_resource_response__set_status_code_and_reason_phrase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"setStatusCodeAndReasonPhrase", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Sets the resource response's status code and reason phrase.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#setStatusCodeAndReasonPhrase(int,%20java.lang.String)>
pub fn WebResourceResponse::set_status_code_and_reason_phrase(
  self : WebResourceResponse,
  status_code : Int32,
  reason_phrase : String,
) -> Unit {
  let args = m_web_resource_response__set_status_code_and_reason_phrase.borrow_args(
    2,
  )
  args.set_i32(0, status_code)
  args.set_string(1, reason_phrase)
  m_web_resource_response__set_status_code_and_reason_phrase.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_resource_response__set_status_code_and_reason_phrase.release_args()
}

///|
let m_web_resource_response__status_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceResponse", b"getStatusCode", b"()I", false,
)

///|
/// Gets the resource response's status code.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceResponse#getStatusCode()>
pub fn WebResourceResponse::status_code(self : WebResourceResponse) -> Int32 {
  let value = m_web_resource_response__status_code.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebResourceResponse::cast(
  obj : T,
) -> WebResourceResponse? {
  @JniRuntime.cast(obj.as_jobject())
}
