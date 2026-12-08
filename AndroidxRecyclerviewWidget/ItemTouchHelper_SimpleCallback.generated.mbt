///|
/// A simple wrapper to the default Callback which you can construct with drag and swipe directions and this class will handle the flag callbacks.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.SimpleCallback>
/// java: androidx.recyclerview.widget.ItemTouchHelper$SimpleCallback
pub struct ItemTouchHelper_SimpleCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_SimpleCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_SimpleCallback with fn from_jobject(
  obj,
) {
  ItemTouchHelper_SimpleCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_SimpleCallback with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ItemTouchHelper$SimpleCallback")
}

///|
pub impl Eq for ItemTouchHelper_SimpleCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ItemTouchHelper_SimpleCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ItemTouchHelper_SimpleCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ItemTouchHelper_SimpleCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ItemTouchHelper_SimpleCallback with Eq::{equal, not_equal}

///|
pub extend ItemTouchHelper_SimpleCallback with Hash::{hash_combine, hash}

///|
pub extend ItemTouchHelper_SimpleCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ItemTouchHelper_SimpleCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ItemTouchHelper_SimpleCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ItemTouchHelper_SimpleCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsItemTouchHelper_SimpleCallback {
  fn as_item_touch_helper_simple_callback(Self) -> ItemTouchHelper_SimpleCallback
}

///|
pub impl IsItemTouchHelper_SimpleCallback for ItemTouchHelper_SimpleCallback with fn as_item_touch_helper_simple_callback(
  self,
) {
  self
}

///|
pub extend ItemTouchHelper_SimpleCallback with IsItemTouchHelper_SimpleCallback::{
  as_item_touch_helper_simple_callback,
}

///|
pub impl IsItemTouchHelper_Callback for ItemTouchHelper_SimpleCallback with fn as_item_touch_helper_callback(
  self,
) {
  ItemTouchHelper_Callback::from_jobject(self.0)
}

///|
pub extend ItemTouchHelper_SimpleCallback with IsItemTouchHelper_Callback::{
  as_item_touch_helper_callback,
}

///|
pub impl @JavaLang.IsObject for ItemTouchHelper_SimpleCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ItemTouchHelper_SimpleCallback with @JavaLang.IsObject::{as_object}

///|
let m_item_touch_helper_simple_callback__get_drag_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$SimpleCallback", b"getDragDirs",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I",
  false,
)

///|
/// Returns the drag directions for the provided ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.SimpleCallback#getDragDirs(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::get_drag_dirs(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T0,
  view_holder : T1,
) -> Int32 {
  let args = m_item_touch_helper_simple_callback__get_drag_dirs.borrow_args(2)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let value = m_item_touch_helper_simple_callback__get_drag_dirs.invoke_i32(
    self.0,
    args,
  )
  m_item_touch_helper_simple_callback__get_drag_dirs.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_item_touch_helper_simple_callback__get_movement_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$SimpleCallback", b"getMovementFlags",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.SimpleCallback#getMovementFlags(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::get_movement_flags(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T0,
  view_holder : T1,
) -> Int32 {
  let args = m_item_touch_helper_simple_callback__get_movement_flags.borrow_args(
    2,
  )
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let value = m_item_touch_helper_simple_callback__get_movement_flags.invoke_i32(
    self.0,
    args,
  )
  m_item_touch_helper_simple_callback__get_movement_flags.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_item_touch_helper_simple_callback__get_swipe_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$SimpleCallback", b"getSwipeDirs",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I",
  false,
)

///|
/// Returns the swipe directions for the provided ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.SimpleCallback#getSwipeDirs(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::get_swipe_dirs(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T0,
  view_holder : T1,
) -> Int32 {
  let args = m_item_touch_helper_simple_callback__get_swipe_dirs.borrow_args(2)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let value = m_item_touch_helper_simple_callback__get_swipe_dirs.invoke_i32(
    self.0,
    args,
  )
  m_item_touch_helper_simple_callback__get_swipe_dirs.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_item_touch_helper_simple_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$SimpleCallback", b"<init>", b"(II)V",
  false,
)

///|
/// Creates a Callback for the given drag and swipe allowance.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.SimpleCallback#SimpleCallback(int,%20int)>
pub fn ItemTouchHelper_SimpleCallback::new(
  drag_dirs : Int32,
  swipe_dirs : Int32,
) -> ItemTouchHelper_SimpleCallback {
  let args = m_item_touch_helper_simple_callback__new.borrow_args(2)
  args.set_i32(0, drag_dirs)
  args.set_i32(1, swipe_dirs)
  let made = m_item_touch_helper_simple_callback__new.invoke_new(args)
  m_item_touch_helper_simple_callback__new.release_args()
  match made {
    Some(obj) => ItemTouchHelper_SimpleCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ItemTouchHelper_SimpleCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_item_touch_helper_simple_callback__set_default_drag_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$SimpleCallback", b"setDefaultDragDirs",
  b"(I)V", false,
)

///|
/// Updates the default drag directions.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.SimpleCallback#setDefaultDragDirs(int)>
pub fn ItemTouchHelper_SimpleCallback::set_default_drag_dirs(
  self : ItemTouchHelper_SimpleCallback,
  default_drag_dirs : Int32,
) -> Unit {
  m_item_touch_helper_simple_callback__set_default_drag_dirs.invoke_void_i32(
    self.0,
    default_drag_dirs,
  )
}

///|
let m_item_touch_helper_simple_callback__set_default_swipe_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$SimpleCallback", b"setDefaultSwipeDirs",
  b"(I)V", false,
)

///|
/// Updates the default swipe directions.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.SimpleCallback#setDefaultSwipeDirs(int)>
pub fn ItemTouchHelper_SimpleCallback::set_default_swipe_dirs(
  self : ItemTouchHelper_SimpleCallback,
  default_swipe_dirs : Int32,
) -> Unit {
  m_item_touch_helper_simple_callback__set_default_swipe_dirs.invoke_void_i32(
    self.0,
    default_swipe_dirs,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ItemTouchHelper_SimpleCallback::cast(
  obj : T,
) -> ItemTouchHelper_SimpleCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Converts a given set of flags to absolution direction which means `#START` and `#END` are replaced with `#LEFT` and `#RIGHT` depending on the layout direction.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#convertToAbsoluteDirection(int,%20int)>
pub fn ItemTouchHelper_SimpleCallback::convert_to_absolute_direction(
  self : ItemTouchHelper_SimpleCallback,
  flags : Int32,
  layout_direction : Int32,
) -> Int32 {
  self
  .as_item_touch_helper_callback()
  .convert_to_absolute_direction(flags, layout_direction)
}

///|
/// Return true if the current ViewHolder can be dropped over the the target ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#canDropOver(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_ViewHolder,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_SimpleCallback::can_drop_over(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T0,
  current : T1,
  target : T2,
) -> Bool {
  self
  .as_item_touch_helper_callback()
  .can_drop_over(recycler_view, current, target)
}

///|
/// Called when ItemTouchHelper wants to move the dragged item from its old position to the new position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onMove(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_ViewHolder,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_SimpleCallback::on_move(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T0,
  view_holder : T1,
  target : T2,
) -> Bool {
  self
  .as_item_touch_helper_callback()
  .on_move(recycler_view, view_holder, target)
}

///|
/// Returns whether ItemTouchHelper should start a drag and drop operation if an item is long pressed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#isLongPressDragEnabled()>
pub fn ItemTouchHelper_SimpleCallback::is_long_press_drag_enabled(
  self : ItemTouchHelper_SimpleCallback,
) -> Bool {
  self.as_item_touch_helper_callback().is_long_press_drag_enabled()
}

///|
/// Returns whether ItemTouchHelper should start a swipe operation if a pointer is swiped over the View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#isItemViewSwipeEnabled()>
pub fn ItemTouchHelper_SimpleCallback::is_item_view_swipe_enabled(
  self : ItemTouchHelper_SimpleCallback,
) -> Bool {
  self.as_item_touch_helper_callback().is_item_view_swipe_enabled()
}

///|
/// When finding views under a dragged view, by default, ItemTouchHelper searches for views that overlap with the dragged View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getBoundingBoxMargin()>
pub fn ItemTouchHelper_SimpleCallback::bounding_box_margin(
  self : ItemTouchHelper_SimpleCallback,
) -> Int32 {
  self.as_item_touch_helper_callback().bounding_box_margin()
}

///|
/// Returns the fraction that the user should move the View to be considered as swiped.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getSwipeThreshold(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::get_swipe_threshold(
  self : ItemTouchHelper_SimpleCallback,
  view_holder : T,
) -> Float {
  self.as_item_touch_helper_callback().get_swipe_threshold(view_holder)
}

///|
/// Returns the fraction that the user should move the View to be considered as it is dragged.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getMoveThreshold(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::get_move_threshold(
  self : ItemTouchHelper_SimpleCallback,
  view_holder : T,
) -> Float {
  self.as_item_touch_helper_callback().get_move_threshold(view_holder)
}

///|
/// Defines the minimum velocity which will be considered as a swipe action by the user.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getSwipeEscapeVelocity(float)>
pub fn ItemTouchHelper_SimpleCallback::get_swipe_escape_velocity(
  self : ItemTouchHelper_SimpleCallback,
  default_value : Float,
) -> Float {
  self.as_item_touch_helper_callback().get_swipe_escape_velocity(default_value)
}

///|
/// Defines the maximum velocity ItemTouchHelper will ever calculate for pointer movements.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getSwipeVelocityThreshold(float)>
pub fn ItemTouchHelper_SimpleCallback::get_swipe_velocity_threshold(
  self : ItemTouchHelper_SimpleCallback,
  default_value : Float,
) -> Float {
  self
  .as_item_touch_helper_callback()
  .get_swipe_velocity_threshold(default_value)
}

///|
/// Called by ItemTouchHelper to select a drop target from the list of ViewHolders that are under the dragged View.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List<Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;II)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#chooseDropTarget(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20java.util.List,%20int,%20int)>
pub fn[T0 : IsRecyclerView_ViewHolder, T1 : @JavaUtil.IsList] ItemTouchHelper_SimpleCallback::choose_drop_target(
  self : ItemTouchHelper_SimpleCallback,
  selected : T0,
  drop_targets : T1,
  cur_x : Int32,
  cur_y : Int32,
) -> RecyclerView_ViewHolder? {
  self
  .as_item_touch_helper_callback()
  .choose_drop_target(selected, drop_targets, cur_x, cur_y)
}

///|
/// Called when a ViewHolder is swiped by the user.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onSwiped(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::on_swiped(
  self : ItemTouchHelper_SimpleCallback,
  view_holder : T,
  direction : Int32,
) -> Unit {
  self.as_item_touch_helper_callback().on_swiped(view_holder, direction)
}

///|
/// Called when the ViewHolder swiped or dragged by the ItemTouchHelper is changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onSelectedChanged(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::on_selected_changed(
  self : ItemTouchHelper_SimpleCallback,
  view_holder : T?,
  action_state : Int32,
) -> Unit {
  self
  .as_item_touch_helper_callback()
  .on_selected_changed(view_holder, action_state)
}

///|
/// Called when `#onMove(RecyclerView, ViewHolder, ViewHolder)` returns true.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onMoved(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20int,%20int)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_ViewHolder,
  T3 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_SimpleCallback::on_moved(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T0,
  view_holder : T1,
  from_pos : Int32,
  target : T3,
  to_pos : Int32,
  x : Int32,
  y : Int32,
) -> Unit {
  self
  .as_item_touch_helper_callback()
  .on_moved(recycler_view, view_holder, from_pos, target, to_pos, x, y)
}

///|
/// Called by the ItemTouchHelper when the user interaction with an element is over and it also completed its animation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#clearView(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_ViewHolder] ItemTouchHelper_SimpleCallback::clear_view(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T0,
  view_holder : T1,
) -> Unit {
  self.as_item_touch_helper_callback().clear_view(recycler_view, view_holder)
}

///|
/// Called by ItemTouchHelper on RecyclerView's onDraw callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onChildDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20float,%20float,%20int,%20boolean)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_SimpleCallback::on_child_draw(
  self : ItemTouchHelper_SimpleCallback,
  c : T0,
  recycler_view : T1,
  view_holder : T2,
  d_x : Float,
  d_y : Float,
  action_state : Int32,
  is_currently_active : Bool,
) -> Unit {
  self
  .as_item_touch_helper_callback()
  .on_child_draw(
    c, recycler_view, view_holder, d_x, d_y, action_state, is_currently_active,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onChildDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20float,%20float,%20int,%20boolean)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_SimpleCallback::on_child_draw_over(
  self : ItemTouchHelper_SimpleCallback,
  c : T0,
  recycler_view : T1,
  view_holder : T2,
  d_x : Float,
  d_y : Float,
  action_state : Int32,
  is_currently_active : Bool,
) -> Unit {
  self
  .as_item_touch_helper_callback()
  .on_child_draw_over(
    c, recycler_view, view_holder, d_x, d_y, action_state, is_currently_active,
  )
}

///|
/// Called by the ItemTouchHelper when user action finished on a ViewHolder and now the View will be animated to its final position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getAnimationDuration(androidx.recyclerview.widget.RecyclerView,%20int,%20float,%20float)>
pub fn[T : IsRecyclerView] ItemTouchHelper_SimpleCallback::get_animation_duration(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T,
  animation_type : Int32,
  animate_dx : Float,
  animate_dy : Float,
) -> Int64 {
  self
  .as_item_touch_helper_callback()
  .get_animation_duration(recycler_view, animation_type, animate_dx, animate_dy)
}

///|
/// Called by the ItemTouchHelper when user is dragging a view out of bounds.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#interpolateOutOfBoundsScroll(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20int,%20long)>
pub fn[T : IsRecyclerView] ItemTouchHelper_SimpleCallback::interpolate_out_of_bounds_scroll(
  self : ItemTouchHelper_SimpleCallback,
  recycler_view : T,
  view_size : Int32,
  view_size_out_of_bounds : Int32,
  total_size : Int32,
  ms_since_start_scroll : Int64,
) -> Int32 {
  self
  .as_item_touch_helper_callback()
  .interpolate_out_of_bounds_scroll(
    recycler_view, view_size, view_size_out_of_bounds, total_size, ms_since_start_scroll,
  )
}
