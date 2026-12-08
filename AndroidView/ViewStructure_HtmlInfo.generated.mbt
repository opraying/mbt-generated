///|
/// Simplified representation of the HTML properties of a node that represents an HTML element.
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo>
/// java: android.view.ViewStructure$HtmlInfo
pub struct ViewStructure_HtmlInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewStructure_HtmlInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewStructure_HtmlInfo with fn from_jobject(
  obj,
) {
  ViewStructure_HtmlInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewStructure_HtmlInfo with fn static_class_name() {
  Some(b"android/view/ViewStructure$HtmlInfo")
}

///|
pub impl Eq for ViewStructure_HtmlInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewStructure_HtmlInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewStructure_HtmlInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewStructure_HtmlInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewStructure_HtmlInfo with Eq::{equal, not_equal}

///|
pub extend ViewStructure_HtmlInfo with Hash::{hash_combine, hash}

///|
pub extend ViewStructure_HtmlInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewStructure_HtmlInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewStructure_HtmlInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewStructure_HtmlInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewStructure_HtmlInfo {
  fn as_view_structure_html_info(Self) -> ViewStructure_HtmlInfo
}

///|
pub impl IsViewStructure_HtmlInfo for ViewStructure_HtmlInfo with fn as_view_structure_html_info(
  self,
) {
  self
}

///|
pub extend ViewStructure_HtmlInfo with IsViewStructure_HtmlInfo::{
  as_view_structure_html_info,
}

///|
pub impl @JavaLang.IsObject for ViewStructure_HtmlInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewStructure_HtmlInfo with @JavaLang.IsObject::{as_object}

///|
let m_view_structure_html_info__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewStructure$HtmlInfo", b"getAttributes", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of HTML attributes.
/// signature: ()Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo#getAttributes()>
pub fn ViewStructure_HtmlInfo::attributes(
  self : ViewStructure_HtmlInfo,
) -> @JavaUtil.List[@AndroidUtil.Pair[@JavaLang.JString, @JavaLang.JString]]? {
  let value = m_view_structure_html_info__attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_view_structure_html_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewStructure$HtmlInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo#HtmlInfo()>
pub fn ViewStructure_HtmlInfo::new() -> ViewStructure_HtmlInfo {
  let made = m_view_structure_html_info__new.invoke_new_0()
  match made {
    Some(obj) => ViewStructure_HtmlInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewStructure_HtmlInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_structure_html_info__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewStructure$HtmlInfo", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// Gets the HTML tag.
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo#getTag()>
pub fn ViewStructure_HtmlInfo::tag(self : ViewStructure_HtmlInfo) -> String {
  let value = m_view_structure_html_info__tag.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewStructure_HtmlInfo::cast(
  obj : T,
) -> ViewStructure_HtmlInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
