///|
/// Extra menu information specific to an `ExpandableListView` provided to the `android.view.View.OnCreateContextMenuListener#onCreateContextMenu(ContextMenu, View, ContextMenuInfo) ` callback
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.ExpandableListContextMenuInfo>
/// java: android.widget.ExpandableListView$ExpandableListContextMenuInfo
pub struct ExpandableListView_ExpandableListContextMenuInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_ExpandableListContextMenuInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_ExpandableListContextMenuInfo with fn from_jobject(
  obj,
) {
  ExpandableListView_ExpandableListContextMenuInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_ExpandableListContextMenuInfo with fn static_class_name() {
  Some(b"android/widget/ExpandableListView$ExpandableListContextMenuInfo")
}

///|
pub impl Eq for ExpandableListView_ExpandableListContextMenuInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableListView_ExpandableListContextMenuInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableListView_ExpandableListContextMenuInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with Eq::{
  equal,
  not_equal,
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ExpandableListView_ExpandableListContextMenuInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExpandableListView_ExpandableListContextMenuInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsExpandableListView_ExpandableListContextMenuInfo {
  fn as_expandable_list_view_expandable_list_context_menu_info(Self) -> ExpandableListView_ExpandableListContextMenuInfo
}

///|
pub impl IsExpandableListView_ExpandableListContextMenuInfo for ExpandableListView_ExpandableListContextMenuInfo with fn as_expandable_list_view_expandable_list_context_menu_info(
  self,
) {
  self
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with IsExpandableListView_ExpandableListContextMenuInfo::{
  as_expandable_list_view_expandable_list_context_menu_info,
}

///|
pub impl @AndroidView.IsContextMenu_ContextMenuInfo for ExpandableListView_ExpandableListContextMenuInfo with fn as_context_menu_context_menu_info(
  self,
) {
  @AndroidView.ContextMenu_ContextMenuInfo::from_jobject(self.0)
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with @AndroidView.IsContextMenu_ContextMenuInfo::{
  as_context_menu_context_menu_info,
}

///|
pub impl @JavaLang.IsObject for ExpandableListView_ExpandableListContextMenuInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExpandableListView_ExpandableListContextMenuInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_expandable_list_view_expandable_list_context_menu_info__id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ExpandableListView$ExpandableListContextMenuInfo", b"id", b"J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.ExpandableListContextMenuInfo#id>
pub fn ExpandableListView_ExpandableListContextMenuInfo::get_id(
  self : ExpandableListView_ExpandableListContextMenuInfo,
) -> Int64 {
  f_expandable_list_view_expandable_list_context_menu_info__id.get_i64(self.0)
}

///|
pub fn ExpandableListView_ExpandableListContextMenuInfo::set_id(
  self : ExpandableListView_ExpandableListContextMenuInfo,
  value : Int64,
) -> Unit {
  f_expandable_list_view_expandable_list_context_menu_info__id.set_i64(
    self.0,
    value,
  )
}

///|
let f_expandable_list_view_expandable_list_context_menu_info__packed_position : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ExpandableListView$ExpandableListContextMenuInfo", b"packedPosition",
  b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.ExpandableListContextMenuInfo#packedPosition>
pub fn ExpandableListView_ExpandableListContextMenuInfo::get_packed_position(
  self : ExpandableListView_ExpandableListContextMenuInfo,
) -> Int64 {
  f_expandable_list_view_expandable_list_context_menu_info__packed_position.get_i64(
    self.0,
  )
}

///|
pub fn ExpandableListView_ExpandableListContextMenuInfo::set_packed_position(
  self : ExpandableListView_ExpandableListContextMenuInfo,
  value : Int64,
) -> Unit {
  f_expandable_list_view_expandable_list_context_menu_info__packed_position.set_i64(
    self.0,
    value,
  )
}

///|
let f_expandable_list_view_expandable_list_context_menu_info__target_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/ExpandableListView$ExpandableListContextMenuInfo", b"targetView",
  b"Landroid/view/View;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.ExpandableListContextMenuInfo#targetView>
pub fn ExpandableListView_ExpandableListContextMenuInfo::get_target_view(
  self : ExpandableListView_ExpandableListContextMenuInfo,
) -> @AndroidView.View? {
  match
    f_expandable_list_view_expandable_list_context_menu_info__target_view.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn ExpandableListView_ExpandableListContextMenuInfo::set_target_view(
  self : ExpandableListView_ExpandableListContextMenuInfo,
  value : @AndroidView.View,
) -> Unit {
  f_expandable_list_view_expandable_list_context_menu_info__target_view.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_expandable_list_view_expandable_list_context_menu_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView$ExpandableListContextMenuInfo", b"<init>",
  b"(Landroid/view/View;JJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.ExpandableListContextMenuInfo#ExpandableListContextMenuInfo(android.view.View,%20long,%20long)>
pub fn[T : @AndroidView.IsView] ExpandableListView_ExpandableListContextMenuInfo::new(
  target_view : T,
  packed_position : Int64,
  id : Int64,
) -> ExpandableListView_ExpandableListContextMenuInfo {
  let args = m_expandable_list_view_expandable_list_context_menu_info__new.borrow_args(
    3,
  )
  let held0 = target_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, packed_position)
  args.set_i64(2, id)
  let made = m_expandable_list_view_expandable_list_context_menu_info__new.invoke_new(
    args,
  )
  m_expandable_list_view_expandable_list_context_menu_info__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) =>
      ExpandableListView_ExpandableListContextMenuInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExpandableListView_ExpandableListContextMenuInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ExpandableListView_ExpandableListContextMenuInfo::cast(
  obj : T,
) -> ExpandableListView_ExpandableListContextMenuInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
