///|
/// A wrapper class for ItemAnimator that records View bounds and decides whether it should run move, change, add or remove animations.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator>
/// java: androidx.recyclerview.widget.SimpleItemAnimator
pub struct SimpleItemAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleItemAnimator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleItemAnimator with fn from_jobject(obj) {
  SimpleItemAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleItemAnimator with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/SimpleItemAnimator")
}

///|
pub impl Eq for SimpleItemAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleItemAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleItemAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleItemAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleItemAnimator with Eq::{equal, not_equal}

///|
pub extend SimpleItemAnimator with Hash::{hash_combine, hash}

///|
pub extend SimpleItemAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleItemAnimator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleItemAnimator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleItemAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleItemAnimator {
  fn as_simple_item_animator(Self) -> SimpleItemAnimator
}

///|
pub impl IsSimpleItemAnimator for SimpleItemAnimator with fn as_simple_item_animator(
  self,
) {
  self
}

///|
pub extend SimpleItemAnimator with IsSimpleItemAnimator::{
  as_simple_item_animator,
}

///|
pub impl IsRecyclerView_ItemAnimator for SimpleItemAnimator with fn as_recycler_view_item_animator(
  self,
) {
  RecyclerView_ItemAnimator::from_jobject(self.0)
}

///|
pub extend SimpleItemAnimator with IsRecyclerView_ItemAnimator::{
  as_recycler_view_item_animator,
}

///|
pub impl @JavaLang.IsObject for SimpleItemAnimator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleItemAnimator with @JavaLang.IsObject::{as_object}

///|
let m_simple_item_animator__animate_add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animateAdd", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
  false,
)

///|
/// Called when an item is added to the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateAdd(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::animate_add(
  self : SimpleItemAnimator,
  holder : T,
) -> Bool {
  let value = m_simple_item_animator__animate_add.invoke_bool_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
  value
}

///|
let m_simple_item_animator__animate_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animateAppearance", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateAppearance(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] SimpleItemAnimator::animate_appearance(
  self : SimpleItemAnimator,
  view_holder : T0,
  pre_layout_info : T1?,
  post_layout_info : T2,
) -> Bool {
  let args = m_simple_item_animator__animate_appearance.borrow_args(3)
  let held0 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = match pre_layout_info {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_recycler_view_item_animator_item_holder_info().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = post_layout_info
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_simple_item_animator__animate_appearance.invoke_bool(
    self.0,
    args,
  )
  m_simple_item_animator__animate_appearance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_simple_item_animator__animate_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animateChange", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateChange(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ViewHolder,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T3 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] SimpleItemAnimator::animate_change(
  self : SimpleItemAnimator,
  old_holder : T0,
  new_holder : T1,
  pre_layout_info : T2,
  post_layout_info : T3,
) -> Bool {
  let args = m_simple_item_animator__animate_change.borrow_args(4)
  let held0 = old_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = new_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let held2 = pre_layout_info
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(2, held2)
  let held3 = post_layout_info
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(3, held3)
  let value = m_simple_item_animator__animate_change.invoke_bool(self.0, args)
  m_simple_item_animator__animate_change.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_simple_item_animator__animate_change_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animateChange", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;IIII)Z",
  false,
)

///|
/// Called when an item is changed in the RecyclerView, as indicated by a call to `RecyclerView.Adapter#notifyItemChanged(int)` or `RecyclerView.Adapter#notifyItemRangeChanged(int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateChange(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20int,%20int,%20int)>
pub fn[T0 : IsRecyclerView_ViewHolder, T1 : IsRecyclerView_ViewHolder] SimpleItemAnimator::animate_change_int_int_int_int(
  self : SimpleItemAnimator,
  old_holder : T0,
  new_holder : T1,
  from_left : Int32,
  from_top : Int32,
  to_left : Int32,
  to_top : Int32,
) -> Bool {
  let args = m_simple_item_animator__animate_change_int_int_int_int.borrow_args(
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
  let value = m_simple_item_animator__animate_change_int_int_int_int.invoke_bool(
    self.0,
    args,
  )
  m_simple_item_animator__animate_change_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_simple_item_animator__animate_disappearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animateDisappearance", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateDisappearance(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] SimpleItemAnimator::animate_disappearance(
  self : SimpleItemAnimator,
  view_holder : T0,
  pre_layout_info : T1,
  post_layout_info : T2?,
) -> Bool {
  let args = m_simple_item_animator__animate_disappearance.borrow_args(3)
  let held0 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = pre_layout_info
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = match post_layout_info {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_recycler_view_item_animator_item_holder_info().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_simple_item_animator__animate_disappearance.invoke_bool(
    self.0,
    args,
  )
  m_simple_item_animator__animate_disappearance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_simple_item_animator__animate_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animateMove", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;IIII)Z",
  false,
)

///|
/// Called when an item is moved in the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateMove(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20int,%20int,%20int)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::animate_move(
  self : SimpleItemAnimator,
  holder : T,
  from_x : Int32,
  from_y : Int32,
  to_x : Int32,
  to_y : Int32,
) -> Bool {
  let args = m_simple_item_animator__animate_move.borrow_args(5)
  let held0 = holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_x)
  args.set_i32(2, from_y)
  args.set_i32(3, to_x)
  args.set_i32(4, to_y)
  let value = m_simple_item_animator__animate_move.invoke_bool(self.0, args)
  m_simple_item_animator__animate_move.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_simple_item_animator__animate_persistence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animatePersistence", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animatePersistence(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] SimpleItemAnimator::animate_persistence(
  self : SimpleItemAnimator,
  view_holder : T0,
  pre_layout_info : T1,
  post_layout_info : T2,
) -> Bool {
  let args = m_simple_item_animator__animate_persistence.borrow_args(3)
  let held0 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = pre_layout_info
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = post_layout_info
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_simple_item_animator__animate_persistence.invoke_bool(
    self.0,
    args,
  )
  m_simple_item_animator__animate_persistence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_simple_item_animator__animate_remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"animateRemove", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
  false,
)

///|
/// Called when an item is removed from the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#animateRemove(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::animate_remove(
  self : SimpleItemAnimator,
  holder : T,
) -> Bool {
  let value = m_simple_item_animator__animate_remove.invoke_bool_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
  value
}

///|
let m_simple_item_animator__can_reuse_updated_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"canReuseUpdatedViewHolder",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#canReuseUpdatedViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::can_reuse_updated_view_holder(
  self : SimpleItemAnimator,
  view_holder : T,
) -> Bool {
  let value = m_simple_item_animator__can_reuse_updated_view_holder.invoke_bool_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
  value
}

///|
let m_simple_item_animator__dispatch_add_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchAddFinished", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Method to be called by subclasses when an add animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchAddFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_add_finished(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__dispatch_add_finished.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__dispatch_add_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchAddStarting", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Method to be called by subclasses when an add animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchAddStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_add_starting(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__dispatch_add_starting.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__dispatch_change_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchChangeFinished",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Z)V", false,
)

///|
/// Method to be called by subclasses when a change animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchChangeFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_change_finished(
  self : SimpleItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  let args = m_simple_item_animator__dispatch_change_finished.borrow_args(2)
  let held0 = item.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, old_item)
  m_simple_item_animator__dispatch_change_finished.invoke_void(self.0, args)
  m_simple_item_animator__dispatch_change_finished.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_item_animator__dispatch_change_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchChangeStarting",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Z)V", false,
)

///|
/// Method to be called by subclasses when a change animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchChangeStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_change_starting(
  self : SimpleItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  let args = m_simple_item_animator__dispatch_change_starting.borrow_args(2)
  let held0 = item.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, old_item)
  m_simple_item_animator__dispatch_change_starting.invoke_void(self.0, args)
  m_simple_item_animator__dispatch_change_starting.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_item_animator__dispatch_move_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchMoveFinished", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Method to be called by subclasses when a move animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchMoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_move_finished(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__dispatch_move_finished.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__dispatch_move_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchMoveStarting", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Method to be called by subclasses when a move animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchMoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_move_starting(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__dispatch_move_starting.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__dispatch_remove_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchRemoveFinished",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Method to be called by subclasses when a remove animation is done.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchRemoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_remove_finished(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__dispatch_remove_finished.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__dispatch_remove_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"dispatchRemoveStarting",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Method to be called by subclasses when a remove animation is being started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#dispatchRemoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_remove_starting(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__dispatch_remove_starting.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#SimpleItemAnimator()>
pub fn SimpleItemAnimator::new() -> SimpleItemAnimator {
  let made = m_simple_item_animator__new.invoke_new_0()
  match made {
    Some(obj) => SimpleItemAnimator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleItemAnimator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_item_animator__on_add_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onAddFinished", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called when an add animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onAddFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_add_finished(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__on_add_finished.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__on_add_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onAddStarting", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called when an add animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onAddStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_add_starting(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__on_add_starting.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__on_change_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onChangeFinished", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Z)V",
  false,
)

///|
/// Called when a change animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onChangeFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_change_finished(
  self : SimpleItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  let args = m_simple_item_animator__on_change_finished.borrow_args(2)
  let held0 = item.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, old_item)
  m_simple_item_animator__on_change_finished.invoke_void(self.0, args)
  m_simple_item_animator__on_change_finished.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_item_animator__on_change_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onChangeStarting", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Z)V",
  false,
)

///|
/// Called when a change animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onChangeStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20boolean)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_change_starting(
  self : SimpleItemAnimator,
  item : T,
  old_item : Bool,
) -> Unit {
  let args = m_simple_item_animator__on_change_starting.borrow_args(2)
  let held0 = item.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, old_item)
  m_simple_item_animator__on_change_starting.invoke_void(self.0, args)
  m_simple_item_animator__on_change_starting.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_item_animator__on_move_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onMoveFinished", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called when a move animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onMoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_move_finished(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__on_move_finished.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__on_move_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onMoveStarting", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called when a move animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onMoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_move_starting(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__on_move_starting.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__on_remove_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onRemoveFinished", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called when a remove animation has ended on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onRemoveFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_remove_finished(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__on_remove_finished.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__on_remove_starting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"onRemoveStarting", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Called when a remove animation is being started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#onRemoveStarting(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_remove_starting(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  m_simple_item_animator__on_remove_starting.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_simple_item_animator__set_supports_change_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"setSupportsChangeAnimations",
  b"(Z)V", false,
)

///|
/// Sets whether this ItemAnimator supports animations of item change events.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#setSupportsChangeAnimations(boolean)>
pub fn SimpleItemAnimator::set_supports_change_animations(
  self : SimpleItemAnimator,
  supports_change_animations : Bool,
) -> Unit {
  m_simple_item_animator__set_supports_change_animations.invoke_void_bool(
    self.0,
    supports_change_animations,
  )
}

///|
let m_simple_item_animator__supports_change_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SimpleItemAnimator", b"getSupportsChangeAnimations",
  b"()Z", false,
)

///|
/// Returns whether this ItemAnimator supports animations of change events.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SimpleItemAnimator#getSupportsChangeAnimations()>
pub fn SimpleItemAnimator::supports_change_animations(
  self : SimpleItemAnimator,
) -> Bool {
  let value = m_simple_item_animator__supports_change_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleItemAnimator::cast(
  obj : T,
) -> SimpleItemAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the current duration for which all move animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getMoveDuration()>
pub fn SimpleItemAnimator::move_duration(self : SimpleItemAnimator) -> Int64 {
  self.as_recycler_view_item_animator().move_duration()
}

///|
/// Sets the duration for which all move animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setMoveDuration(long)>
pub fn SimpleItemAnimator::set_move_duration(
  self : SimpleItemAnimator,
  move_duration : Int64,
) -> Unit {
  self.as_recycler_view_item_animator().set_move_duration(move_duration)
}

///|
/// Gets the current duration for which all add animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getAddDuration()>
pub fn SimpleItemAnimator::add_duration(self : SimpleItemAnimator) -> Int64 {
  self.as_recycler_view_item_animator().add_duration()
}

///|
/// Sets the duration for which all add animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setAddDuration(long)>
pub fn SimpleItemAnimator::set_add_duration(
  self : SimpleItemAnimator,
  add_duration : Int64,
) -> Unit {
  self.as_recycler_view_item_animator().set_add_duration(add_duration)
}

///|
/// Gets the current duration for which all remove animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getRemoveDuration()>
pub fn SimpleItemAnimator::remove_duration(self : SimpleItemAnimator) -> Int64 {
  self.as_recycler_view_item_animator().remove_duration()
}

///|
/// Sets the duration for which all remove animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setRemoveDuration(long)>
pub fn SimpleItemAnimator::set_remove_duration(
  self : SimpleItemAnimator,
  remove_duration : Int64,
) -> Unit {
  self.as_recycler_view_item_animator().set_remove_duration(remove_duration)
}

///|
/// Gets the current duration for which all change animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getChangeDuration()>
pub fn SimpleItemAnimator::change_duration(self : SimpleItemAnimator) -> Int64 {
  self.as_recycler_view_item_animator().change_duration()
}

///|
/// Sets the duration for which all change animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setChangeDuration(long)>
pub fn SimpleItemAnimator::set_change_duration(
  self : SimpleItemAnimator,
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
] SimpleItemAnimator::record_pre_layout_information(
  self : SimpleItemAnimator,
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
pub fn[T0 : IsRecyclerView_State, T1 : IsRecyclerView_ViewHolder] SimpleItemAnimator::record_post_layout_information(
  self : SimpleItemAnimator,
  state : T0,
  view_holder : T1,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  self
  .as_recycler_view_item_animator()
  .record_post_layout_information(state, view_holder)
}

///|
/// Called when there are pending animations waiting to be started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#runPendingAnimations()>
pub fn SimpleItemAnimator::run_pending_animations(
  self : SimpleItemAnimator,
) -> Unit {
  self.as_recycler_view_item_animator().run_pending_animations()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#endAnimation(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::end_animation(
  self : SimpleItemAnimator,
  item : T,
) -> Unit {
  self.as_recycler_view_item_animator().end_animation(item)
}

///|
/// Method called when all item animations should be ended immediately.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#endAnimations()>
pub fn SimpleItemAnimator::end_animations(self : SimpleItemAnimator) -> Unit {
  self.as_recycler_view_item_animator().end_animations()
}

///|
/// Method which returns whether there are any item animations currently running.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#isRunning()>
pub fn SimpleItemAnimator::is_running(self : SimpleItemAnimator) -> Bool {
  self.as_recycler_view_item_animator().is_running()
}

///|
/// Method to be called by subclasses when an animation is finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_animation_finished(
  self : SimpleItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().dispatch_animation_finished(view_holder)
}

///|
/// Called after `#dispatchAnimationFinished(ViewHolder)` is called by the ItemAnimator.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#onAnimationFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_animation_finished(
  self : SimpleItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().on_animation_finished(view_holder)
}

///|
/// Method to be called by subclasses when an animation is started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationStarted(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::dispatch_animation_started(
  self : SimpleItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().dispatch_animation_started(view_holder)
}

///|
/// Called when a new animation is started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#onAnimationStarted(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] SimpleItemAnimator::on_animation_started(
  self : SimpleItemAnimator,
  view_holder : T,
) -> Unit {
  self.as_recycler_view_item_animator().on_animation_started(view_holder)
}

///|
/// Like `#isRunning()`, this method returns whether there are any item animations currently running.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#isRunning(androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemAnimatorFinishedListener)>
pub fn[T : IsRecyclerView_ItemAnimator_ItemAnimatorFinishedListener] SimpleItemAnimator::is_running_item_animator_finished_listener(
  self : SimpleItemAnimator,
  listener : T?,
) -> Bool {
  self
  .as_recycler_view_item_animator()
  .is_running_item_animator_finished_listener(listener)
}

///|
/// When an item is changed, ItemAnimator can decide whether it wants to re-use the same ViewHolder for animations or RecyclerView should create a copy of the item and ItemAnimator will
/// signature: (Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List<Ljava/lang/Object;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#canReuseUpdatedViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20java.util.List)>
pub fn[T0 : IsRecyclerView_ViewHolder, T1 : @JavaUtil.IsList] SimpleItemAnimator::can_reuse_updated_view_holder_list(
  self : SimpleItemAnimator,
  view_holder : T0,
  payloads : T1,
) -> Bool {
  self
  .as_recycler_view_item_animator()
  .can_reuse_updated_view_holder_list(view_holder, payloads)
}

///|
/// This method should be called by ItemAnimator implementations to notify any listeners that all pending and active item animations are finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationsFinished()>
pub fn SimpleItemAnimator::dispatch_animations_finished(
  self : SimpleItemAnimator,
) -> Unit {
  self.as_recycler_view_item_animator().dispatch_animations_finished()
}

///|
/// Returns a new `ItemHolderInfo` which will be used to store information about the ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#obtainHolderInfo()>
pub fn SimpleItemAnimator::obtain_holder_info(
  self : SimpleItemAnimator,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  self.as_recycler_view_item_animator().obtain_holder_info()
}
