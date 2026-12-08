///|
/// A simple data structure that holds information about an item's bounds.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo>
/// java: androidx.recyclerview.widget.RecyclerView$ItemAnimator$ItemHolderInfo
pub struct RecyclerView_ItemAnimator_ItemHolderInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_ItemHolderInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_ItemHolderInfo with fn from_jobject(
  obj,
) {
  RecyclerView_ItemAnimator_ItemHolderInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_ItemHolderInfo with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo")
}

///|
pub impl Eq for RecyclerView_ItemAnimator_ItemHolderInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_ItemAnimator_ItemHolderInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_ItemAnimator_ItemHolderInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_ItemAnimator_ItemHolderInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_ItemAnimator_ItemHolderInfo with Eq::{equal, not_equal}

///|
pub extend RecyclerView_ItemAnimator_ItemHolderInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_ItemAnimator_ItemHolderInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_ItemAnimator_ItemHolderInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_ItemAnimator_ItemHolderInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_ItemAnimator_ItemHolderInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_ItemAnimator_ItemHolderInfo {
  fn as_recycler_view_item_animator_item_holder_info(Self) -> RecyclerView_ItemAnimator_ItemHolderInfo
}

///|
pub impl IsRecyclerView_ItemAnimator_ItemHolderInfo for RecyclerView_ItemAnimator_ItemHolderInfo with fn as_recycler_view_item_animator_item_holder_info(
  self,
) {
  self
}

///|
pub extend RecyclerView_ItemAnimator_ItemHolderInfo with IsRecyclerView_ItemAnimator_ItemHolderInfo::{
  as_recycler_view_item_animator_item_holder_info,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_ItemAnimator_ItemHolderInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_ItemAnimator_ItemHolderInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_recycler_view_item_animator_item_holder_info__bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"bottom",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#bottom>
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::get_bottom(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
) -> Int32 {
  f_recycler_view_item_animator_item_holder_info__bottom.get_i32(self.0)
}

///|
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::set_bottom(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
  value : Int32,
) -> Unit {
  f_recycler_view_item_animator_item_holder_info__bottom.set_i32(self.0, value)
}

///|
let f_recycler_view_item_animator_item_holder_info__change_flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"changeFlags",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#changeFlags>
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::get_change_flags(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
) -> Int32 {
  f_recycler_view_item_animator_item_holder_info__change_flags.get_i32(self.0)
}

///|
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::set_change_flags(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
  value : Int32,
) -> Unit {
  f_recycler_view_item_animator_item_holder_info__change_flags.set_i32(
    self.0,
    value,
  )
}

///|
let f_recycler_view_item_animator_item_holder_info__left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"left",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#left>
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::get_left(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
) -> Int32 {
  f_recycler_view_item_animator_item_holder_info__left.get_i32(self.0)
}

///|
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::set_left(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
  value : Int32,
) -> Unit {
  f_recycler_view_item_animator_item_holder_info__left.set_i32(self.0, value)
}

///|
let f_recycler_view_item_animator_item_holder_info__right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"right",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#right>
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::get_right(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
) -> Int32 {
  f_recycler_view_item_animator_item_holder_info__right.get_i32(self.0)
}

///|
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::set_right(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
  value : Int32,
) -> Unit {
  f_recycler_view_item_animator_item_holder_info__right.set_i32(self.0, value)
}

///|
let f_recycler_view_item_animator_item_holder_info__top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"top",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#top>
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::get_top(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
) -> Int32 {
  f_recycler_view_item_animator_item_holder_info__top.get_i32(self.0)
}

///|
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::set_top(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
  value : Int32,
) -> Unit {
  f_recycler_view_item_animator_item_holder_info__top.set_i32(self.0, value)
}

///|
let m_recycler_view_item_animator_item_holder_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#ItemHolderInfo()>
pub fn RecyclerView_ItemAnimator_ItemHolderInfo::new() -> RecyclerView_ItemAnimator_ItemHolderInfo {
  let made = m_recycler_view_item_animator_item_holder_info__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_ItemAnimator_ItemHolderInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ItemAnimator_ItemHolderInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_recycler_view_item_animator_item_holder_info__set_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"setFrom",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;",
  false,
)

///|
/// Sets the `#left`, `#top`, `#right` and `#bottom` values from the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#setFrom(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator_ItemHolderInfo::set_from(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
  holder : T,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  let value = m_recycler_view_item_animator_item_holder_info__set_from.invoke_obj_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ItemAnimator_ItemHolderInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RecyclerView_ItemAnimator_ItemHolderInfo::from_jobject(obj)
  }
}

///|
let m_recycler_view_item_animator_item_holder_info__set_from_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo", b"setFrom",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;",
  false,
)

///|
/// Sets the `#left`, `#top`, `#right` and `#bottom` values from the given ViewHolder and sets the `#changeFlags` to the given flags parameter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemHolderInfo#setFrom(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator_ItemHolderInfo::set_from_int(
  self : RecyclerView_ItemAnimator_ItemHolderInfo,
  holder : T,
  flags : Int32,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  let args = m_recycler_view_item_animator_item_holder_info__set_from_int.borrow_args(
    2,
  )
  let held0 = holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_recycler_view_item_animator_item_holder_info__set_from_int.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_item_animator_item_holder_info__set_from_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ItemAnimator_ItemHolderInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RecyclerView_ItemAnimator_ItemHolderInfo::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_ItemAnimator_ItemHolderInfo::cast(
  obj : T,
) -> RecyclerView_ItemAnimator_ItemHolderInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
