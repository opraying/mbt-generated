///|
/// This wear-specific implementation of `LinearLayoutManager` provides basic offsetting logic for updating child layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager>
/// java: androidx.wear.widget.WearableLinearLayoutManager
pub struct WearableLinearLayoutManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WearableLinearLayoutManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WearableLinearLayoutManager with fn from_jobject(
  obj,
) {
  WearableLinearLayoutManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for WearableLinearLayoutManager with fn static_class_name() {
  Some(b"androidx/wear/widget/WearableLinearLayoutManager")
}

///|
pub impl Eq for WearableLinearLayoutManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WearableLinearLayoutManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WearableLinearLayoutManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WearableLinearLayoutManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WearableLinearLayoutManager with Eq::{equal, not_equal}

///|
pub extend WearableLinearLayoutManager with Hash::{hash_combine, hash}

///|
pub extend WearableLinearLayoutManager with Show::{output, to_string}

///|
pub impl @debug.Debug for WearableLinearLayoutManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WearableLinearLayoutManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WearableLinearLayoutManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsWearableLinearLayoutManager {
  fn as_wearable_linear_layout_manager(Self) -> WearableLinearLayoutManager
}

///|
pub impl IsWearableLinearLayoutManager for WearableLinearLayoutManager with fn as_wearable_linear_layout_manager(
  self,
) {
  self
}

///|
pub extend WearableLinearLayoutManager with IsWearableLinearLayoutManager::{
  as_wearable_linear_layout_manager,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsItemTouchHelper_ViewDropHandler for WearableLinearLayoutManager with fn as_item_touch_helper_view_drop_handler(
  self,
) {
  @AndroidxRecyclerviewWidget.ItemTouchHelper_ViewDropHandler::from_jobject(
    self.0,
  )
}

///|
pub extend WearableLinearLayoutManager with @AndroidxRecyclerviewWidget.IsItemTouchHelper_ViewDropHandler::{
  as_item_touch_helper_view_drop_handler,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsLinearLayoutManager for WearableLinearLayoutManager with fn as_linear_layout_manager(
  self,
) {
  @AndroidxRecyclerviewWidget.LinearLayoutManager::from_jobject(self.0)
}

///|
pub extend WearableLinearLayoutManager with @AndroidxRecyclerviewWidget.IsLinearLayoutManager::{
  as_linear_layout_manager,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsRecyclerView_LayoutManager for WearableLinearLayoutManager with fn as_recycler_view_layout_manager(
  self,
) {
  @AndroidxRecyclerviewWidget.RecyclerView_LayoutManager::from_jobject(self.0)
}

///|
pub extend WearableLinearLayoutManager with @AndroidxRecyclerviewWidget.IsRecyclerView_LayoutManager::{
  as_recycler_view_layout_manager,
}

///|
pub impl @AndroidxRecyclerviewWidget.IsRecyclerView_SmoothScroller_ScrollVectorProvider for WearableLinearLayoutManager with fn as_recycler_view_smooth_scroller_scroll_vector_provider(
  self,
) {
  @AndroidxRecyclerviewWidget.RecyclerView_SmoothScroller_ScrollVectorProvider::from_jobject(
    self.0,
  )
}

///|
pub extend WearableLinearLayoutManager with @AndroidxRecyclerviewWidget.IsRecyclerView_SmoothScroller_ScrollVectorProvider::{
  as_recycler_view_smooth_scroller_scroll_vector_provider,
}

///|
pub impl @JavaLang.IsObject for WearableLinearLayoutManager with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WearableLinearLayoutManager with @JavaLang.IsObject::{as_object}

///|
let m_wearable_linear_layout_manager__layout_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager", b"getLayoutCallback", b"()Landroidx/wear/widget/WearableLinearLayoutManager$LayoutCallback;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager#getLayoutCallback()>
pub fn WearableLinearLayoutManager::layout_callback(
  self : WearableLinearLayoutManager,
) -> WearableLinearLayoutManager_LayoutCallback? {
  let value = m_wearable_linear_layout_manager__layout_callback.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(WearableLinearLayoutManager_LayoutCallback::from_jobject(obj))
  }
}

///|
let m_wearable_linear_layout_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Creates a `WearableLinearLayoutManager` for a vertical list.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager#WearableLinearLayoutManager(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WearableLinearLayoutManager::new(
  context : T,
) -> WearableLinearLayoutManager {
  let made = m_wearable_linear_layout_manager__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => WearableLinearLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WearableLinearLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_wearable_linear_layout_manager__new_layout_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager", b"<init>", b"(Landroid/content/Context;Landroidx/wear/widget/WearableLinearLayoutManager$LayoutCallback;)V",
  false,
)

///|
/// Creates a `WearableLinearLayoutManager` for a vertical list.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager#WearableLinearLayoutManager(android.content.Context,%20androidx.wear.widget.WearableLinearLayoutManager.LayoutCallback)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsWearableLinearLayoutManager_LayoutCallback,
] WearableLinearLayoutManager::new_layout_callback(
  context : T0,
  layout_callback : T1,
) -> WearableLinearLayoutManager {
  let args = m_wearable_linear_layout_manager__new_layout_callback.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout_callback
    .as_wearable_linear_layout_manager_layout_callback()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_wearable_linear_layout_manager__new_layout_callback.invoke_new(
    args,
  )
  m_wearable_linear_layout_manager__new_layout_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WearableLinearLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WearableLinearLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_wearable_linear_layout_manager__on_layout_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager", b"onLayoutChildren", b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager#onLayoutChildren(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidxRecyclerviewWidget.IsRecyclerView_Recycler,
  T1 : @AndroidxRecyclerviewWidget.IsRecyclerView_State,
] WearableLinearLayoutManager::on_layout_children(
  self : WearableLinearLayoutManager,
  recycler : T0,
  state : T1,
) -> Unit {
  m_wearable_linear_layout_manager__on_layout_children.invoke_void_obj_obj(
    self.0,
    recycler.as_recycler_view_recycler().as_jobject(),
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_wearable_linear_layout_manager__scroll_vertically_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager", b"scrollVerticallyBy", b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager#scrollVerticallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T1 : @AndroidxRecyclerviewWidget.IsRecyclerView_Recycler,
  T2 : @AndroidxRecyclerviewWidget.IsRecyclerView_State,
] WearableLinearLayoutManager::scroll_vertically_by(
  self : WearableLinearLayoutManager,
  dy : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_wearable_linear_layout_manager__scroll_vertically_by.borrow_args(
    3,
  )
  args.set_i32(0, dy)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_wearable_linear_layout_manager__scroll_vertically_by.invoke_i32(
    self.0,
    args,
  )
  m_wearable_linear_layout_manager__scroll_vertically_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_wearable_linear_layout_manager__set_layout_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/WearableLinearLayoutManager", b"setLayoutCallback", b"(Landroidx/wear/widget/WearableLinearLayoutManager$LayoutCallback;)V",
  false,
)

///|
/// Set a particular instance of the layout callback for this `WearableLinearLayoutManager`.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/WearableLinearLayoutManager#setLayoutCallback(androidx.wear.widget.WearableLinearLayoutManager.LayoutCallback)>
pub fn[T : IsWearableLinearLayoutManager_LayoutCallback] WearableLinearLayoutManager::set_layout_callback(
  self : WearableLinearLayoutManager,
  layout_callback : T?,
) -> Unit {
  let held0 = match layout_callback {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_wearable_linear_layout_manager_layout_callback().as_jobject()
  }
  m_wearable_linear_layout_manager__set_layout_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WearableLinearLayoutManager::cast(
  obj : T,
) -> WearableLinearLayoutManager? {
  @JniRuntime.cast(obj.as_jobject())
}
