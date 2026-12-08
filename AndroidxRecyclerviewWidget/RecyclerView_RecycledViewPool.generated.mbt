///|
/// RecycledViewPool lets you share Views between multiple RecyclerViews.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecycledViewPool>
/// java: androidx.recyclerview.widget.RecyclerView$RecycledViewPool
pub struct RecyclerView_RecycledViewPool(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_RecycledViewPool with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_RecycledViewPool with fn from_jobject(
  obj,
) {
  RecyclerView_RecycledViewPool(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_RecycledViewPool with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$RecycledViewPool")
}

///|
pub impl Eq for RecyclerView_RecycledViewPool with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_RecycledViewPool with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_RecycledViewPool with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_RecycledViewPool with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_RecycledViewPool with Eq::{equal, not_equal}

///|
pub extend RecyclerView_RecycledViewPool with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_RecycledViewPool with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_RecycledViewPool with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_RecycledViewPool",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_RecycledViewPool with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_RecycledViewPool {
  fn as_recycler_view_recycled_view_pool(Self) -> RecyclerView_RecycledViewPool
}

///|
pub impl IsRecyclerView_RecycledViewPool for RecyclerView_RecycledViewPool with fn as_recycler_view_recycled_view_pool(
  self,
) {
  self
}

///|
pub extend RecyclerView_RecycledViewPool with IsRecyclerView_RecycledViewPool::{
  as_recycler_view_recycled_view_pool,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_RecycledViewPool with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_RecycledViewPool with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_recycled_view_pool__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$RecycledViewPool", b"clear", b"()V",
  false,
)

///|
/// Discard all ViewHolders.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecycledViewPool#clear()>
pub fn RecyclerView_RecycledViewPool::clear(
  self : RecyclerView_RecycledViewPool,
) -> Unit {
  m_recycler_view_recycled_view_pool__clear.invoke_void_0(self.0)
}

///|
let m_recycler_view_recycled_view_pool__get_recycled_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$RecycledViewPool", b"getRecycledView",
  b"(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", false,
)

///|
/// Acquire a ViewHolder of the specified type from the pool, or `null` if none are present.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecycledViewPool#getRecycledView(int)>
pub fn RecyclerView_RecycledViewPool::get_recycled_view(
  self : RecyclerView_RecycledViewPool,
  view_type : Int32,
) -> RecyclerView_ViewHolder? {
  let value = m_recycler_view_recycled_view_pool__get_recycled_view.invoke_obj_i32(
    self.0,
    view_type,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_recycler_view_recycled_view_pool__get_recycled_view_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$RecycledViewPool", b"getRecycledViewCount",
  b"(I)I", false,
)

///|
/// Returns the current number of Views held by the RecycledViewPool of the given view type.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecycledViewPool#getRecycledViewCount(int)>
pub fn RecyclerView_RecycledViewPool::get_recycled_view_count(
  self : RecyclerView_RecycledViewPool,
  view_type : Int32,
) -> Int32 {
  let value = m_recycler_view_recycled_view_pool__get_recycled_view_count.invoke_i32_i32(
    self.0,
    view_type,
  )
  value
}

///|
let m_recycler_view_recycled_view_pool__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$RecycledViewPool", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecycledViewPool#RecycledViewPool()>
pub fn RecyclerView_RecycledViewPool::new() -> RecyclerView_RecycledViewPool {
  let made = m_recycler_view_recycled_view_pool__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_RecycledViewPool::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_RecycledViewPool::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_recycled_view_pool__put_recycled_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$RecycledViewPool", b"putRecycledView",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Add a scrap ViewHolder to the pool.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecycledViewPool#putRecycledView(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_RecycledViewPool::put_recycled_view(
  self : RecyclerView_RecycledViewPool,
  scrap : T,
) -> Unit {
  m_recycler_view_recycled_view_pool__put_recycled_view.invoke_void_obj(
    self.0,
    scrap.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_recycler_view_recycled_view_pool__set_max_recycled_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$RecycledViewPool", b"setMaxRecycledViews",
  b"(II)V", false,
)

///|
/// Sets the maximum number of ViewHolders to hold in the pool before discarding.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecycledViewPool#setMaxRecycledViews(int,%20int)>
pub fn RecyclerView_RecycledViewPool::set_max_recycled_views(
  self : RecyclerView_RecycledViewPool,
  view_type : Int32,
  max : Int32,
) -> Unit {
  m_recycler_view_recycled_view_pool__set_max_recycled_views.invoke_void_i32_i32(
    self.0,
    view_type,
    max,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_RecycledViewPool::cast(
  obj : T,
) -> RecyclerView_RecycledViewPool? {
  @JniRuntime.cast(obj.as_jobject())
}
