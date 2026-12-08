///|
/// This implementation of `RecyclerView.ItemAnimator` provides basic animations on remove, add, and move events that happen to the items in a RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator>
/// java: androidx.recyclerview.widget.DefaultItemAnimator
pub struct DefaultItemAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultItemAnimator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultItemAnimator with fn from_jobject(
  obj,
) {
  DefaultItemAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultItemAnimator with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/DefaultItemAnimator")
}

///|
pub impl Eq for DefaultItemAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultItemAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultItemAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultItemAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultItemAnimator with Eq::{equal, not_equal}

///|
pub extend DefaultItemAnimator with Hash::{hash_combine, hash}

///|
pub extend DefaultItemAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for DefaultItemAnimator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DefaultItemAnimator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultItemAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsDefaultItemAnimator {
  fn as_default_item_animator(Self) -> DefaultItemAnimator
}

///|
pub impl IsDefaultItemAnimator for DefaultItemAnimator with fn as_default_item_animator(
  self,
) {
  self
}

///|
pub extend DefaultItemAnimator with IsDefaultItemAnimator::{
  as_default_item_animator,
}

///|
pub impl IsRecyclerView_ItemAnimator for DefaultItemAnimator with fn as_recycler_view_item_animator(
  self,
) {
  RecyclerView_ItemAnimator::from_jobject(self.0)
}

///|
pub extend DefaultItemAnimator with IsRecyclerView_ItemAnimator::{
  as_recycler_view_item_animator,
}

///|
pub impl IsSimpleItemAnimator for DefaultItemAnimator with fn as_simple_item_animator(
  self,
) {
  SimpleItemAnimator::from_jobject(self.0)
}

///|
pub extend DefaultItemAnimator with IsSimpleItemAnimator::{
  as_simple_item_animator,
}

///|
pub impl @JavaLang.IsObject for DefaultItemAnimator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultItemAnimator with @JavaLang.IsObject::{as_object}

///|
let m_default_item_animator__animate_add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"animateAdd", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#animateAdd(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::animate_add(
  self : DefaultItemAnimator,
  holder : T,
) -> Bool {
  let value = m_default_item_animator__animate_add.invoke_bool_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
  value
}

///|
let m_default_item_animator__animate_change_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"animateChange", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;IIII)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#animateChange(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20int,%20int,%20int)>
pub fn[T0 : IsRecyclerView_ViewHolder, T1 : IsRecyclerView_ViewHolder] DefaultItemAnimator::animate_change_int_int_int_int(
  self : DefaultItemAnimator,
  old_holder : T0,
  new_holder : T1,
  from_left : Int32,
  from_top : Int32,
  to_left : Int32,
  to_top : Int32,
) -> Bool {
  let args = m_default_item_animator__animate_change_int_int_int_int.borrow_args(
    6,
  )
  let held0 = old_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = new_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, from_left)
  args.set_i32(3, from_top)
  args.set_i32(4, to_left)
  args.set_i32(5, to_top)
  let value = m_default_item_animator__animate_change_int_int_int_int.invoke_bool(
    self.0,
    args,
  )
  m_default_item_animator__animate_change_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_default_item_animator__animate_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"animateMove", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;IIII)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#animateMove(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20int,%20int,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::animate_move(
  self : DefaultItemAnimator,
  holder : T,
  from_x : Int32,
  from_y : Int32,
  to_x : Int32,
  to_y : Int32,
) -> Bool {
  let args = m_default_item_animator__animate_move.borrow_args(5)
  let held0 = holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_x)
  args.set_i32(2, from_y)
  args.set_i32(3, to_x)
  args.set_i32(4, to_y)
  let value = m_default_item_animator__animate_move.invoke_bool(self.0, args)
  m_default_item_animator__animate_move.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_default_item_animator__animate_remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"animateRemove", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#animateRemove(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::animate_remove(
  self : DefaultItemAnimator,
  holder : T,
) -> Bool {
  let value = m_default_item_animator__animate_remove.invoke_bool_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
  value
}

///|
let m_default_item_animator__can_reuse_updated_view_holder_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"canReuseUpdatedViewHolder",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List;)Z", false,
)

///|
/// If the payload list is not empty, DefaultItemAnimator returns true.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List<Ljava/lang/Object;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#canReuseUpdatedViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20java.util.List)>
pub fn[T0 : IsRecyclerView_ViewHolder, T1 : @JavaUtil.IsList] DefaultItemAnimator::can_reuse_updated_view_holder_list(
  self : DefaultItemAnimator,
  view_holder : T0,
  payloads : T1,
) -> Bool {
  let args = m_default_item_animator__can_reuse_updated_view_holder_list.borrow_args(
    2,
  )
  let held0 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = payloads.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_default_item_animator__can_reuse_updated_view_holder_list.invoke_bool(
    self.0,
    args,
  )
  m_default_item_animator__can_reuse_updated_view_holder_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_default_item_animator__end_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"endAnimation", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#endAnimation(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::end_animation(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  m_default_item_animator__end_animation.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_default_item_animator__end_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"endAnimations", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#endAnimations()>
pub fn DefaultItemAnimator::end_animations(self : DefaultItemAnimator) -> Unit {
  m_default_item_animator__end_animations.invoke_void_0(self.0)
}

///|
let m_default_item_animator__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"isRunning", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#isRunning()>
pub fn DefaultItemAnimator::is_running(self : DefaultItemAnimator) -> Bool {
  let value = m_default_item_animator__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_default_item_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#DefaultItemAnimator()>
pub fn DefaultItemAnimator::new() -> DefaultItemAnimator {
  let made = m_default_item_animator__new.invoke_new_0()
  match made {
    Some(obj) => DefaultItemAnimator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DefaultItemAnimator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_default_item_animator__run_pending_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DefaultItemAnimator", b"runPendingAnimations", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DefaultItemAnimator#runPendingAnimations()>
pub fn DefaultItemAnimator::run_pending_animations(
  self : DefaultItemAnimator,
) -> Unit {
  m_default_item_animator__run_pending_animations.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultItemAnimator::cast(
  obj : T,
) -> DefaultItemAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns whether this ItemAnimator supports animations of change events.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#getSupportsChangeAnimations()>
pub fn DefaultItemAnimator::supports_change_animations(
  self : DefaultItemAnimator,
) -> Bool {
  self.as_simple_item_animator().supports_change_animations()
}

///|
/// Sets whether this ItemAnimator supports animations of item change events.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#setSupportsChangeAnimations(boolean)>
pub fn DefaultItemAnimator::set_supports_change_animations(
  self : DefaultItemAnimator,
  supports_change_animations : Bool,
) -> Unit {
  self
  .as_simple_item_animator()
  .set_supports_change_animations(supports_change_animations)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#canReuseUpdatedViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::can_reuse_updated_view_holder(
  self : DefaultItemAnimator,
  view_holder : T,
) -> Bool {
  self.as_simple_item_animator().can_reuse_updated_view_holder(view_holder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateDisappearance(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] DefaultItemAnimator::animate_disappearance(
  self : DefaultItemAnimator,
  view_holder : T0,
  pre_layout_info : T1,
  post_layout_info : T2?,
) -> Bool {
  self
  .as_simple_item_animator()
  .animate_disappearance(view_holder, pre_layout_info, post_layout_info)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateAppearance(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] DefaultItemAnimator::animate_appearance(
  self : DefaultItemAnimator,
  view_holder : T0,
  pre_layout_info : T1?,
  post_layout_info : T2,
) -> Bool {
  self
  .as_simple_item_animator()
  .animate_appearance(view_holder, pre_layout_info, post_layout_info)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animatePersistence(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] DefaultItemAnimator::animate_persistence(
  self : DefaultItemAnimator,
  view_holder : T0,
  pre_layout_info : T1,
  post_layout_info : T2,
) -> Bool {
  self
  .as_simple_item_animator()
  .animate_persistence(view_holder, pre_layout_info, post_layout_info)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateChange(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ViewHolder,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T3 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] DefaultItemAnimator::animate_change(
  self : DefaultItemAnimator,
  old_holder : T0,
  new_holder : T1,
  pre_layout_info : T2,
  post_layout_info : T3,
) -> Bool {
  self
  .as_simple_item_animator()
  .animate_change(old_holder, new_holder, pre_layout_info, post_layout_info)
}

///|
/// Method to be called by subclasses when a remove animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchRemoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_remove_finished(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().dispatch_remove_finished(item)
}

///|
/// Method to be called by subclasses when a move animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchMoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_move_finished(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().dispatch_move_finished(item)
}

///|
/// Method to be called by subclasses when an add animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchAddFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_add_finished(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().dispatch_add_finished(item)
}

///|
/// Method to be called by subclasses when a change animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchChangeFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_change_finished(
  self : DefaultItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  self.as_simple_item_animator().dispatch_change_finished(item, old_item)
}

///|
/// Method to be called by subclasses when a remove animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchRemoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_remove_starting(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().dispatch_remove_starting(item)
}

///|
/// Method to be called by subclasses when a move animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchMoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_move_starting(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().dispatch_move_starting(item)
}

///|
/// Method to be called by subclasses when an add animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchAddStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_add_starting(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().dispatch_add_starting(item)
}

///|
/// Method to be called by subclasses when a change animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchChangeStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_change_starting(
  self : DefaultItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  self.as_simple_item_animator().dispatch_change_starting(item, old_item)
}

///|
/// Called when a remove animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onRemoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_remove_starting(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().on_remove_starting(item)
}

///|
/// Called when a remove animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onRemoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_remove_finished(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().on_remove_finished(item)
}

///|
/// Called when an add animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onAddStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_add_starting(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().on_add_starting(item)
}

///|
/// Called when an add animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onAddFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_add_finished(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().on_add_finished(item)
}

///|
/// Called when a move animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onMoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_move_starting(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().on_move_starting(item)
}

///|
/// Called when a move animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onMoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_move_finished(
  self : DefaultItemAnimator,
  item : T,
) -> Unit {
  self.as_simple_item_animator().on_move_finished(item)
}

///|
/// Called when a change animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onChangeStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_change_starting(
  self : DefaultItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  self.as_simple_item_animator().on_change_starting(item, old_item)
}

///|
/// Called when a change animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onChangeFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_change_finished(
  self : DefaultItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  self.as_simple_item_animator().on_change_finished(item, old_item)
}

///|
/// Gets the current duration for which all move animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getMoveDuration()>
pub fn DefaultItemAnimator::move_duration(self : DefaultItemAnimator) -> Int64 {
  self.as_recycler_view_item_animator().move_duration()
}

///|
/// Sets the duration for which all move animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setMoveDuration(long)>
pub fn DefaultItemAnimator::set_move_duration(
  self : DefaultItemAnimator,
  move_duration : Int64,
) -> Unit {
  self.as_recycler_view_item_animator().set_move_duration(move_duration)
}

///|
/// Gets the current duration for which all add animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getAddDuration()>
pub fn DefaultItemAnimator::add_duration(self : DefaultItemAnimator) -> Int64 {
  self.as_recycler_view_item_animator().add_duration()
}

///|
/// Sets the duration for which all add animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setAddDuration(long)>
pub fn DefaultItemAnimator::set_add_duration(
  self : DefaultItemAnimator,
  add_duration : Int64,
) -> Unit {
  self.as_recycler_view_item_animator().set_add_duration(add_duration)
}

///|
/// Gets the current duration for which all remove animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getRemoveDuration()>
pub fn DefaultItemAnimator::remove_duration(
  self : DefaultItemAnimator,
) -> Int64 {
  self.as_recycler_view_item_animator().remove_duration()
}

///|
/// Sets the duration for which all remove animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setRemoveDuration(long)>
pub fn DefaultItemAnimator::set_remove_duration(
  self : DefaultItemAnimator,
  remove_duration : Int64,
) -> Unit {
  self.as_recycler_view_item_animator().set_remove_duration(remove_duration)
}

///|
/// Gets the current duration for which all change animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getChangeDuration()>
pub fn DefaultItemAnimator::change_duration(
  self : DefaultItemAnimator,
) -> Int64 {
  self.as_recycler_view_item_animator().change_duration()
}

///|
/// Sets the duration for which all change animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setChangeDuration(long)>
pub fn DefaultItemAnimator::set_change_duration(
  self : DefaultItemAnimator,
  change_duration : Int64,
) -> Unit {
  self.as_recycler_view_item_animator().set_change_duration(change_duration)
}

///|
/// Called by the RecyclerView before the layout begins.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List<Ljava/lang/Object;>;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#recordPreLayoutInformation(androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20java.util.List)>
pub fn[
  T0 : IsRecyclerView_State,
  T1 : IsRecyclerView_ViewHolder,
  T3 : @JavaUtil.IsList,
] DefaultItemAnimator::record_pre_layout_information(
  self : DefaultItemAnimator,
  state : T0,
  view_holder : T1,
  change_flags : Int32,
  payloads : T3,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  self
  .as_recycler_view_item_animator()
  .record_pre_layout_information(state, view_holder, change_flags, payloads)
}

///|
/// Called by the RecyclerView after the layout is complete.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#recordPostLayoutInformation(androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView_State, T1 : IsRecyclerView_ViewHolder] DefaultItemAnimator::record_post_layout_information(
  self : DefaultItemAnimator,
  state : T0,
  view_holder : T1,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  self
  .as_recycler_view_item_animator()
  .record_post_layout_information(state, view_holder)
}

///|
/// Method to be called by subclasses when an animation is finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_animation_finished(
  self : DefaultItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().dispatch_animation_finished(view_holder)
}

///|
/// Called after `#dispatchAnimationFinished(ViewHolder)` is called by the ItemAnimator.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#onAnimationFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_animation_finished(
  self : DefaultItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().on_animation_finished(view_holder)
}

///|
/// Method to be called by subclasses when an animation is started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationStarted(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::dispatch_animation_started(
  self : DefaultItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().dispatch_animation_started(view_holder)
}

///|
/// Called when a new animation is started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#onAnimationStarted(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] DefaultItemAnimator::on_animation_started(
  self : DefaultItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().on_animation_started(view_holder)
}

///|
/// Like `#isRunning()`, this method returns whether there are any item animations currently running.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#isRunning(androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemAnimatorFinishedListener)>
pub fn[T : IsRecyclerView_ItemAnimator_ItemAnimatorFinishedListener] DefaultItemAnimator::is_running_item_animator_finished_listener(
  self : DefaultItemAnimator,
  listener : T?,
) -> Bool {
  self
  .as_recycler_view_item_animator()
  .is_running_item_animator_finished_listener(listener)
}

///|
/// This method should be called by ItemAnimator implementations to notify any listeners that all pending and active item animations are finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationsFinished()>
pub fn DefaultItemAnimator::dispatch_animations_finished(
  self : DefaultItemAnimator,
) -> Unit {
  self.as_recycler_view_item_animator().dispatch_animations_finished()
}

///|
/// Returns a new `ItemHolderInfo` which will be used to store information about the ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#obtainHolderInfo()>
pub fn DefaultItemAnimator::obtain_holder_info(
  self : DefaultItemAnimator,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  self.as_recycler_view_item_animator().obtain_holder_info()
}
