///|
/// Helper for accessing features in `ListView`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewCompat>
/// java: androidx.core.widget.ListViewCompat
pub struct ListViewCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListViewCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListViewCompat with fn from_jobject(obj) {
  ListViewCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListViewCompat with fn static_class_name() {
  Some(b"androidx/core/widget/ListViewCompat")
}

///|
pub impl Eq for ListViewCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListViewCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListViewCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListViewCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListViewCompat with Eq::{equal, not_equal}

///|
pub extend ListViewCompat with Hash::{hash_combine, hash}

///|
pub extend ListViewCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ListViewCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListViewCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListViewCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsListViewCompat {
  fn as_list_view_compat(Self) -> ListViewCompat
}

///|
pub impl IsListViewCompat for ListViewCompat with fn as_list_view_compat(self) {
  self
}

///|
pub extend ListViewCompat with IsListViewCompat::{as_list_view_compat}

///|
pub impl @JavaLang.IsObject for ListViewCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListViewCompat with @JavaLang.IsObject::{as_object}

///|
let m_list_view_compat__can_scroll_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListViewCompat", b"canScrollList", b"(Landroid/widget/ListView;I)Z",
  true,
)

///|
/// Check if the items in the list can be scrolled in a certain direction.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewCompat#canScrollList(android.widget.ListView,%20int)>
pub fn[T : @AndroidWidget.IsListView] ListViewCompat::can_scroll_list(
  list_view : T,
  direction : Int32,
) -> Bool {
  let args = m_list_view_compat__can_scroll_list.borrow_args(2)
  let held0 = list_view.as_list_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_list_view_compat__can_scroll_list.invoke_static_bool(args)
  m_list_view_compat__can_scroll_list.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_list_view_compat__scroll_list_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListViewCompat", b"scrollListBy", b"(Landroid/widget/ListView;I)V",
  true,
)

///|
/// Scrolls the list items within the view by a specified number of pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewCompat#scrollListBy(android.widget.ListView,%20int)>
pub fn[T : @AndroidWidget.IsListView] ListViewCompat::scroll_list_by(
  list_view : T,
  y : Int32,
) -> Unit {
  let args = m_list_view_compat__scroll_list_by.borrow_args(2)
  let held0 = list_view.as_list_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, y)
  m_list_view_compat__scroll_list_by.invoke_static_void(args)
  m_list_view_compat__scroll_list_by.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ListViewCompat::cast(
  obj : T,
) -> ListViewCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
