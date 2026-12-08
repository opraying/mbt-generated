///|
/// This class is the contract between ItemTouchHelper and your application.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback>
/// java: androidx.recyclerview.widget.ItemTouchHelper$Callback
pub struct ItemTouchHelper_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_Callback with fn from_jobject(
  obj,
) {
  ItemTouchHelper_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ItemTouchHelper_Callback with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ItemTouchHelper$Callback")
}

///|
pub impl Eq for ItemTouchHelper_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ItemTouchHelper_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ItemTouchHelper_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ItemTouchHelper_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ItemTouchHelper_Callback with Eq::{equal, not_equal}

///|
pub extend ItemTouchHelper_Callback with Hash::{hash_combine, hash}

///|
pub extend ItemTouchHelper_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for ItemTouchHelper_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ItemTouchHelper_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ItemTouchHelper_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsItemTouchHelper_Callback {
  fn as_item_touch_helper_callback(Self) -> ItemTouchHelper_Callback
}

///|
pub impl IsItemTouchHelper_Callback for ItemTouchHelper_Callback with fn as_item_touch_helper_callback(
  self,
) {
  self
}

///|
pub extend ItemTouchHelper_Callback with IsItemTouchHelper_Callback::{
  as_item_touch_helper_callback,
}

///|
pub impl @JavaLang.IsObject for ItemTouchHelper_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ItemTouchHelper_Callback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#DEFAULT_DRAG_ANIMATION_DURATION>
pub const ItemTouchHelper_Callback_DEFAULT_DRAG_ANIMATION_DURATION : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#DEFAULT_SWIPE_ANIMATION_DURATION>
pub const ItemTouchHelper_Callback_DEFAULT_SWIPE_ANIMATION_DURATION : Int32 = 250

///|
let m_item_touch_helper_callback__bounding_box_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getBoundingBoxMargin",
  b"()I", false,
)

///|
/// When finding views under a dragged view, by default, ItemTouchHelper searches for views that overlap with the dragged View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getBoundingBoxMargin()>
pub fn ItemTouchHelper_Callback::bounding_box_margin(
  self : ItemTouchHelper_Callback,
) -> Int32 {
  let value = m_item_touch_helper_callback__bounding_box_margin.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_item_touch_helper_callback__can_drop_over : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"canDropOver", b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
  false,
)

///|
/// Return true if the current ViewHolder can be dropped over the the target ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#canDropOver(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_ViewHolder,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_Callback::can_drop_over(
  self : ItemTouchHelper_Callback,
  recycler_view : T0,
  current : T1,
  target : T2,
) -> Bool {
  let args = m_item_touch_helper_callback__can_drop_over.borrow_args(3)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = current.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_recycler_view_view_holder().as_jobject()
  args.set_obj(2, held2)
  let value = m_item_touch_helper_callback__can_drop_over.invoke_bool(
    self.0,
    args,
  )
  m_item_touch_helper_callback__can_drop_over.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_item_touch_helper_callback__choose_drop_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"chooseDropTarget",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List;II)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// Called by ItemTouchHelper to select a drop target from the list of ViewHolders that are under the dragged View.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List<Landroidx/recyclerview/widget/RecyclerView$ViewHolder;>;II)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#chooseDropTarget(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20java.util.List,%20int,%20int)>
pub fn[T0 : IsRecyclerView_ViewHolder, T1 : @JavaUtil.IsList] ItemTouchHelper_Callback::choose_drop_target(
  self : ItemTouchHelper_Callback,
  selected : T0,
  drop_targets : T1,
  cur_x : Int32,
  cur_y : Int32,
) -> RecyclerView_ViewHolder? {
  let args = m_item_touch_helper_callback__choose_drop_target.borrow_args(4)
  let held0 = selected.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = drop_targets.as_list().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, cur_x)
  args.set_i32(3, cur_y)
  let value = m_item_touch_helper_callback__choose_drop_target.invoke_obj(
    self.0,
    args,
  )
  m_item_touch_helper_callback__choose_drop_target.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_item_touch_helper_callback__clear_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"clearView", b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called by the ItemTouchHelper when the user interaction with an element is over and it also completed its animation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#clearView(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_ViewHolder] ItemTouchHelper_Callback::clear_view(
  self : ItemTouchHelper_Callback,
  recycler_view : T0,
  view_holder : T1,
) -> Unit {
  m_item_touch_helper_callback__clear_view.invoke_void_obj_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_item_touch_helper_callback__convert_to_absolute_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"convertToAbsoluteDirection",
  b"(II)I", false,
)

///|
/// Converts a given set of flags to absolution direction which means `#START` and `#END` are replaced with `#LEFT` and `#RIGHT` depending on the layout direction.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#convertToAbsoluteDirection(int,%20int)>
pub fn ItemTouchHelper_Callback::convert_to_absolute_direction(
  self : ItemTouchHelper_Callback,
  flags : Int32,
  layout_direction : Int32,
) -> Int32 {
  let value = m_item_touch_helper_callback__convert_to_absolute_direction.invoke_i32_i32_i32(
    self.0,
    flags,
    layout_direction,
  )
  value
}

///|
let m_item_touch_helper_callback__convert_to_relative_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"convertToRelativeDirection",
  b"(II)I", true,
)

///|
/// Replaces a movement direction with its relative version by taking layout direction into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#convertToRelativeDirection(int,%20int)>
pub fn ItemTouchHelper_Callback::convert_to_relative_direction(
  flags : Int32,
  layout_direction : Int32,
) -> Int32 {
  let args = m_item_touch_helper_callback__convert_to_relative_direction.borrow_args(
    2,
  )
  args.set_i32(0, flags)
  args.set_i32(1, layout_direction)
  let value = m_item_touch_helper_callback__convert_to_relative_direction.invoke_static_i32(
    args,
  )
  m_item_touch_helper_callback__convert_to_relative_direction.release_args()
  value
}

///|
let m_item_touch_helper_callback__default_ui_util : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getDefaultUIUtil",
  b"()Landroidx/recyclerview/widget/ItemTouchUIUtil;", true,
)

///|
/// Returns the `ItemTouchUIUtil` that is used by the `Callback` class for visual changes on Views in response to user interactions.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getDefaultUIUtil()>
pub fn ItemTouchHelper_Callback::default_ui_util() -> ItemTouchUIUtil {
  let value = m_item_touch_helper_callback__default_ui_util.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ItemTouchUIUtil::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ItemTouchUIUtil::from_jobject(obj)
  }
}

///|
let m_item_touch_helper_callback__get_animation_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getAnimationDuration",
  b"(Landroidx/recyclerview/widget/RecyclerView;IFF)J", false,
)

///|
/// Called by the ItemTouchHelper when user action finished on a ViewHolder and now the View will be animated to its final position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getAnimationDuration(androidx.recyclerview.widget.RecyclerView,%20int,%20float,%20float)>
pub fn[T : IsRecyclerView] ItemTouchHelper_Callback::get_animation_duration(
  self : ItemTouchHelper_Callback,
  recycler_view : T,
  animation_type : Int32,
  animate_dx : Float,
  animate_dy : Float,
) -> Int64 {
  let args = m_item_touch_helper_callback__get_animation_duration.borrow_args(4)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, animation_type)
  args.set_f32(2, animate_dx)
  args.set_f32(3, animate_dy)
  let value = m_item_touch_helper_callback__get_animation_duration.invoke_i64(
    self.0,
    args,
  )
  m_item_touch_helper_callback__get_animation_duration.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_item_touch_helper_callback__get_move_threshold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getMoveThreshold",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)F", false,
)

///|
/// Returns the fraction that the user should move the View to be considered as it is dragged.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getMoveThreshold(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_Callback::get_move_threshold(
  self : ItemTouchHelper_Callback,
  view_holder : T,
) -> Float {
  let args = m_item_touch_helper_callback__get_move_threshold.borrow_args(1)
  let held0 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let value = m_item_touch_helper_callback__get_move_threshold.invoke_f32(
    self.0,
    args,
  )
  m_item_touch_helper_callback__get_move_threshold.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_item_touch_helper_callback__get_movement_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getMovementFlags",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I",
  false,
)

///|
/// Should return a composite flag which defines the enabled move directions in each state (idle, swiping, dragging).
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getMovementFlags(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_ViewHolder] ItemTouchHelper_Callback::get_movement_flags(
  self : ItemTouchHelper_Callback,
  recycler_view : T0,
  view_holder : T1,
) -> Int32 {
  let args = m_item_touch_helper_callback__get_movement_flags.borrow_args(2)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let value = m_item_touch_helper_callback__get_movement_flags.invoke_i32(
    self.0,
    args,
  )
  m_item_touch_helper_callback__get_movement_flags.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_item_touch_helper_callback__get_swipe_escape_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getSwipeEscapeVelocity",
  b"(F)F", false,
)

///|
/// Defines the minimum velocity which will be considered as a swipe action by the user.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getSwipeEscapeVelocity(float)>
pub fn ItemTouchHelper_Callback::get_swipe_escape_velocity(
  self : ItemTouchHelper_Callback,
  default_value : Float,
) -> Float {
  let args = m_item_touch_helper_callback__get_swipe_escape_velocity.borrow_args(
    1,
  )
  args.set_f32(0, default_value)
  let value = m_item_touch_helper_callback__get_swipe_escape_velocity.invoke_f32(
    self.0,
    args,
  )
  m_item_touch_helper_callback__get_swipe_escape_velocity.release_args()
  value
}

///|
let m_item_touch_helper_callback__get_swipe_threshold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getSwipeThreshold",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)F", false,
)

///|
/// Returns the fraction that the user should move the View to be considered as swiped.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getSwipeThreshold(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_Callback::get_swipe_threshold(
  self : ItemTouchHelper_Callback,
  view_holder : T,
) -> Float {
  let args = m_item_touch_helper_callback__get_swipe_threshold.borrow_args(1)
  let held0 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let value = m_item_touch_helper_callback__get_swipe_threshold.invoke_f32(
    self.0,
    args,
  )
  m_item_touch_helper_callback__get_swipe_threshold.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_item_touch_helper_callback__get_swipe_velocity_threshold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"getSwipeVelocityThreshold",
  b"(F)F", false,
)

///|
/// Defines the maximum velocity ItemTouchHelper will ever calculate for pointer movements.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#getSwipeVelocityThreshold(float)>
pub fn ItemTouchHelper_Callback::get_swipe_velocity_threshold(
  self : ItemTouchHelper_Callback,
  default_value : Float,
) -> Float {
  let args = m_item_touch_helper_callback__get_swipe_velocity_threshold.borrow_args(
    1,
  )
  args.set_f32(0, default_value)
  let value = m_item_touch_helper_callback__get_swipe_velocity_threshold.invoke_f32(
    self.0,
    args,
  )
  m_item_touch_helper_callback__get_swipe_velocity_threshold.release_args()
  value
}

///|
let m_item_touch_helper_callback__interpolate_out_of_bounds_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"interpolateOutOfBoundsScroll",
  b"(Landroidx/recyclerview/widget/RecyclerView;IIIJ)I", false,
)

///|
/// Called by the ItemTouchHelper when user is dragging a view out of bounds.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#interpolateOutOfBoundsScroll(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20int,%20long)>
pub fn[T : IsRecyclerView] ItemTouchHelper_Callback::interpolate_out_of_bounds_scroll(
  self : ItemTouchHelper_Callback,
  recycler_view : T,
  view_size : Int32,
  view_size_out_of_bounds : Int32,
  total_size : Int32,
  ms_since_start_scroll : Int64,
) -> Int32 {
  let args = m_item_touch_helper_callback__interpolate_out_of_bounds_scroll.borrow_args(
    5,
  )
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_size)
  args.set_i32(2, view_size_out_of_bounds)
  args.set_i32(3, total_size)
  args.set_i64(4, ms_since_start_scroll)
  let value = m_item_touch_helper_callback__interpolate_out_of_bounds_scroll.invoke_i32(
    self.0,
    args,
  )
  m_item_touch_helper_callback__interpolate_out_of_bounds_scroll.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_item_touch_helper_callback__is_item_view_swipe_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"isItemViewSwipeEnabled",
  b"()Z", false,
)

///|
/// Returns whether ItemTouchHelper should start a swipe operation if a pointer is swiped over the View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#isItemViewSwipeEnabled()>
pub fn ItemTouchHelper_Callback::is_item_view_swipe_enabled(
  self : ItemTouchHelper_Callback,
) -> Bool {
  let value = m_item_touch_helper_callback__is_item_view_swipe_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_item_touch_helper_callback__is_long_press_drag_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"isLongPressDragEnabled",
  b"()Z", false,
)

///|
/// Returns whether ItemTouchHelper should start a drag and drop operation if an item is long pressed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#isLongPressDragEnabled()>
pub fn ItemTouchHelper_Callback::is_long_press_drag_enabled(
  self : ItemTouchHelper_Callback,
) -> Bool {
  let value = m_item_touch_helper_callback__is_long_press_drag_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_item_touch_helper_callback__make_flag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"makeFlag", b"(II)I",
  true,
)

///|
/// Shifts the given direction flags to the offset of the given action state.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#makeFlag(int,%20int)>
pub fn ItemTouchHelper_Callback::make_flag(
  action_state : Int32,
  directions : Int32,
) -> Int32 {
  let args = m_item_touch_helper_callback__make_flag.borrow_args(2)
  args.set_i32(0, action_state)
  args.set_i32(1, directions)
  let value = m_item_touch_helper_callback__make_flag.invoke_static_i32(args)
  m_item_touch_helper_callback__make_flag.release_args()
  value
}

///|
let m_item_touch_helper_callback__make_movement_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"makeMovementFlags",
  b"(II)I", true,
)

///|
/// Convenience method to create movement flags.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#makeMovementFlags(int,%20int)>
pub fn ItemTouchHelper_Callback::make_movement_flags(
  drag_flags : Int32,
  swipe_flags : Int32,
) -> Int32 {
  let args = m_item_touch_helper_callback__make_movement_flags.borrow_args(2)
  args.set_i32(0, drag_flags)
  args.set_i32(1, swipe_flags)
  let value = m_item_touch_helper_callback__make_movement_flags.invoke_static_i32(
    args,
  )
  m_item_touch_helper_callback__make_movement_flags.release_args()
  value
}

///|
let m_item_touch_helper_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#Callback()>
pub fn ItemTouchHelper_Callback::new() -> ItemTouchHelper_Callback {
  let made = m_item_touch_helper_callback__new.invoke_new_0()
  match made {
    Some(obj) => ItemTouchHelper_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ItemTouchHelper_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_item_touch_helper_callback__on_child_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"onChildDraw", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V",
  false,
)

///|
/// Called by ItemTouchHelper on RecyclerView's onDraw callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onChildDraw(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20float,%20float,%20int,%20boolean)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_Callback::on_child_draw(
  self : ItemTouchHelper_Callback,
  c : T0,
  recycler_view : T1,
  view_holder : T2,
  d_x : Float,
  d_y : Float,
  action_state : Int32,
  is_currently_active : Bool,
) -> Unit {
  let args = m_item_touch_helper_callback__on_child_draw.borrow_args(7)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(2, held2)
  args.set_f32(3, d_x)
  args.set_f32(4, d_y)
  args.set_i32(5, action_state)
  args.set_bool(6, is_currently_active)
  m_item_touch_helper_callback__on_child_draw.invoke_void(self.0, args)
  m_item_touch_helper_callback__on_child_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_item_touch_helper_callback__on_child_draw_over : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"onChildDrawOver", b"(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onChildDrawOver(android.graphics.Canvas,%20androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20float,%20float,%20int,%20boolean)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : IsRecyclerView,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_Callback::on_child_draw_over(
  self : ItemTouchHelper_Callback,
  c : T0,
  recycler_view : T1,
  view_holder : T2,
  d_x : Float,
  d_y : Float,
  action_state : Int32,
  is_currently_active : Bool,
) -> Unit {
  let args = m_item_touch_helper_callback__on_child_draw_over.borrow_args(7)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(2, held2)
  args.set_f32(3, d_x)
  args.set_f32(4, d_y)
  args.set_i32(5, action_state)
  args.set_bool(6, is_currently_active)
  m_item_touch_helper_callback__on_child_draw_over.invoke_void(self.0, args)
  m_item_touch_helper_callback__on_child_draw_over.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_item_touch_helper_callback__on_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"onMove", b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
  false,
)

///|
/// Called when ItemTouchHelper wants to move the dragged item from its old position to the new position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onMove(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_ViewHolder,
  T2 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_Callback::on_move(
  self : ItemTouchHelper_Callback,
  recycler_view : T0,
  view_holder : T1,
  target : T2,
) -> Bool {
  let args = m_item_touch_helper_callback__on_move.borrow_args(3)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_recycler_view_view_holder().as_jobject()
  args.set_obj(2, held2)
  let value = m_item_touch_helper_callback__on_move.invoke_bool(self.0, args)
  m_item_touch_helper_callback__on_move.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_item_touch_helper_callback__on_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"onMoved", b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;III)V",
  false,
)

///|
/// Called when `#onMove(RecyclerView, ViewHolder, ViewHolder)` returns true.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onMoved(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20int,%20int)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_ViewHolder,
  T3 : IsRecyclerView_ViewHolder,
] ItemTouchHelper_Callback::on_moved(
  self : ItemTouchHelper_Callback,
  recycler_view : T0,
  view_holder : T1,
  from_pos : Int32,
  target : T3,
  to_pos : Int32,
  x : Int32,
  y : Int32,
) -> Unit {
  let args = m_item_touch_helper_callback__on_moved.borrow_args(7)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, from_pos)
  let held3 = target.as_recycler_view_view_holder().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, to_pos)
  args.set_i32(5, x)
  args.set_i32(6, y)
  m_item_touch_helper_callback__on_moved.invoke_void(self.0, args)
  m_item_touch_helper_callback__on_moved.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_item_touch_helper_callback__on_selected_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"onSelectedChanged",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V", false,
)

///|
/// Called when the ViewHolder swiped or dragged by the ItemTouchHelper is changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onSelectedChanged(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_Callback::on_selected_changed(
  self : ItemTouchHelper_Callback,
  view_holder : T?,
  action_state : Int32,
) -> Unit {
  let held0 = match view_holder {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_view_holder().as_jobject()
  }
  m_item_touch_helper_callback__on_selected_changed.invoke_void_obj_i32(
    self.0,
    held0,
    action_state,
  )
}

///|
let m_item_touch_helper_callback__on_swiped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ItemTouchHelper$Callback", b"onSwiped", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V",
  false,
)

///|
/// Called when a ViewHolder is swiped by the user.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ItemTouchHelper.Callback#onSwiped(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] ItemTouchHelper_Callback::on_swiped(
  self : ItemTouchHelper_Callback,
  view_holder : T,
  direction : Int32,
) -> Unit {
  m_item_touch_helper_callback__on_swiped.invoke_void_obj_i32(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
    direction,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ItemTouchHelper_Callback::cast(
  obj : T,
) -> ItemTouchHelper_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
