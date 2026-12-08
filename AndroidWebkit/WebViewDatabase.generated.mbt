///|
/// This class allows developers to determine whether any WebView used in the application has stored any of the following types of browsing data and to clear any such stored data for all
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase>
/// java: android.webkit.WebViewDatabase
pub struct WebViewDatabase(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewDatabase with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewDatabase with fn from_jobject(obj) {
  WebViewDatabase(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewDatabase with fn static_class_name() {
  Some(b"android/webkit/WebViewDatabase")
}

///|
pub impl Eq for WebViewDatabase with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewDatabase with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewDatabase with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewDatabase with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewDatabase with Eq::{equal, not_equal}

///|
pub extend WebViewDatabase with Hash::{hash_combine, hash}

///|
pub extend WebViewDatabase with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewDatabase with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewDatabase",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewDatabase with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewDatabase {
  fn as_web_view_database(Self) -> WebViewDatabase
}

///|
pub impl IsWebViewDatabase for WebViewDatabase with fn as_web_view_database(
  self,
) {
  self
}

///|
pub extend WebViewDatabase with IsWebViewDatabase::{as_web_view_database}

///|
pub impl @JavaLang.IsObject for WebViewDatabase with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewDatabase with @JavaLang.IsObject::{as_object}

///|
let m_web_view_database__clear_form_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"clearFormData", b"()V", false,
)

///|
/// Clears any saved data for web forms.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#clearFormData()>
pub fn WebViewDatabase::clear_form_data(self : WebViewDatabase) -> Unit {
  m_web_view_database__clear_form_data.invoke_void_0(self.0)
}

///|
let m_web_view_database__clear_http_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"clearHttpAuthUsernamePassword", b"()V", false,
)

///|
/// Clears any saved credentials for HTTP authentication.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#clearHttpAuthUsernamePassword()>
pub fn WebViewDatabase::clear_http_auth_username_password(
  self : WebViewDatabase,
) -> Unit {
  m_web_view_database__clear_http_auth_username_password.invoke_void_0(self.0)
}

///|
let m_web_view_database__clear_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"clearUsernamePassword", b"()V", false,
)

///|
/// Clears any saved username/password pairs for web forms.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#clearUsernamePassword()>
pub fn WebViewDatabase::clear_username_password(self : WebViewDatabase) -> Unit {
  m_web_view_database__clear_username_password.invoke_void_0(self.0)
}

///|
let m_web_view_database__get_http_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"getHttpAuthUsernamePassword", b"(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Retrieves HTTP authentication credentials for a given host and realm from the WebViewDatabase} instance.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#getHttpAuthUsernamePassword(java.lang.String,%20java.lang.String)>
pub fn WebViewDatabase::get_http_auth_username_password(
  self : WebViewDatabase,
  host : String,
  realm : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_web_view_database__get_http_auth_username_password.borrow_args(2)
  args.set_string(0, host)
  args.set_string(1, realm)
  let value = m_web_view_database__get_http_auth_username_password.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_database__get_http_auth_username_password.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_web_view_database__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"getInstance", b"(Landroid/content/Context;)Landroid/webkit/WebViewDatabase;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#getInstance(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WebViewDatabase::get_instance(
  context : T,
) -> WebViewDatabase? {
  let value = m_web_view_database__get_instance.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WebViewDatabase::from_jobject(obj))
  }
}

///|
let m_web_view_database__has_form_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"hasFormData", b"()Z", false,
)

///|
/// Gets whether there is any saved data for web forms.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#hasFormData()>
pub fn WebViewDatabase::has_form_data(self : WebViewDatabase) -> Bool {
  let value = m_web_view_database__has_form_data.invoke_bool_0(self.0)
  value
}

///|
let m_web_view_database__has_http_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"hasHttpAuthUsernamePassword", b"()Z", false,
)

///|
/// Gets whether there are any saved credentials for HTTP authentication.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#hasHttpAuthUsernamePassword()>
pub fn WebViewDatabase::has_http_auth_username_password(
  self : WebViewDatabase,
) -> Bool {
  let value = m_web_view_database__has_http_auth_username_password.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_web_view_database__has_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"hasUsernamePassword", b"()Z", false,
)

///|
/// Gets whether there are any saved username/password pairs for web forms.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#hasUsernamePassword()>
pub fn WebViewDatabase::has_username_password(self : WebViewDatabase) -> Bool {
  let value = m_web_view_database__has_username_password.invoke_bool_0(self.0)
  value
}

///|
let m_web_view_database__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#WebViewDatabase()>
pub fn WebViewDatabase::new() -> WebViewDatabase {
  let made = m_web_view_database__new.invoke_new_0()
  match made {
    Some(obj) => WebViewDatabase::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewDatabase::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_database__set_http_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewDatabase", b"setHttpAuthUsernamePassword", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Stores HTTP authentication credentials for a given host and realm to the `WebViewDatabase` instance.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewDatabase#setHttpAuthUsernamePassword(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn WebViewDatabase::set_http_auth_username_password(
  self : WebViewDatabase,
  host : String,
  realm : String,
  username : String,
  password : String,
) -> Unit {
  let args = m_web_view_database__set_http_auth_username_password.borrow_args(4)
  args.set_string(0, host)
  args.set_string(1, realm)
  args.set_string(2, username)
  args.set_string(3, password)
  m_web_view_database__set_http_auth_username_password.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_database__set_http_auth_username_password.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewDatabase::cast(
  obj : T,
) -> WebViewDatabase? {
  @JniRuntime.cast(obj.as_jobject())
}
