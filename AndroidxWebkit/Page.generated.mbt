///|
/// This class serves solely as a key for Page-associated data.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Page>
/// java: androidx.webkit.Page
pub struct Page(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Page with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Page with fn from_jobject(obj) {
  Page(obj)
}

///|
pub impl @JniRuntime.JavaObject for Page with fn static_class_name() {
  Some(b"androidx/webkit/Page")
}

///|
pub impl Eq for Page with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Page with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Page with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Page with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Page with Eq::{equal, not_equal}

///|
pub extend Page with Hash::{hash_combine, hash}

///|
pub extend Page with Show::{output, to_string}

///|
pub impl @debug.Debug for Page with fn to_repr(self) {
  @debug.Repr::opaque_("Page", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Page with @debug.Debug::{to_repr}

///|
pub(open) trait IsPage {
  fn as_page(Self) -> Page
}

///|
pub impl IsPage for Page with fn as_page(self) {
  self
}

///|
pub extend Page with IsPage::{as_page}

///|
pub impl @JavaLang.IsObject for Page with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Page with @JavaLang.IsObject::{as_object}

///|
let m_page__for_invocation_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Page", b"forInvocationHandler", b"(Ljava/lang/reflect/InvocationHandler;)Landroidx/webkit/Page;",
  true,
)

///|
/// Factory method that returns the Page associated with the given invocationHandler.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Page#forInvocationHandler(java.lang.reflect.InvocationHandler)>
pub fn[T : @JavaLangReflect.IsInvocationHandler] Page::for_invocation_handler(
  invocation_handler : T,
) -> Page {
  let value = m_page__for_invocation_handler.invoke_static_obj_obj(
    invocation_handler.as_invocation_handler().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Page::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Page::from_jobject(obj)
  }
}

///|
let m_page__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Page", b"getUrl", b"()Ljava/lang/String;", false,
)

///|
/// Returns the URL associated with this page instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Page#getUrl()>
pub fn Page::url(self : Page) -> String {
  let value = m_page__url.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Page::cast(obj : T) -> Page? {
  @JniRuntime.cast(obj.as_jobject())
}
