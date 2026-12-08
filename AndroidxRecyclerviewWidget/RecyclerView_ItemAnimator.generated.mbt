///|
/// This class defines the animations that take place on items as changes are made to the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator>
/// java: androidx.recyclerview.widget.RecyclerView$ItemAnimator
pub struct RecyclerView_ItemAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator with fn from_jobject(
  obj,
) {
  RecyclerView_ItemAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$ItemAnimator")
}

///|
pub impl Eq for RecyclerView_ItemAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_ItemAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_ItemAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_ItemAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_ItemAnimator with Eq::{equal, not_equal}

///|
pub extend RecyclerView_ItemAnimator with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_ItemAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_ItemAnimator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_ItemAnimator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_ItemAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_ItemAnimator {
  fn as_recycler_view_item_animator(Self) -> RecyclerView_ItemAnimator
}

///|
pub impl IsRecyclerView_ItemAnimator for RecyclerView_ItemAnimator with fn as_recycler_view_item_animator(
  self,
) {
  self
}

///|
pub extend RecyclerView_ItemAnimator with IsRecyclerView_ItemAnimator::{
  as_recycler_view_item_animator,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_ItemAnimator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_ItemAnimator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#FLAG_APPEARED_IN_PRE_LAYOUT>
pub const RecyclerView_ItemAnimator_FLAG_APPEARED_IN_PRE_LAYOUT : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#FLAG_CHANGED>
pub const RecyclerView_ItemAnimator_FLAG_CHANGED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#FLAG_INVALIDATED>
pub const RecyclerView_ItemAnimator_FLAG_INVALIDATED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#FLAG_MOVED>
pub const RecyclerView_ItemAnimator_FLAG_MOVED : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#FLAG_REMOVED>
pub const RecyclerView_ItemAnimator_FLAG_REMOVED : Int32 = 8

///|
let m_recycler_view_item_animator__add_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"getAddDuration", b"()J",
  false,
)

///|
/// Gets the current duration for which all add animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getAddDuration()>
pub fn RecyclerView_ItemAnimator::add_duration(
  self : RecyclerView_ItemAnimator,
) -> Int64 {
  let value = m_recycler_view_item_animator__add_duration.invoke_i64_0(self.0)
  value
}

///|
let m_recycler_view_item_animator__animate_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"animateAppearance",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#animateAppearance(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] RecyclerView_ItemAnimator::animate_appearance(
  self : RecyclerView_ItemAnimator,
  viewHolder : T0,
  preLayoutInfo : T1?,
  postLayoutInfo : T2,
) -> Bool {
  let args = m_recycler_view_item_animator__animate_appearance.borrow_args(3)
  let held0 = viewHolder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = match preLayoutInfo {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_recycler_view_item_animator_item_holder_info().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = postLayoutInfo
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_recycler_view_item_animator__animate_appearance.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_item_animator__animate_appearance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_item_animator__animate_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"animateChange", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#animateChange(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ViewHolder,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T3 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] RecyclerView_ItemAnimator::animate_change(
  self : RecyclerView_ItemAnimator,
  oldHolder : T0,
  newHolder : T1,
  preLayoutInfo : T2,
  postLayoutInfo : T3,
) -> Bool {
  let args = m_recycler_view_item_animator__animate_change.borrow_args(4)
  let held0 = oldHolder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = newHolder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  let held2 = preLayoutInfo
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(2, held2)
  let held3 = postLayoutInfo
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(3, held3)
  let value = m_recycler_view_item_animator__animate_change.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_item_animator__animate_change.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_recycler_view_item_animator__animate_disappearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"animateDisappearance",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#animateDisappearance(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] RecyclerView_ItemAnimator::animate_disappearance(
  self : RecyclerView_ItemAnimator,
  viewHolder : T0,
  preLayoutInfo : T1,
  postLayoutInfo : T2?,
) -> Bool {
  let args = m_recycler_view_item_animator__animate_disappearance.borrow_args(3)
  let held0 = viewHolder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = preLayoutInfo
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = match postLayoutInfo {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_recycler_view_item_animator_item_holder_info().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_recycler_view_item_animator__animate_disappearance.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_item_animator__animate_disappearance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_item_animator__animate_persistence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"animatePersistence",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#animatePersistence(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo,%20androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemHolderInfo)>
pub fn[
  T0 : IsRecyclerView_ViewHolder,
  T1 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
  T2 : IsRecyclerView_ItemAnimator_ItemHolderInfo,
] RecyclerView_ItemAnimator::animate_persistence(
  self : RecyclerView_ItemAnimator,
  viewHolder : T0,
  preLayoutInfo : T1,
  postLayoutInfo : T2,
) -> Bool {
  let args = m_recycler_view_item_animator__animate_persistence.borrow_args(3)
  let held0 = viewHolder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = preLayoutInfo
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = postLayoutInfo
    .as_recycler_view_item_animator_item_holder_info()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_recycler_view_item_animator__animate_persistence.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_item_animator__animate_persistence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_item_animator__can_reuse_updated_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"canReuseUpdatedViewHolder",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z", false,
)

///|
/// When an item is changed, ItemAnimator can decide whether it wants to re-use the same ViewHolder for animations or RecyclerView should create a copy of the item and ItemAnimator will
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#canReuseUpdatedViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator::can_reuse_updated_view_holder(
  self : RecyclerView_ItemAnimator,
  view_holder : T,
) -> Bool {
  let value = m_recycler_view_item_animator__can_reuse_updated_view_holder.invoke_bool_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
  value
}

///|
let m_recycler_view_item_animator__can_reuse_updated_view_holder_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"canReuseUpdatedViewHolder",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List;)Z", false,
)

///|
/// When an item is changed, ItemAnimator can decide whether it wants to re-use the same ViewHolder for animations or RecyclerView should create a copy of the item and ItemAnimator will
/// signature: (Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List<Ljava/lang/Object;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#canReuseUpdatedViewHolder(androidx.recyclerview.widget.RecyclerView.ViewHolder,%20java.util.List)>
pub fn[T0 : IsRecyclerView_ViewHolder, T1 : @JavaUtil.IsList] RecyclerView_ItemAnimator::can_reuse_updated_view_holder_list(
  self : RecyclerView_ItemAnimator,
  view_holder : T0,
  payloads : T1,
) -> Bool {
  let args = m_recycler_view_item_animator__can_reuse_updated_view_holder_list.borrow_args(
    2,
  )
  let held0 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = payloads.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_item_animator__can_reuse_updated_view_holder_list.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_item_animator__can_reuse_updated_view_holder_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_item_animator__change_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"getChangeDuration",
  b"()J", false,
)

///|
/// Gets the current duration for which all change animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getChangeDuration()>
pub fn RecyclerView_ItemAnimator::change_duration(
  self : RecyclerView_ItemAnimator,
) -> Int64 {
  let value = m_recycler_view_item_animator__change_duration.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_item_animator__dispatch_animation_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"dispatchAnimationFinished",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Method to be called by subclasses when an animation is finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator::dispatch_animation_finished(
  self : RecyclerView_ItemAnimator,
  view_holder : T,
) -> Unit {
  m_recycler_view_item_animator__dispatch_animation_finished.invoke_void_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_recycler_view_item_animator__dispatch_animation_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"dispatchAnimationStarted",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Method to be called by subclasses when an animation is started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationStarted(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator::dispatch_animation_started(
  self : RecyclerView_ItemAnimator,
  view_holder : T,
) -> Unit {
  m_recycler_view_item_animator__dispatch_animation_started.invoke_void_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_recycler_view_item_animator__dispatch_animations_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"dispatchAnimationsFinished",
  b"()V", false,
)

///|
/// This method should be called by ItemAnimator implementations to notify any listeners that all pending and active item animations are finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#dispatchAnimationsFinished()>
pub fn RecyclerView_ItemAnimator::dispatch_animations_finished(
  self : RecyclerView_ItemAnimator,
) -> Unit {
  m_recycler_view_item_animator__dispatch_animations_finished.invoke_void_0(
    self.0,
  )
}

///|
let m_recycler_view_item_animator__end_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"endAnimation", b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#endAnimation(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator::end_animation(
  self : RecyclerView_ItemAnimator,
  item : T,
) -> Unit {
  m_recycler_view_item_animator__end_animation.invoke_void_obj(
    self.0,
    item.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_recycler_view_item_animator__end_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"endAnimations", b"()V",
  false,
)

///|
/// Method called when all item animations should be ended immediately.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#endAnimations()>
pub fn RecyclerView_ItemAnimator::end_animations(
  self : RecyclerView_ItemAnimator,
) -> Unit {
  m_recycler_view_item_animator__end_animations.invoke_void_0(self.0)
}

///|
let m_recycler_view_item_animator__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"isRunning", b"()Z",
  false,
)

///|
/// Method which returns whether there are any item animations currently running.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#isRunning()>
pub fn RecyclerView_ItemAnimator::is_running(
  self : RecyclerView_ItemAnimator,
) -> Bool {
  let value = m_recycler_view_item_animator__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_item_animator__is_running_item_animator_finished_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"isRunning", b"(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorFinishedListener;)Z",
  false,
)

///|
/// Like `#isRunning()`, this method returns whether there are any item animations currently running.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#isRunning(androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemAnimatorFinishedListener)>
pub fn[T : IsRecyclerView_ItemAnimator_ItemAnimatorFinishedListener] RecyclerView_ItemAnimator::is_running_item_animator_finished_listener(
  self : RecyclerView_ItemAnimator,
  listener : T?,
) -> Bool {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_recycler_view_item_animator_item_animator_finished_listener()
      .as_jobject()
  }
  let value = m_recycler_view_item_animator__is_running_item_animator_finished_listener.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_recycler_view_item_animator__move_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"getMoveDuration",
  b"()J", false,
)

///|
/// Gets the current duration for which all move animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getMoveDuration()>
pub fn RecyclerView_ItemAnimator::move_duration(
  self : RecyclerView_ItemAnimator,
) -> Int64 {
  let value = m_recycler_view_item_animator__move_duration.invoke_i64_0(self.0)
  value
}

///|
let m_recycler_view_item_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#ItemAnimator()>
pub fn RecyclerView_ItemAnimator::new() -> RecyclerView_ItemAnimator {
  let made = m_recycler_view_item_animator__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_ItemAnimator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ItemAnimator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_item_animator__obtain_holder_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"obtainHolderInfo",
  b"()Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;", false,
)

///|
/// Returns a new `ItemHolderInfo` which will be used to store information about the ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#obtainHolderInfo()>
pub fn RecyclerView_ItemAnimator::obtain_holder_info(
  self : RecyclerView_ItemAnimator,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  let value = m_recycler_view_item_animator__obtain_holder_info.invoke_obj_0(
    self.0,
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
let m_recycler_view_item_animator__on_animation_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"onAnimationFinished",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Called after `#dispatchAnimationFinished(ViewHolder)` is called by the ItemAnimator.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#onAnimationFinished(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator::on_animation_finished(
  self : RecyclerView_ItemAnimator,
  view_holder : T,
) -> Unit {
  m_recycler_view_item_animator__on_animation_finished.invoke_void_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_recycler_view_item_animator__on_animation_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"onAnimationStarted",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Called when a new animation is started on the given ViewHolder.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#onAnimationStarted(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator::on_animation_started(
  self : RecyclerView_ItemAnimator,
  view_holder : T,
) -> Unit {
  m_recycler_view_item_animator__on_animation_started.invoke_void_obj(
    self.0,
    view_holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
let m_recycler_view_item_animator__record_post_layout_information : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"recordPostLayoutInformation",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;",
  false,
)

///|
/// Called by the RecyclerView after the layout is complete.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#recordPostLayoutInformation(androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T0 : IsRecyclerView_State, T1 : IsRecyclerView_ViewHolder] RecyclerView_ItemAnimator::record_post_layout_information(
  self : RecyclerView_ItemAnimator,
  state : T0,
  view_holder : T1,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  let value = m_recycler_view_item_animator__record_post_layout_information.invoke_obj_obj_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
    view_holder.as_recycler_view_view_holder().as_jobject(),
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
let m_recycler_view_item_animator__record_pre_layout_information : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"recordPreLayoutInformation",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;",
  false,
)

///|
/// Called by the RecyclerView before the layout begins.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List<Ljava/lang/Object;>;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#recordPreLayoutInformation(androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.ViewHolder,%20int,%20java.util.List)>
pub fn[
  T0 : IsRecyclerView_State,
  T1 : IsRecyclerView_ViewHolder,
  T3 : @JavaUtil.IsList,
] RecyclerView_ItemAnimator::record_pre_layout_information(
  self : RecyclerView_ItemAnimator,
  state : T0,
  view_holder : T1,
  change_flags : Int32,
  payloads : T3,
) -> RecyclerView_ItemAnimator_ItemHolderInfo {
  let args = m_recycler_view_item_animator__record_pre_layout_information.borrow_args(
    4,
  )
  let held0 = state.as_recycler_view_state().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_holder.as_recycler_view_view_holder().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, change_flags)
  let held3 = payloads.as_list().as_jobject()
  args.set_obj(3, held3)
  let value = m_recycler_view_item_animator__record_pre_layout_information.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_item_animator__record_pre_layout_information.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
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
let m_recycler_view_item_animator__remove_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"getRemoveDuration",
  b"()J", false,
)

///|
/// Gets the current duration for which all remove animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#getRemoveDuration()>
pub fn RecyclerView_ItemAnimator::remove_duration(
  self : RecyclerView_ItemAnimator,
) -> Int64 {
  let value = m_recycler_view_item_animator__remove_duration.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_item_animator__run_pending_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"runPendingAnimations",
  b"()V", false,
)

///|
/// Called when there are pending animations waiting to be started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#runPendingAnimations()>
pub fn RecyclerView_ItemAnimator::run_pending_animations(
  self : RecyclerView_ItemAnimator,
) -> Unit {
  m_recycler_view_item_animator__run_pending_animations.invoke_void_0(self.0)
}

///|
let m_recycler_view_item_animator__set_add_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"setAddDuration", b"(J)V",
  false,
)

///|
/// Sets the duration for which all add animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setAddDuration(long)>
pub fn RecyclerView_ItemAnimator::set_add_duration(
  self : RecyclerView_ItemAnimator,
  add_duration : Int64,
) -> Unit {
  m_recycler_view_item_animator__set_add_duration.invoke_void_i64(
    self.0,
    add_duration,
  )
}

///|
let m_recycler_view_item_animator__set_change_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"setChangeDuration",
  b"(J)V", false,
)

///|
/// Sets the duration for which all change animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setChangeDuration(long)>
pub fn RecyclerView_ItemAnimator::set_change_duration(
  self : RecyclerView_ItemAnimator,
  change_duration : Int64,
) -> Unit {
  m_recycler_view_item_animator__set_change_duration.invoke_void_i64(
    self.0,
    change_duration,
  )
}

///|
let m_recycler_view_item_animator__set_move_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"setMoveDuration",
  b"(J)V", false,
)

///|
/// Sets the duration for which all move animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setMoveDuration(long)>
pub fn RecyclerView_ItemAnimator::set_move_duration(
  self : RecyclerView_ItemAnimator,
  move_duration : Int64,
) -> Unit {
  m_recycler_view_item_animator__set_move_duration.invoke_void_i64(
    self.0,
    move_duration,
  )
}

///|
let m_recycler_view_item_animator__set_remove_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator", b"setRemoveDuration",
  b"(J)V", false,
)

///|
/// Sets the duration for which all remove animations will run.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator#setRemoveDuration(long)>
pub fn RecyclerView_ItemAnimator::set_remove_duration(
  self : RecyclerView_ItemAnimator,
  remove_duration : Int64,
) -> Unit {
  m_recycler_view_item_animator__set_remove_duration.invoke_void_i64(
    self.0,
    remove_duration,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_ItemAnimator::cast(
  obj : T,
) -> RecyclerView_ItemAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}
