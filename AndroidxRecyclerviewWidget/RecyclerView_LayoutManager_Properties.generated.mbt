///|
/// Some general properties that a LayoutManager may want to use.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.Properties>
/// java: androidx.recyclerview.widget.RecyclerView$LayoutManager$Properties
pub struct RecyclerView_LayoutManager_Properties(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager_Properties with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager_Properties with fn from_jobject(
  obj,
) {
  RecyclerView_LayoutManager_Properties(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager_Properties with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties")
}

///|
pub impl Eq for RecyclerView_LayoutManager_Properties with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_LayoutManager_Properties with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_LayoutManager_Properties with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_LayoutManager_Properties with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_LayoutManager_Properties with Eq::{equal, not_equal}

///|
pub extend RecyclerView_LayoutManager_Properties with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_LayoutManager_Properties with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_LayoutManager_Properties with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_LayoutManager_Properties",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_LayoutManager_Properties with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_LayoutManager_Properties {
  fn as_recycler_view_layout_manager_properties(Self) -> RecyclerView_LayoutManager_Properties
}

///|
pub impl IsRecyclerView_LayoutManager_Properties for RecyclerView_LayoutManager_Properties with fn as_recycler_view_layout_manager_properties(
  self,
) {
  self
}

///|
pub extend RecyclerView_LayoutManager_Properties with IsRecyclerView_LayoutManager_Properties::{
  as_recycler_view_layout_manager_properties,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_LayoutManager_Properties with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_LayoutManager_Properties with @JavaLang.IsObject::{
  as_object,
}

///|
let f_recycler_view_layout_manager_properties__orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties", b"orientation",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.Properties#orientation>
pub fn RecyclerView_LayoutManager_Properties::get_orientation(
  self : RecyclerView_LayoutManager_Properties,
) -> Int32 {
  f_recycler_view_layout_manager_properties__orientation.get_i32(self.0)
}

///|
pub fn RecyclerView_LayoutManager_Properties::set_orientation(
  self : RecyclerView_LayoutManager_Properties,
  value : Int32,
) -> Unit {
  f_recycler_view_layout_manager_properties__orientation.set_i32(self.0, value)
}

///|
let f_recycler_view_layout_manager_properties__reverse_layout : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties", b"reverseLayout",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.Properties#reverseLayout>
pub fn RecyclerView_LayoutManager_Properties::get_reverse_layout(
  self : RecyclerView_LayoutManager_Properties,
) -> Bool {
  f_recycler_view_layout_manager_properties__reverse_layout.get_bool(self.0)
}

///|
pub fn RecyclerView_LayoutManager_Properties::set_reverse_layout(
  self : RecyclerView_LayoutManager_Properties,
  value : Bool,
) -> Unit {
  f_recycler_view_layout_manager_properties__reverse_layout.set_bool(
    self.0,
    value,
  )
}

///|
let f_recycler_view_layout_manager_properties__span_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties", b"spanCount",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.Properties#spanCount>
pub fn RecyclerView_LayoutManager_Properties::get_span_count(
  self : RecyclerView_LayoutManager_Properties,
) -> Int32 {
  f_recycler_view_layout_manager_properties__span_count.get_i32(self.0)
}

///|
pub fn RecyclerView_LayoutManager_Properties::set_span_count(
  self : RecyclerView_LayoutManager_Properties,
  value : Int32,
) -> Unit {
  f_recycler_view_layout_manager_properties__span_count.set_i32(self.0, value)
}

///|
let f_recycler_view_layout_manager_properties__stack_from_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties", b"stackFromEnd",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.Properties#stackFromEnd>
pub fn RecyclerView_LayoutManager_Properties::get_stack_from_end(
  self : RecyclerView_LayoutManager_Properties,
) -> Bool {
  f_recycler_view_layout_manager_properties__stack_from_end.get_bool(self.0)
}

///|
pub fn RecyclerView_LayoutManager_Properties::set_stack_from_end(
  self : RecyclerView_LayoutManager_Properties,
  value : Bool,
) -> Unit {
  f_recycler_view_layout_manager_properties__stack_from_end.set_bool(
    self.0,
    value,
  )
}

///|
let m_recycler_view_layout_manager_properties__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.Properties#Properties()>
pub fn RecyclerView_LayoutManager_Properties::new() -> RecyclerView_LayoutManager_Properties {
  let made = m_recycler_view_layout_manager_properties__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_LayoutManager_Properties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_LayoutManager_Properties::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_LayoutManager_Properties::cast(
  obj : T,
) -> RecyclerView_LayoutManager_Properties? {
  @JniRuntime.cast(obj.as_jobject())
}
