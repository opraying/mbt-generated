///|
/// A convenience class for accessing fields in an entry in the back/forward list of a WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebHistoryItem>
/// java: android.webkit.WebHistoryItem
pub struct WebHistoryItem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebHistoryItem with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebHistoryItem with fn from_jobject(obj) {
  WebHistoryItem(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebHistoryItem with fn static_class_name() {
  Some(b"android/webkit/WebHistoryItem")
}

///|
pub impl Eq for WebHistoryItem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebHistoryItem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebHistoryItem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebHistoryItem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebHistoryItem with Eq::{equal, not_equal}

///|
pub extend WebHistoryItem with Hash::{hash_combine, hash}

///|
pub extend WebHistoryItem with Show::{output, to_string}

///|
pub impl @debug.Debug for WebHistoryItem with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebHistoryItem",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebHistoryItem with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebHistoryItem {
  fn as_web_history_item(Self) -> WebHistoryItem
}

///|
pub impl IsWebHistoryItem for WebHistoryItem with fn as_web_history_item(self) {
  self
}

///|
pub extend WebHistoryItem with IsWebHistoryItem::{as_web_history_item}

///|
pub impl @JavaLang.IsCloneable for WebHistoryItem with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend WebHistoryItem with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for WebHistoryItem with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebHistoryItem with @JavaLang.IsObject::{as_object}

///|
let m_web_history_item__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebHistoryItem", b"clone", b"()Landroid/webkit/WebHistoryItem;",
  false,
)

///|
/// Clone the history item for use by clients of WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebHistoryItem#clone()>
pub fn WebHistoryItem::clone(self : WebHistoryItem) -> WebHistoryItem? {
  let value = m_web_history_item__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebHistoryItem::from_jobject(obj))
  }
}

///|
let m_web_history_item__favicon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebHistoryItem", b"getFavicon", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Return the favicon of this history item or `null` if no favicon was found.
/// Docs: <https://developer.android.com/reference/android/webkit/WebHistoryItem#getFavicon()>
pub fn WebHistoryItem::favicon(
  self : WebHistoryItem,
) -> @AndroidGraphics.Bitmap? {
  let value = m_web_history_item__favicon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_web_history_item__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebHistoryItem", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebHistoryItem#WebHistoryItem()>
pub fn WebHistoryItem::new() -> WebHistoryItem {
  let made = m_web_history_item__new.invoke_new_0()
  match made {
    Some(obj) => WebHistoryItem::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebHistoryItem::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_history_item__original_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebHistoryItem", b"getOriginalUrl", b"()Ljava/lang/String;", false,
)

///|
/// Return the original url of this history item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebHistoryItem#getOriginalUrl()>
pub fn WebHistoryItem::original_url(self : WebHistoryItem) -> String? {
  let value = m_web_history_item__original_url.invoke_string_0(self.0)
  value
}

///|
let m_web_history_item__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebHistoryItem", b"getTitle", b"()Ljava/lang/String;", false,
)

///|
/// Return the document title of this history item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebHistoryItem#getTitle()>
pub fn WebHistoryItem::title(self : WebHistoryItem) -> String? {
  let value = m_web_history_item__title.invoke_string_0(self.0)
  value
}

///|
let m_web_history_item__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebHistoryItem", b"getUrl", b"()Ljava/lang/String;", false,
)

///|
/// Return the url of this history item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebHistoryItem#getUrl()>
pub fn WebHistoryItem::url(self : WebHistoryItem) -> String? {
  let value = m_web_history_item__url.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebHistoryItem::cast(
  obj : T,
) -> WebHistoryItem? {
  @JniRuntime.cast(obj.as_jobject())
}
