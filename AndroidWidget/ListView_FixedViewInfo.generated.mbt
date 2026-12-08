///|
/// A class that represents a fixed view in a list, for example a header at the top or a footer at the bottom.
/// Docs: <https://developer.android.com/reference/android/widget/ListView.FixedViewInfo>
/// java: android.widget.ListView$FixedViewInfo
pub struct ListView_FixedViewInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListView_FixedViewInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListView_FixedViewInfo with fn from_jobject(
  obj,
) {
  ListView_FixedViewInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListView_FixedViewInfo with fn static_class_name() {
  Some(b"android/widget/ListView$FixedViewInfo")
}

///|
pub impl Eq for ListView_FixedViewInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListView_FixedViewInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListView_FixedViewInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListView_FixedViewInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListView_FixedViewInfo with Eq::{equal, not_equal}

///|
pub extend ListView_FixedViewInfo with Hash::{hash_combine, hash}

///|
pub extend ListView_FixedViewInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ListView_FixedViewInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListView_FixedViewInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListView_FixedViewInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsListView_FixedViewInfo {
  fn as_list_view_fixed_view_info(Self) -> ListView_FixedViewInfo
}

///|
pub impl IsListView_FixedViewInfo for ListView_FixedViewInfo with fn as_list_view_fixed_view_info(
  self,
) {
  self
}

///|
pub extend ListView_FixedViewInfo with IsListView_FixedViewInfo::{
  as_list_view_fixed_view_info,
}

///|
pub impl @JavaLang.IsObject for ListView_FixedViewInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListView_FixedViewInfo with @JavaLang.IsObject::{as_object}

///|
let f_list_view_fixed_view_info__data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ListView$FixedViewInfo", b"data", b"Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView.FixedViewInfo#data>
pub fn ListView_FixedViewInfo::get_data(
  self : ListView_FixedViewInfo,
) -> @JavaLang.Object? {
  match f_list_view_fixed_view_info__data.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn ListView_FixedViewInfo::set_data(
  self : ListView_FixedViewInfo,
  value : @JavaLang.Object,
) -> Unit {
  f_list_view_fixed_view_info__data.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_list_view_fixed_view_info__is_selectable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ListView$FixedViewInfo", b"isSelectable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView.FixedViewInfo#isSelectable>
pub fn ListView_FixedViewInfo::get_is_selectable(
  self : ListView_FixedViewInfo,
) -> Bool {
  f_list_view_fixed_view_info__is_selectable.get_bool(self.0)
}

///|
pub fn ListView_FixedViewInfo::set_is_selectable(
  self : ListView_FixedViewInfo,
  value : Bool,
) -> Unit {
  f_list_view_fixed_view_info__is_selectable.set_bool(self.0, value)
}

///|
let f_list_view_fixed_view_info__view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ListView$FixedViewInfo", b"view", b"Landroid/view/View;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView.FixedViewInfo#view>
pub fn ListView_FixedViewInfo::get_view(
  self : ListView_FixedViewInfo,
) -> @AndroidView.View? {
  match f_list_view_fixed_view_info__view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn ListView_FixedViewInfo::set_view(
  self : ListView_FixedViewInfo,
  value : @AndroidView.View,
) -> Unit {
  f_list_view_fixed_view_info__view.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_list_view_fixed_view_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ListView$FixedViewInfo", b"<init>", b"(Landroid/widget/ListView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView.FixedViewInfo#FixedViewInfo(android.widget.ListView)>
pub fn[T : IsListView] ListView_FixedViewInfo::new(
  arg0 : T,
) -> ListView_FixedViewInfo {
  let made = m_list_view_fixed_view_info__new.invoke_new_obj(
    arg0.as_list_view().as_jobject(),
  )
  match made {
    Some(obj) => ListView_FixedViewInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListView_FixedViewInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListView_FixedViewInfo::cast(
  obj : T,
) -> ListView_FixedViewInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
