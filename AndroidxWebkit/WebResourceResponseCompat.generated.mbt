///|
/// Compatibility version of `WebResourceResponse`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat>
/// java: androidx.webkit.WebResourceResponseCompat
pub struct WebResourceResponseCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceResponseCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceResponseCompat with fn from_jobject(
  obj,
) {
  WebResourceResponseCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceResponseCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebResourceResponseCompat")
}

///|
pub impl Eq for WebResourceResponseCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceResponseCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceResponseCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceResponseCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceResponseCompat with Eq::{equal, not_equal}

///|
pub extend WebResourceResponseCompat with Hash::{hash_combine, hash}

///|
pub extend WebResourceResponseCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceResponseCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebResourceResponseCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceResponseCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceResponseCompat {
  fn as_web_resource_response_compat(Self) -> WebResourceResponseCompat
}

///|
pub impl IsWebResourceResponseCompat for WebResourceResponseCompat with fn as_web_resource_response_compat(
  self,
) {
  self
}

///|
pub extend WebResourceResponseCompat with IsWebResourceResponseCompat::{
  as_web_resource_response_compat,
}

///|
pub impl @JavaLang.IsObject for WebResourceResponseCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebResourceResponseCompat with @JavaLang.IsObject::{as_object}

///|
let m_web_resource_response_compat__cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"getCookies", b"()Ljava/util/List;",
  false,
)

///|
/// Get the list of cookies set by `#setCookies(List)` or an empty list.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#getCookies()>
pub fn WebResourceResponseCompat::cookies(
  self : WebResourceResponseCompat,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_web_resource_response_compat__cookies.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_web_resource_response_compat__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"getData", b"()Ljava/io/InputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#getData()>
pub fn WebResourceResponseCompat::data(
  self : WebResourceResponseCompat,
) -> @JavaIo.InputStream? {
  let value = m_web_resource_response_compat__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_web_resource_response_compat__encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"getEncoding", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#getEncoding()>
pub fn WebResourceResponseCompat::encoding(
  self : WebResourceResponseCompat,
) -> String? {
  let value = m_web_resource_response_compat__encoding.invoke_string_0(self.0)
  value
}

///|
let m_web_resource_response_compat__mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"getMimeType", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#getMimeType()>
pub fn WebResourceResponseCompat::mime_type(
  self : WebResourceResponseCompat,
) -> String {
  let value = m_web_resource_response_compat__mime_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_web_resource_response_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V",
  false,
)

///|
/// Constructor matching `WebResourceResponse#WebResourceResponse(String, String, InputStream)`
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#WebResourceResponseCompat(java.lang.String,%20java.lang.String,%20java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] WebResourceResponseCompat::new(
  mime_type : String,
  encoding : String?,
  data : T?,
) -> WebResourceResponseCompat {
  let args = m_web_resource_response_compat__new.borrow_args(3)
  args.set_string(0, mime_type)
  args.set_string_opt(1, encoding)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_web_resource_response_compat__new.invoke_new(args)
  args.drop_locals()
  m_web_resource_response_compat__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WebResourceResponseCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebResourceResponseCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_resource_response_compat__new_int_string_map_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V",
  false,
)

///|
/// Constructor matching `WebResourceResponse#WebResourceResponse(String, String, int, String, Map, InputStream)`
/// signature: (Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Ljava/io/InputStream;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#WebResourceResponseCompat(java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.util.Map,%20java.io.InputStream)>
pub fn[T4 : @JavaUtil.IsMap, T5 : @JavaIo.IsInputStream] WebResourceResponseCompat::new_int_string_map_input_stream(
  mime_type : String,
  encoding : String?,
  status_code : Int32,
  reason_phrase : String,
  response_headers : T4?,
  data : T5?,
) -> WebResourceResponseCompat {
  let args = m_web_resource_response_compat__new_int_string_map_input_stream.borrow_args(
    6,
  )
  args.set_string(0, mime_type)
  args.set_string_opt(1, encoding)
  args.set_i32(2, status_code)
  args.set_string(3, reason_phrase)
  let held4 = match response_headers {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  args.set_obj(5, held5)
  let made = m_web_resource_response_compat__new_int_string_map_input_stream.invoke_new(
    args,
  )
  args.drop_locals()
  m_web_resource_response_compat__new_int_string_map_input_stream.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => WebResourceResponseCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebResourceResponseCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_resource_response_compat__reason_phrase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"getReasonPhrase", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#getReasonPhrase()>
pub fn WebResourceResponseCompat::reason_phrase(
  self : WebResourceResponseCompat,
) -> String? {
  let value = m_web_resource_response_compat__reason_phrase.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_web_resource_response_compat__response_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"getResponseHeaders", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#getResponseHeaders()>
pub fn WebResourceResponseCompat::response_headers(
  self : WebResourceResponseCompat,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString] {
  let value = m_web_resource_response_compat__response_headers.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_web_resource_response_compat__set_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"setCookies", b"(Ljava/util/List;)V",
  false,
)

///|
/// Set the list of `Set-Cookie` header values applicable to this response.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#setCookies(java.util.List)>
pub fn[T : @JavaUtil.IsList] WebResourceResponseCompat::set_cookies(
  self : WebResourceResponseCompat,
  cookies : T,
) -> Unit {
  m_web_resource_response_compat__set_cookies.invoke_void_obj(
    self.0,
    cookies.as_list().as_jobject(),
  )
}

///|
let m_web_resource_response_compat__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"setData", b"(Ljava/io/InputStream;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#setData(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] WebResourceResponseCompat::set_data(
  self : WebResourceResponseCompat,
  data : T?,
) -> Unit {
  let held0 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  m_web_resource_response_compat__set_data.invoke_void_obj(self.0, held0)
}

///|
let m_web_resource_response_compat__set_encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"setEncoding", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#setEncoding(java.lang.String)>
pub fn WebResourceResponseCompat::set_encoding(
  self : WebResourceResponseCompat,
  encoding : String?,
) -> Unit {
  let args = m_web_resource_response_compat__set_encoding.borrow_args(1)
  args.set_string_opt(0, encoding)
  m_web_resource_response_compat__set_encoding.invoke_void(self.0, args)
  args.drop_locals()
  m_web_resource_response_compat__set_encoding.release_args()
}

///|
let m_web_resource_response_compat__set_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"setMimeType", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#setMimeType(java.lang.String)>
pub fn WebResourceResponseCompat::set_mime_type(
  self : WebResourceResponseCompat,
  mime_type : String,
) -> Unit {
  let args = m_web_resource_response_compat__set_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  m_web_resource_response_compat__set_mime_type.invoke_void(self.0, args)
  args.drop_locals()
  m_web_resource_response_compat__set_mime_type.release_args()
}

///|
let m_web_resource_response_compat__set_response_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"setResponseHeaders", b"(Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#setResponseHeaders(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] WebResourceResponseCompat::set_response_headers(
  self : WebResourceResponseCompat,
  headers : T,
) -> Unit {
  m_web_resource_response_compat__set_response_headers.invoke_void_obj(
    self.0,
    headers.as_map().as_jobject(),
  )
}

///|
let m_web_resource_response_compat__set_status_code_and_reason_phrase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"setStatusCodeAndReasonPhrase",
  b"(ILjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#setStatusCodeAndReasonPhrase(int,%20java.lang.String)>
pub fn WebResourceResponseCompat::set_status_code_and_reason_phrase(
  self : WebResourceResponseCompat,
  status_code : Int32,
  reason_phrase : String,
) -> Unit {
  let args = m_web_resource_response_compat__set_status_code_and_reason_phrase.borrow_args(
    2,
  )
  args.set_i32(0, status_code)
  args.set_string(1, reason_phrase)
  m_web_resource_response_compat__set_status_code_and_reason_phrase.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_resource_response_compat__set_status_code_and_reason_phrase.release_args()
}

///|
let m_web_resource_response_compat__status_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"getStatusCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#getStatusCode()>
pub fn WebResourceResponseCompat::status_code(
  self : WebResourceResponseCompat,
) -> Int32 {
  let value = m_web_resource_response_compat__status_code.invoke_i32_0(self.0)
  value
}

///|
let m_web_resource_response_compat__to_web_resource_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"toWebResourceResponse", b"()Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Convert this object to a `WebResourceResponse` that can be used as return value in `android.webkit.WebViewClient#shouldInterceptRequest(WebView, WebResourceRequest)` and `android.webkit.ServiceWorkerClient#shouldIntercep`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#toWebResourceResponse()>
pub fn WebResourceResponseCompat::to_web_resource_response(
  self : WebResourceResponseCompat,
) -> @AndroidWebkit.WebResourceResponse {
  let value = m_web_resource_response_compat__to_web_resource_response.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.WebResourceResponse::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWebkit.WebResourceResponse::from_jobject(obj)
  }
}

///|
let m_web_resource_response_compat__to_web_resource_response_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebResourceResponseCompat", b"toWebResourceResponseCompat", b"(Landroid/webkit/WebResourceResponse;)Landroidx/webkit/WebResourceResponseCompat;",
  true,
)

///|
/// Convert a `WebResourceResponse` to the compat version.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceResponseCompat#toWebResourceResponseCompat(android.webkit.WebResourceResponse)>
pub fn[T : @AndroidWebkit.IsWebResourceResponse] WebResourceResponseCompat::to_web_resource_response_compat(
  response : T,
) -> WebResourceResponseCompat {
  let value = m_web_resource_response_compat__to_web_resource_response_compat.invoke_static_obj_obj(
    response.as_web_resource_response().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WebResourceResponseCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebResourceResponseCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebResourceResponseCompat::cast(
  obj : T,
) -> WebResourceResponseCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
