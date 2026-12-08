///|
/// Builder for `HtmlInfo` objects.
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo.Builder>
/// java: android.view.ViewStructure$HtmlInfo$Builder
pub struct ViewStructure_HtmlInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewStructure_HtmlInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewStructure_HtmlInfo_Builder with fn from_jobject(
  obj,
) {
  ViewStructure_HtmlInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewStructure_HtmlInfo_Builder with fn static_class_name() {
  Some(b"android/view/ViewStructure$HtmlInfo$Builder")
}

///|
pub impl Eq for ViewStructure_HtmlInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewStructure_HtmlInfo_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewStructure_HtmlInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewStructure_HtmlInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewStructure_HtmlInfo_Builder with Eq::{equal, not_equal}

///|
pub extend ViewStructure_HtmlInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend ViewStructure_HtmlInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewStructure_HtmlInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewStructure_HtmlInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewStructure_HtmlInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewStructure_HtmlInfo_Builder {
  fn as_view_structure_html_info_builder(Self) -> ViewStructure_HtmlInfo_Builder
}

///|
pub impl IsViewStructure_HtmlInfo_Builder for ViewStructure_HtmlInfo_Builder with fn as_view_structure_html_info_builder(
  self,
) {
  self
}

///|
pub extend ViewStructure_HtmlInfo_Builder with IsViewStructure_HtmlInfo_Builder::{
  as_view_structure_html_info_builder,
}

///|
pub impl @JavaLang.IsObject for ViewStructure_HtmlInfo_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewStructure_HtmlInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_view_structure_html_info_builder__add_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewStructure$HtmlInfo$Builder", b"addAttribute", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;",
  false,
)

///|
/// Adds an HTML attribute.
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo.Builder#addAttribute(java.lang.String,%20java.lang.String)>
pub fn ViewStructure_HtmlInfo_Builder::add_attribute(
  self : ViewStructure_HtmlInfo_Builder,
  name : String,
  value : String,
) -> ViewStructure_HtmlInfo_Builder {
  let args = m_view_structure_html_info_builder__add_attribute.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, value)
  let value = m_view_structure_html_info_builder__add_attribute.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_view_structure_html_info_builder__add_attribute.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewStructure_HtmlInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewStructure_HtmlInfo_Builder::from_jobject(obj)
  }
}

///|
let m_view_structure_html_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewStructure$HtmlInfo$Builder", b"build", b"()Landroid/view/ViewStructure$HtmlInfo;",
  false,
)

///|
/// Builds the `HtmlInfo` object.
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo.Builder#build()>
pub fn ViewStructure_HtmlInfo_Builder::build(
  self : ViewStructure_HtmlInfo_Builder,
) -> ViewStructure_HtmlInfo? {
  let value = m_view_structure_html_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewStructure_HtmlInfo::from_jobject(obj))
  }
}

///|
let m_view_structure_html_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewStructure$HtmlInfo$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewStructure.HtmlInfo.Builder#Builder()>
pub fn ViewStructure_HtmlInfo_Builder::new() -> ViewStructure_HtmlInfo_Builder {
  let made = m_view_structure_html_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => ViewStructure_HtmlInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewStructure_HtmlInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewStructure_HtmlInfo_Builder::cast(
  obj : T,
) -> ViewStructure_HtmlInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
