///|
/// Docs: <https://developer.android.com/reference/android/provider/Browser>
/// java: android.provider.Browser
pub struct Browser(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Browser with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Browser with fn from_jobject(obj) {
  Browser(obj)
}

///|
pub impl @JniRuntime.JavaObject for Browser with fn static_class_name() {
  Some(b"android/provider/Browser")
}

///|
pub impl Eq for Browser with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Browser with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Browser with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Browser with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Browser with Eq::{equal, not_equal}

///|
pub extend Browser with Hash::{hash_combine, hash}

///|
pub extend Browser with Show::{output, to_string}

///|
pub impl @debug.Debug for Browser with fn to_repr(self) {
  @debug.Repr::opaque_("Browser", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Browser with @debug.Debug::{to_repr}

///|
pub(open) trait IsBrowser {
  fn as_browser(Self) -> Browser
}

///|
pub impl IsBrowser for Browser with fn as_browser(self) {
  self
}

///|
pub extend Browser with IsBrowser::{as_browser}

///|
pub impl @JavaLang.IsObject for Browser with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Browser with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Browser#EXTRA_APPLICATION_ID>
pub const Browser_EXTRA_APPLICATION_ID : String = "com.android.browser.application_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Browser#EXTRA_CREATE_NEW_TAB>
pub const Browser_EXTRA_CREATE_NEW_TAB : String = "create_new_tab"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Browser#EXTRA_HEADERS>
pub const Browser_EXTRA_HEADERS : String = "com.android.browser.headers"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Browser#INITIAL_ZOOM_LEVEL>
pub const Browser_INITIAL_ZOOM_LEVEL : String = "browser.initialZoomLevel"

///|
let m_browser__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Browser", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Browser#Browser()>
pub fn Browser::new() -> Browser {
  let made = m_browser__new.invoke_new_0()
  match made {
    Some(obj) => Browser::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Browser::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_browser__send_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Browser", b"sendString", b"(Landroid/content/Context;Ljava/lang/String;)V",
  true,
)

///|
/// Sends the given string using an Intent with `Intent#ACTION_SEND` and a mime type of text/plain.
/// Docs: <https://developer.android.com/reference/android/provider/Browser#sendString(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Browser::send_string(
  context : T,
  string : String,
) -> Unit {
  let args = m_browser__send_string.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, string)
  m_browser__send_string.invoke_static_void(args)
  args.drop_locals()
  m_browser__send_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Browser::cast(obj : T) -> Browser? {
  @JniRuntime.cast(obj.as_jobject())
}
