///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection>
/// java: java.net.URLConnection
pub struct URLConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLConnection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLConnection with fn from_jobject(obj) {
  URLConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLConnection with fn static_class_name() {
  Some(b"java/net/URLConnection")
}

///|
pub impl Eq for URLConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLConnection with Eq::{equal, not_equal}

///|
pub extend URLConnection with Hash::{hash_combine, hash}

///|
pub extend URLConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for URLConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "URLConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend URLConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLConnection {
  fn as_url_connection(Self) -> URLConnection
}

///|
pub impl IsURLConnection for URLConnection with fn as_url_connection(self) {
  self
}

///|
pub extend URLConnection with IsURLConnection::{as_url_connection}

///|
pub impl @JavaLang.IsObject for URLConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLConnection with @JavaLang.IsObject::{as_object}

///|
let f_url_connection__allow_user_interaction : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/URLConnection", b"allowUserInteraction", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#allowUserInteraction>
pub fn URLConnection::get_allow_user_interaction(self : URLConnection) -> Bool {
  f_url_connection__allow_user_interaction.get_bool(self.0)
}

///|
pub fn URLConnection::set_allow_user_interaction_field(
  self : URLConnection,
  value : Bool,
) -> Unit {
  f_url_connection__allow_user_interaction.set_bool(self.0, value)
}

///|
let f_url_connection__connected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/URLConnection", b"connected", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#connected>
pub fn URLConnection::get_connected(self : URLConnection) -> Bool {
  f_url_connection__connected.get_bool(self.0)
}

///|
pub fn URLConnection::set_connected(self : URLConnection, value : Bool) -> Unit {
  f_url_connection__connected.set_bool(self.0, value)
}

///|
let f_url_connection__do_input : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/URLConnection", b"doInput", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#doInput>
pub fn URLConnection::get_do_input(self : URLConnection) -> Bool {
  f_url_connection__do_input.get_bool(self.0)
}

///|
pub fn URLConnection::set_do_input_field(
  self : URLConnection,
  value : Bool,
) -> Unit {
  f_url_connection__do_input.set_bool(self.0, value)
}

///|
let f_url_connection__do_output : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/URLConnection", b"doOutput", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#doOutput>
pub fn URLConnection::get_do_output(self : URLConnection) -> Bool {
  f_url_connection__do_output.get_bool(self.0)
}

///|
pub fn URLConnection::set_do_output_field(
  self : URLConnection,
  value : Bool,
) -> Unit {
  f_url_connection__do_output.set_bool(self.0, value)
}

///|
let f_url_connection__if_modified_since : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/URLConnection", b"ifModifiedSince", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#ifModifiedSince>
pub fn URLConnection::get_if_modified_since(self : URLConnection) -> Int64 {
  f_url_connection__if_modified_since.get_i64(self.0)
}

///|
pub fn URLConnection::set_if_modified_since_field(
  self : URLConnection,
  value : Int64,
) -> Unit {
  f_url_connection__if_modified_since.set_i64(self.0, value)
}

///|
let f_url_connection__url : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/URLConnection", b"url", b"Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#url>
pub fn URLConnection::get_url(self : URLConnection) -> URL? {
  match f_url_connection__url.get_obj(self.0) {
    None => None
    Some(obj) => Some(URL::from_jobject(obj))
  }
}

///|
pub fn URLConnection::set_url(self : URLConnection, value : URL) -> Unit {
  f_url_connection__url.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_url_connection__use_caches : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/URLConnection", b"useCaches", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#useCaches>
pub fn URLConnection::get_use_caches(self : URLConnection) -> Bool {
  f_url_connection__use_caches.get_bool(self.0)
}

///|
pub fn URLConnection::set_use_caches_field(
  self : URLConnection,
  value : Bool,
) -> Unit {
  f_url_connection__use_caches.set_bool(self.0, value)
}

///|
let m_url_connection__add_request_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"addRequestProperty", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#addRequestProperty(java.lang.String,%20java.lang.String)>
pub fn URLConnection::add_request_property(
  self : URLConnection,
  key : String,
  value : String,
) -> Unit {
  let args = m_url_connection__add_request_property.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  m_url_connection__add_request_property.invoke_void(self.0, args)
  args.drop_locals()
  m_url_connection__add_request_property.release_args()
}

///|
let m_url_connection__allow_user_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getAllowUserInteraction", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getAllowUserInteraction()>
pub fn URLConnection::allow_user_interaction(self : URLConnection) -> Bool {
  let value = m_url_connection__allow_user_interaction.invoke_bool_0(self.0)
  value
}

///|
let m_url_connection__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#connect()>
pub fn URLConnection::connect(
  self : URLConnection,
) -> Unit raise @JniRuntime.JniError {
  m_url_connection__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_url_connection__connect_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getConnectTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getConnectTimeout()>
pub fn URLConnection::connect_timeout(self : URLConnection) -> Int32 {
  let value = m_url_connection__connect_timeout.invoke_i32_0(self.0)
  value
}

///|
let m_url_connection__content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getContent", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent()>
pub fn URLConnection::content(
  self : URLConnection,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_url_connection__content.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_url_connection__content_encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getContentEncoding", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentEncoding()>
pub fn URLConnection::content_encoding(self : URLConnection) -> String? {
  let value = m_url_connection__content_encoding.invoke_string_0(self.0)
  value
}

///|
let m_url_connection__content_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getContentLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLength()>
pub fn URLConnection::content_length(self : URLConnection) -> Int32 {
  let value = m_url_connection__content_length.invoke_i32_0(self.0)
  value
}

///|
let m_url_connection__content_length_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getContentLengthLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLengthLong()>
pub fn URLConnection::content_length_long(self : URLConnection) -> Int64 {
  let value = m_url_connection__content_length_long.invoke_i64_0(self.0)
  value
}

///|
let m_url_connection__content_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getContentType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentType()>
pub fn URLConnection::content_type(self : URLConnection) -> String? {
  let value = m_url_connection__content_type.invoke_string_0(self.0)
  value
}

///|
let m_url_connection__date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getDate", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDate()>
pub fn URLConnection::date(self : URLConnection) -> Int64 {
  let value = m_url_connection__date.invoke_i64_0(self.0)
  value
}

///|
let m_url_connection__default_allow_user_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getDefaultAllowUserInteraction", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDefaultAllowUserInteraction()>
pub fn URLConnection::default_allow_user_interaction() -> Bool {
  let value = m_url_connection__default_allow_user_interaction.invoke_static_bool_0()
  value
}

///|
let m_url_connection__default_use_caches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getDefaultUseCaches", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDefaultUseCaches()>
pub fn URLConnection::default_use_caches(self : URLConnection) -> Bool {
  let value = m_url_connection__default_use_caches.invoke_bool_0(self.0)
  value
}

///|
let m_url_connection__do_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getDoInput", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoInput()>
pub fn URLConnection::do_input(self : URLConnection) -> Bool {
  let value = m_url_connection__do_input.invoke_bool_0(self.0)
  value
}

///|
let m_url_connection__do_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getDoOutput", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoOutput()>
pub fn URLConnection::do_output(self : URLConnection) -> Bool {
  let value = m_url_connection__do_output.invoke_bool_0(self.0)
  value
}

///|
let m_url_connection__expiration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getExpiration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getExpiration()>
pub fn URLConnection::expiration(self : URLConnection) -> Int64 {
  let value = m_url_connection__expiration.invoke_i64_0(self.0)
  value
}

///|
let m_url_connection__file_name_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getFileNameMap", b"()Ljava/net/FileNameMap;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getFileNameMap()>
pub fn URLConnection::file_name_map() -> FileNameMap? {
  let value = m_url_connection__file_name_map.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(FileNameMap::from_jobject(obj))
  }
}

///|
let m_url_connection__get_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getContent", b"([Ljava/lang/Class;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent(java.lang.Class[])>
pub fn URLConnection::get_content(
  self : URLConnection,
  classes : @JniRuntime.JObjectArray[@JavaLang.Class[@JniRuntime.JObject]],
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_url_connection__get_content.invoke_obj_obj(
    self.0,
    classes.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_url_connection__get_default_request_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getDefaultRequestProperty", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDefaultRequestProperty(java.lang.String)>
pub fn URLConnection::get_default_request_property(key : String) -> String? {
  let args = m_url_connection__get_default_request_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_url_connection__get_default_request_property.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_url_connection__get_default_request_property.release_args()
  value
}

///|
let m_url_connection__get_header_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getHeaderField", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderField(java.lang.String)>
pub fn URLConnection::get_header_field(
  self : URLConnection,
  name : String,
) -> String? {
  let args = m_url_connection__get_header_field.borrow_args(1)
  args.set_string(0, name)
  let value = m_url_connection__get_header_field.invoke_string(self.0, args)
  args.drop_locals()
  m_url_connection__get_header_field.release_args()
  value
}

///|
let m_url_connection__get_header_field_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getHeaderFieldDate", b"(Ljava/lang/String;J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldDate(java.lang.String,%20long)>
pub fn URLConnection::get_header_field_date(
  self : URLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  let args = m_url_connection__get_header_field_date.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, default_)
  let value = m_url_connection__get_header_field_date.invoke_i64(self.0, args)
  args.drop_locals()
  m_url_connection__get_header_field_date.release_args()
  value
}

///|
let m_url_connection__get_header_field_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getHeaderField", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderField(int)>
pub fn URLConnection::get_header_field_int(
  self : URLConnection,
  n : Int32,
) -> String? {
  let value = m_url_connection__get_header_field_int.invoke_string_i32(
    self.0,
    n,
  )
  value
}

///|
let m_url_connection__get_header_field_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getHeaderFieldInt", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldInt(java.lang.String,%20int)>
pub fn URLConnection::get_header_field_int_int(
  self : URLConnection,
  name : String,
  default_ : Int32,
) -> Int32 {
  let args = m_url_connection__get_header_field_int_int.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, default_)
  let value = m_url_connection__get_header_field_int_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_url_connection__get_header_field_int_int.release_args()
  value
}

///|
let m_url_connection__get_header_field_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getHeaderFieldKey", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldKey(int)>
pub fn URLConnection::get_header_field_key(
  self : URLConnection,
  n : Int32,
) -> String? {
  let value = m_url_connection__get_header_field_key.invoke_string_i32(
    self.0,
    n,
  )
  value
}

///|
let m_url_connection__get_header_field_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getHeaderFieldLong", b"(Ljava/lang/String;J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldLong(java.lang.String,%20long)>
pub fn URLConnection::get_header_field_long(
  self : URLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  let args = m_url_connection__get_header_field_long.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, default_)
  let value = m_url_connection__get_header_field_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_url_connection__get_header_field_long.release_args()
  value
}

///|
let m_url_connection__get_request_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getRequestProperty", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperty(java.lang.String)>
pub fn URLConnection::get_request_property(
  self : URLConnection,
  key : String,
) -> String? {
  let args = m_url_connection__get_request_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_url_connection__get_request_property.invoke_string(self.0, args)
  args.drop_locals()
  m_url_connection__get_request_property.release_args()
  value
}

///|
let m_url_connection__guess_content_type_from_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"guessContentTypeFromName", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#guessContentTypeFromName(java.lang.String)>
pub fn URLConnection::guess_content_type_from_name(fname : String) -> String? {
  let args = m_url_connection__guess_content_type_from_name.borrow_args(1)
  args.set_string(0, fname)
  let value = m_url_connection__guess_content_type_from_name.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_url_connection__guess_content_type_from_name.release_args()
  value
}

///|
let m_url_connection__guess_content_type_from_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"guessContentTypeFromStream", b"(Ljava/io/InputStream;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#guessContentTypeFromStream(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] URLConnection::guess_content_type_from_stream(
  is_ : T,
) -> String? raise @JniRuntime.JniError {
  let value = m_url_connection__guess_content_type_from_stream.invoke_static_string_obj(
    is_.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_url_connection__header_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getHeaderFields", b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFields()>
pub fn URLConnection::header_fields(
  self : URLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  let value = m_url_connection__header_fields.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_url_connection__if_modified_since : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getIfModifiedSince", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getIfModifiedSince()>
pub fn URLConnection::if_modified_since(self : URLConnection) -> Int64 {
  let value = m_url_connection__if_modified_since.invoke_i64_0(self.0)
  value
}

///|
let m_url_connection__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getInputStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getInputStream()>
pub fn URLConnection::input_stream(
  self : URLConnection,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  let value = m_url_connection__input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.InputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.InputStream::from_jobject(obj)
  }
}

///|
let m_url_connection__last_modified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getLastModified", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getLastModified()>
pub fn URLConnection::last_modified(self : URLConnection) -> Int64 {
  let value = m_url_connection__last_modified.invoke_i64_0(self.0)
  value
}

///|
let m_url_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"<init>", b"(Ljava/net/URL;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#URLConnection(java.net.URL)>
pub fn[T : IsURL] URLConnection::new(url : T) -> URLConnection {
  let made = m_url_connection__new.invoke_new_obj(url.as_url().as_jobject())
  match made {
    Some(obj) => URLConnection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLConnection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_connection__output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getOutputStream", b"()Ljava/io/OutputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getOutputStream()>
pub fn URLConnection::output_stream(
  self : URLConnection,
) -> @JavaIo.OutputStream raise @JniRuntime.JniError {
  let value = m_url_connection__output_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.OutputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.OutputStream::from_jobject(obj)
  }
}

///|
let m_url_connection__permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getPermission", b"()Ljava/security/Permission;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getPermission()>
pub fn URLConnection::permission(
  self : URLConnection,
) -> @JavaSecurity.Permission? raise @JniRuntime.JniError {
  let value = m_url_connection__permission.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Permission::from_jobject(obj))
  }
}

///|
let m_url_connection__read_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getReadTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getReadTimeout()>
pub fn URLConnection::read_timeout(self : URLConnection) -> Int32 {
  let value = m_url_connection__read_timeout.invoke_i32_0(self.0)
  value
}

///|
let m_url_connection__request_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getRequestProperties", b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperties()>
pub fn URLConnection::request_properties(
  self : URLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  let value = m_url_connection__request_properties.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_url_connection__set_allow_user_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setAllowUserInteraction", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setAllowUserInteraction(boolean)>
pub fn URLConnection::set_allow_user_interaction(
  self : URLConnection,
  allowuserinteraction : Bool,
) -> Unit {
  m_url_connection__set_allow_user_interaction.invoke_void_bool(
    self.0,
    allowuserinteraction,
  )
}

///|
let m_url_connection__set_connect_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setConnectTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setConnectTimeout(int)>
pub fn URLConnection::set_connect_timeout(
  self : URLConnection,
  timeout : Int32,
) -> Unit {
  m_url_connection__set_connect_timeout.invoke_void_i32(self.0, timeout)
}

///|
let m_url_connection__set_content_handler_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setContentHandlerFactory", b"(Ljava/net/ContentHandlerFactory;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setContentHandlerFactory(java.net.ContentHandlerFactory)>
pub fn[T : IsContentHandlerFactory] URLConnection::set_content_handler_factory(
  fac : T,
) -> Unit {
  m_url_connection__set_content_handler_factory.invoke_static_void_obj(
    fac.as_content_handler_factory().as_jobject(),
  )
}

///|
let m_url_connection__set_default_allow_user_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setDefaultAllowUserInteraction", b"(Z)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDefaultAllowUserInteraction(boolean)>
pub fn URLConnection::set_default_allow_user_interaction(
  defaultallowuserinteraction : Bool,
) -> Unit {
  let args = m_url_connection__set_default_allow_user_interaction.borrow_args(1)
  args.set_bool(0, defaultallowuserinteraction)
  m_url_connection__set_default_allow_user_interaction.invoke_static_void(args)
  m_url_connection__set_default_allow_user_interaction.release_args()
}

///|
let m_url_connection__set_default_request_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setDefaultRequestProperty", b"(Ljava/lang/String;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDefaultRequestProperty(java.lang.String,%20java.lang.String)>
pub fn URLConnection::set_default_request_property(
  key : String,
  value : String,
) -> Unit {
  let args = m_url_connection__set_default_request_property.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  m_url_connection__set_default_request_property.invoke_static_void(args)
  args.drop_locals()
  m_url_connection__set_default_request_property.release_args()
}

///|
let m_url_connection__set_default_use_caches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setDefaultUseCaches", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDefaultUseCaches(boolean)>
pub fn URLConnection::set_default_use_caches(
  self : URLConnection,
  defaultusecaches : Bool,
) -> Unit {
  m_url_connection__set_default_use_caches.invoke_void_bool(
    self.0,
    defaultusecaches,
  )
}

///|
let m_url_connection__set_do_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setDoInput", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoInput(boolean)>
pub fn URLConnection::set_do_input(
  self : URLConnection,
  doinput : Bool,
) -> Unit {
  m_url_connection__set_do_input.invoke_void_bool(self.0, doinput)
}

///|
let m_url_connection__set_do_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setDoOutput", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoOutput(boolean)>
pub fn URLConnection::set_do_output(
  self : URLConnection,
  dooutput : Bool,
) -> Unit {
  m_url_connection__set_do_output.invoke_void_bool(self.0, dooutput)
}

///|
let m_url_connection__set_file_name_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setFileNameMap", b"(Ljava/net/FileNameMap;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setFileNameMap(java.net.FileNameMap)>
pub fn[T : IsFileNameMap] URLConnection::set_file_name_map(map : T) -> Unit {
  m_url_connection__set_file_name_map.invoke_static_void_obj(
    map.as_file_name_map().as_jobject(),
  )
}

///|
let m_url_connection__set_if_modified_since : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setIfModifiedSince", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setIfModifiedSince(long)>
pub fn URLConnection::set_if_modified_since(
  self : URLConnection,
  ifmodifiedsince : Int64,
) -> Unit {
  m_url_connection__set_if_modified_since.invoke_void_i64(
    self.0,
    ifmodifiedsince,
  )
}

///|
let m_url_connection__set_read_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setReadTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setReadTimeout(int)>
pub fn URLConnection::set_read_timeout(
  self : URLConnection,
  timeout : Int32,
) -> Unit {
  m_url_connection__set_read_timeout.invoke_void_i32(self.0, timeout)
}

///|
let m_url_connection__set_request_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setRequestProperty", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setRequestProperty(java.lang.String,%20java.lang.String)>
pub fn URLConnection::set_request_property(
  self : URLConnection,
  key : String,
  value : String,
) -> Unit {
  let args = m_url_connection__set_request_property.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  m_url_connection__set_request_property.invoke_void(self.0, args)
  args.drop_locals()
  m_url_connection__set_request_property.release_args()
}

///|
let m_url_connection__set_use_caches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"setUseCaches", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setUseCaches(boolean)>
pub fn URLConnection::set_use_caches(
  self : URLConnection,
  usecaches : Bool,
) -> Unit {
  m_url_connection__set_use_caches.invoke_void_bool(self.0, usecaches)
}

///|
let m_url_connection__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#toString()>
pub fn URLConnection::to_string_(self : URLConnection) -> String? {
  let value = m_url_connection__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_url_connection__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getURL", b"()Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getURL()>
pub fn URLConnection::url(self : URLConnection) -> URL? {
  let value = m_url_connection__url.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(URL::from_jobject(obj))
  }
}

///|
let m_url_connection__use_caches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLConnection", b"getUseCaches", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getUseCaches()>
pub fn URLConnection::use_caches(self : URLConnection) -> Bool {
  let value = m_url_connection__use_caches.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] URLConnection::cast(
  obj : T,
) -> URLConnection? {
  @JniRuntime.cast(obj.as_jobject())
}
