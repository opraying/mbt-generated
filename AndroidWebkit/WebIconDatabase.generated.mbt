///|
/// Functions for manipulating the icon database used by WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase>
/// java: android.webkit.WebIconDatabase
pub struct WebIconDatabase(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebIconDatabase with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebIconDatabase with fn from_jobject(obj) {
  WebIconDatabase(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebIconDatabase with fn static_class_name() {
  Some(b"android/webkit/WebIconDatabase")
}

///|
pub impl Eq for WebIconDatabase with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebIconDatabase with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebIconDatabase with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebIconDatabase with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebIconDatabase with Eq::{equal, not_equal}

///|
pub extend WebIconDatabase with Hash::{hash_combine, hash}

///|
pub extend WebIconDatabase with Show::{output, to_string}

///|
pub impl @debug.Debug for WebIconDatabase with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebIconDatabase",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebIconDatabase with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebIconDatabase {
  fn as_web_icon_database(Self) -> WebIconDatabase
}

///|
pub impl IsWebIconDatabase for WebIconDatabase with fn as_web_icon_database(
  self,
) {
  self
}

///|
pub extend WebIconDatabase with IsWebIconDatabase::{as_web_icon_database}

///|
pub impl @JavaLang.IsObject for WebIconDatabase with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebIconDatabase with @JavaLang.IsObject::{as_object}

///|
let m_web_icon_database__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"close", b"()V", false,
)

///|
/// Close the shared instance of the icon database.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#close()>
pub fn WebIconDatabase::close(self : WebIconDatabase) -> Unit {
  m_web_icon_database__close.invoke_void_0(self.0)
}

///|
let m_web_icon_database__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"getInstance", b"()Landroid/webkit/WebIconDatabase;",
  true,
)

///|
/// Get the global instance of WebIconDatabase.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#getInstance()>
pub fn WebIconDatabase::instance() -> WebIconDatabase? {
  let value = m_web_icon_database__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(WebIconDatabase::from_jobject(obj))
  }
}

///|
let m_web_icon_database__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#WebIconDatabase()>
pub fn WebIconDatabase::new() -> WebIconDatabase {
  let made = m_web_icon_database__new.invoke_new_0()
  match made {
    Some(obj) => WebIconDatabase::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebIconDatabase::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_icon_database__open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"open", b"(Ljava/lang/String;)V", false,
)

///|
/// Open a the icon database and store the icons in the given path.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#open(java.lang.String)>
pub fn WebIconDatabase::open(self : WebIconDatabase, path : String) -> Unit {
  let args = m_web_icon_database__open.borrow_args(1)
  args.set_string(0, path)
  m_web_icon_database__open.invoke_void(self.0, args)
  args.drop_locals()
  m_web_icon_database__open.release_args()
}

///|
let m_web_icon_database__release_icon_for_page_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"releaseIconForPageUrl", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Release the icon for the given page url.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#releaseIconForPageUrl(java.lang.String)>
pub fn WebIconDatabase::release_icon_for_page_url(
  self : WebIconDatabase,
  url : String,
) -> Unit {
  let args = m_web_icon_database__release_icon_for_page_url.borrow_args(1)
  args.set_string(0, url)
  m_web_icon_database__release_icon_for_page_url.invoke_void(self.0, args)
  args.drop_locals()
  m_web_icon_database__release_icon_for_page_url.release_args()
}

///|
let m_web_icon_database__remove_all_icons : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"removeAllIcons", b"()V", false,
)

///|
/// Removes all the icons in the database.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#removeAllIcons()>
pub fn WebIconDatabase::remove_all_icons(self : WebIconDatabase) -> Unit {
  m_web_icon_database__remove_all_icons.invoke_void_0(self.0)
}

///|
let m_web_icon_database__request_icon_for_page_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"requestIconForPageUrl", b"(Ljava/lang/String;Landroid/webkit/WebIconDatabase$IconListener;)V",
  false,
)

///|
/// Request the Bitmap representing the icon for the given page url.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#requestIconForPageUrl(java.lang.String,%20android.webkit.WebIconDatabase.IconListener)>
pub fn[T : IsWebIconDatabase_IconListener] WebIconDatabase::request_icon_for_page_url(
  self : WebIconDatabase,
  url : String,
  listener : T,
) -> Unit {
  let args = m_web_icon_database__request_icon_for_page_url.borrow_args(2)
  args.set_string(0, url)
  let held1 = listener.as_web_icon_database_icon_listener().as_jobject()
  args.set_obj(1, held1)
  m_web_icon_database__request_icon_for_page_url.invoke_void(self.0, args)
  args.drop_locals()
  m_web_icon_database__request_icon_for_page_url.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_icon_database__retain_icon_for_page_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase", b"retainIconForPageUrl", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Retain the icon for the given page url.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase#retainIconForPageUrl(java.lang.String)>
pub fn WebIconDatabase::retain_icon_for_page_url(
  self : WebIconDatabase,
  url : String,
) -> Unit {
  let args = m_web_icon_database__retain_icon_for_page_url.borrow_args(1)
  args.set_string(0, url)
  m_web_icon_database__retain_icon_for_page_url.invoke_void(self.0, args)
  args.drop_locals()
  m_web_icon_database__retain_icon_for_page_url.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] WebIconDatabase::cast(
  obj : T,
) -> WebIconDatabase? {
  @JniRuntime.cast(obj.as_jobject())
}
