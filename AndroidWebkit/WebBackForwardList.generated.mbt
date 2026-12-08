///|
/// This class contains the back/forward list for a WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebBackForwardList>
/// java: android.webkit.WebBackForwardList
pub struct WebBackForwardList(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebBackForwardList with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebBackForwardList with fn from_jobject(obj) {
  WebBackForwardList(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebBackForwardList with fn static_class_name() {
  Some(b"android/webkit/WebBackForwardList")
}

///|
pub impl Eq for WebBackForwardList with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebBackForwardList with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebBackForwardList with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebBackForwardList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebBackForwardList with Eq::{equal, not_equal}

///|
pub extend WebBackForwardList with Hash::{hash_combine, hash}

///|
pub extend WebBackForwardList with Show::{output, to_string}

///|
pub impl @debug.Debug for WebBackForwardList with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebBackForwardList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebBackForwardList with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebBackForwardList {
  fn as_web_back_forward_list(Self) -> WebBackForwardList
}

///|
pub impl IsWebBackForwardList for WebBackForwardList with fn as_web_back_forward_list(
  self,
) {
  self
}

///|
pub extend WebBackForwardList with IsWebBackForwardList::{
  as_web_back_forward_list,
}

///|
pub impl @JavaIo.IsSerializable for WebBackForwardList with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebBackForwardList with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for WebBackForwardList with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend WebBackForwardList with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for WebBackForwardList with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebBackForwardList with @JavaLang.IsObject::{as_object}

///|
let m_web_back_forward_list__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebBackForwardList", b"clone", b"()Landroid/webkit/WebBackForwardList;",
  false,
)

///|
/// Clone the entire object to be used in the UI thread by clients of WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebBackForwardList#clone()>
pub fn WebBackForwardList::clone(
  self : WebBackForwardList,
) -> WebBackForwardList? {
  let value = m_web_back_forward_list__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebBackForwardList::from_jobject(obj))
  }
}

///|
let m_web_back_forward_list__current_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebBackForwardList", b"getCurrentIndex", b"()I", false,
)

///|
/// Get the index of the current history item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebBackForwardList#getCurrentIndex()>
pub fn WebBackForwardList::current_index(self : WebBackForwardList) -> Int32 {
  let value = m_web_back_forward_list__current_index.invoke_i32_0(self.0)
  value
}

///|
let m_web_back_forward_list__current_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebBackForwardList", b"getCurrentItem", b"()Landroid/webkit/WebHistoryItem;",
  false,
)

///|
/// Return the current history item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebBackForwardList#getCurrentItem()>
pub fn WebBackForwardList::current_item(
  self : WebBackForwardList,
) -> WebHistoryItem? {
  let value = m_web_back_forward_list__current_item.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebHistoryItem::from_jobject(obj))
  }
}

///|
let m_web_back_forward_list__get_item_at_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebBackForwardList", b"getItemAtIndex", b"(I)Landroid/webkit/WebHistoryItem;",
  false,
)

///|
/// Get the history item at the given index.
/// Docs: <https://developer.android.com/reference/android/webkit/WebBackForwardList#getItemAtIndex(int)>
pub fn WebBackForwardList::get_item_at_index(
  self : WebBackForwardList,
  index : Int32,
) -> WebHistoryItem? {
  let value = m_web_back_forward_list__get_item_at_index.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(WebHistoryItem::from_jobject(obj))
  }
}

///|
let m_web_back_forward_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebBackForwardList", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebBackForwardList#WebBackForwardList()>
pub fn WebBackForwardList::new() -> WebBackForwardList {
  let made = m_web_back_forward_list__new.invoke_new_0()
  match made {
    Some(obj) => WebBackForwardList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebBackForwardList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_back_forward_list__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebBackForwardList", b"getSize", b"()I", false,
)

///|
/// Get the total size of the back/forward list.
/// Docs: <https://developer.android.com/reference/android/webkit/WebBackForwardList#getSize()>
pub fn WebBackForwardList::size(self : WebBackForwardList) -> Int32 {
  let value = m_web_back_forward_list__size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebBackForwardList::cast(
  obj : T,
) -> WebBackForwardList? {
  @JniRuntime.cast(obj.as_jobject())
}
