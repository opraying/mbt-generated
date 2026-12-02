/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition>
/// java: android.animation.LayoutTransition
pub struct LayoutTransition(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutTransition with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutTransition with from_jobject(obj) {
  LayoutTransition(obj)
}

pub impl @JniRuntime.JavaObject for LayoutTransition with static_class_name() {
  Some(b"android/animation/LayoutTransition")
}

pub impl Eq for LayoutTransition with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutTransition with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutTransition with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutTransition with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutTransition with Eq::{equal, not_equal}

pub extend LayoutTransition with Hash::{hash_combine, hash}

pub extend LayoutTransition with Show::{output, to_string}

pub impl @debug.Debug for LayoutTransition with to_repr(self) {
  @debug.Repr::opaque_("LayoutTransition", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutTransition with @debug.Debug::{to_repr}

pub(open) trait IsLayoutTransition {
  as_layout_transition(Self) -> LayoutTransition
}

pub impl IsLayoutTransition for LayoutTransition with as_layout_transition(self) {
  self
}

pub extend LayoutTransition with IsLayoutTransition::{as_layout_transition}

pub impl @JavaLang.IsObject for LayoutTransition with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LayoutTransition with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#APPEARING>
pub const LayoutTransition_APPEARING : Int = 2

/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#CHANGE_APPEARING>
pub const LayoutTransition_CHANGE_APPEARING : Int = 0

/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#CHANGE_DISAPPEARING>
pub const LayoutTransition_CHANGE_DISAPPEARING : Int = 1

/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#CHANGING>
pub const LayoutTransition_CHANGING : Int = 4

/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#DISAPPEARING>
pub const LayoutTransition_DISAPPEARING : Int = 3

let m_layout_transition__add_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"addChild", b"(Landroid/view/ViewGroup;Landroid/view/View;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#addChild(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] LayoutTransition::add_child(self : LayoutTransition, parent : T0, child : T1) -> Unit {
  let args = m_layout_transition__add_child.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  m_layout_transition__add_child.invoke_void(self.0, args)
  m_layout_transition__add_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__add_transition_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"addTransitionListener", b"(Landroid/animation/LayoutTransition$TransitionListener;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#addTransitionListener(android.animation.LayoutTransition.TransitionListener)>
pub fn[T : IsLayoutTransition_TransitionListener] LayoutTransition::add_transition_listener(self : LayoutTransition, listener : T) -> Unit {
  m_layout_transition__add_transition_listener.invoke_void_obj(self.0, listener.as_layout_transition_transition_listener().as_jobject())
}

let m_layout_transition__disable_transition_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"disableTransitionType", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#disableTransitionType(int)>
pub fn LayoutTransition::disable_transition_type(self : LayoutTransition, transition_type : Int) -> Unit {
  m_layout_transition__disable_transition_type.invoke_void_i32(self.0, transition_type)
}

let m_layout_transition__enable_transition_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"enableTransitionType", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#enableTransitionType(int)>
pub fn LayoutTransition::enable_transition_type(self : LayoutTransition, transition_type : Int) -> Unit {
  m_layout_transition__enable_transition_type.invoke_void_i32(self.0, transition_type)
}

let m_layout_transition__get_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"getAnimator", b"(I)Landroid/animation/Animator;", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#getAnimator(int)>
pub fn LayoutTransition::get_animator(self : LayoutTransition, transition_type : Int) -> Animator? {
  let value = m_layout_transition__get_animator.invoke_obj_i32(self.0, transition_type)
  match value {
    None => None
    Some(obj) => Some(Animator::from_jobject(obj))
  }
}

let m_layout_transition__get_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"getDuration", b"(I)J", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#getDuration(int)>
pub fn LayoutTransition::get_duration(self : LayoutTransition, transition_type : Int) -> Int64 {
  let value = m_layout_transition__get_duration.invoke_i64_i32(self.0, transition_type)
  value
}

let m_layout_transition__get_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"getInterpolator", b"(I)Landroid/animation/TimeInterpolator;", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#getInterpolator(int)>
pub fn LayoutTransition::get_interpolator(self : LayoutTransition, transition_type : Int) -> TimeInterpolator? {
  let value = m_layout_transition__get_interpolator.invoke_obj_i32(self.0, transition_type)
  match value {
    None => None
    Some(obj) => Some(TimeInterpolator::from_jobject(obj))
  }
}

let m_layout_transition__get_stagger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"getStagger", b"(I)J", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#getStagger(int)>
pub fn LayoutTransition::get_stagger(self : LayoutTransition, transition_type : Int) -> Int64 {
  let value = m_layout_transition__get_stagger.invoke_i64_i32(self.0, transition_type)
  value
}

let m_layout_transition__get_start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"getStartDelay", b"(I)J", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#getStartDelay(int)>
pub fn LayoutTransition::get_start_delay(self : LayoutTransition, transition_type : Int) -> Int64 {
  let value = m_layout_transition__get_start_delay.invoke_i64_i32(self.0, transition_type)
  value
}

let m_layout_transition__hide_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"hideChild", b"(Landroid/view/ViewGroup;Landroid/view/View;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#hideChild(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] LayoutTransition::hide_child(self : LayoutTransition, parent : T0, child : T1) -> Unit {
  let args = m_layout_transition__hide_child.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  m_layout_transition__hide_child.invoke_void(self.0, args)
  m_layout_transition__hide_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__hide_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"hideChild", b"(Landroid/view/ViewGroup;Landroid/view/View;I)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#hideChild(android.view.ViewGroup,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] LayoutTransition::hide_child_int(self : LayoutTransition, parent : T0, child : T1, new_visibility : Int) -> Unit {
  let args = m_layout_transition__hide_child_int.borrow_args(3)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, new_visibility)
  m_layout_transition__hide_child_int.invoke_void(self.0, args)
  m_layout_transition__hide_child_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__is_changing_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"isChangingLayout", b"()Z", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#isChangingLayout()>
pub fn LayoutTransition::is_changing_layout(self : LayoutTransition) -> Bool {
  let value = m_layout_transition__is_changing_layout.invoke_bool_0(self.0)
  value
}

let m_layout_transition__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"isRunning", b"()Z", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#isRunning()>
pub fn LayoutTransition::is_running(self : LayoutTransition) -> Bool {
  let value = m_layout_transition__is_running.invoke_bool_0(self.0)
  value
}

let m_layout_transition__is_transition_type_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"isTransitionTypeEnabled", b"(I)Z", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#isTransitionTypeEnabled(int)>
pub fn LayoutTransition::is_transition_type_enabled(self : LayoutTransition, transition_type : Int) -> Bool {
  let value = m_layout_transition__is_transition_type_enabled.invoke_bool_i32(self.0, transition_type)
  value
}

let m_layout_transition__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#LayoutTransition()>
pub fn LayoutTransition::new() -> LayoutTransition {
  let made = m_layout_transition__new.invoke_new_0()
  match made {
    Some(obj) => LayoutTransition::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutTransition::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_layout_transition__remove_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"removeChild", b"(Landroid/view/ViewGroup;Landroid/view/View;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#removeChild(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] LayoutTransition::remove_child(self : LayoutTransition, parent : T0, child : T1) -> Unit {
  let args = m_layout_transition__remove_child.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  m_layout_transition__remove_child.invoke_void(self.0, args)
  m_layout_transition__remove_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__remove_transition_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"removeTransitionListener", b"(Landroid/animation/LayoutTransition$TransitionListener;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#removeTransitionListener(android.animation.LayoutTransition.TransitionListener)>
pub fn[T : IsLayoutTransition_TransitionListener] LayoutTransition::remove_transition_listener(self : LayoutTransition, listener : T) -> Unit {
  m_layout_transition__remove_transition_listener.invoke_void_obj(self.0, listener.as_layout_transition_transition_listener().as_jobject())
}

let m_layout_transition__set_animate_parent_hierarchy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"setAnimateParentHierarchy", b"(Z)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#setAnimateParentHierarchy(boolean)>
pub fn LayoutTransition::set_animate_parent_hierarchy(self : LayoutTransition, animate_parent_hierarchy : Bool) -> Unit {
  m_layout_transition__set_animate_parent_hierarchy.invoke_void_bool(self.0, animate_parent_hierarchy)
}

let m_layout_transition__set_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"setAnimator", b"(ILandroid/animation/Animator;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#setAnimator(int,%20android.animation.Animator)>
pub fn[T : IsAnimator] LayoutTransition::set_animator(self : LayoutTransition, transition_type : Int, animator : T) -> Unit {
  let args = m_layout_transition__set_animator.borrow_args(2)
  args.set_i32(0, transition_type)
  let held1 = animator.as_animator().as_jobject()
  args.set_obj(1, held1)
  m_layout_transition__set_animator.invoke_void(self.0, args)
  m_layout_transition__set_animator.release_args()
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"setDuration", b"(J)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#setDuration(long)>
pub fn LayoutTransition::set_duration(self : LayoutTransition, duration : Int64) -> Unit {
  m_layout_transition__set_duration.invoke_void_i64(self.0, duration)
}

let m_layout_transition__set_duration_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"setDuration", b"(IJ)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#setDuration(int,%20long)>
pub fn LayoutTransition::set_duration_int_long(self : LayoutTransition, transition_type : Int, duration : Int64) -> Unit {
  let args = m_layout_transition__set_duration_int_long.borrow_args(2)
  args.set_i32(0, transition_type)
  args.set_i64(1, duration)
  m_layout_transition__set_duration_int_long.invoke_void(self.0, args)
  m_layout_transition__set_duration_int_long.release_args()
}

let m_layout_transition__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"setInterpolator", b"(ILandroid/animation/TimeInterpolator;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#setInterpolator(int,%20android.animation.TimeInterpolator)>
pub fn[T : IsTimeInterpolator] LayoutTransition::set_interpolator(self : LayoutTransition, transition_type : Int, interpolator : T) -> Unit {
  let args = m_layout_transition__set_interpolator.borrow_args(2)
  args.set_i32(0, transition_type)
  let held1 = interpolator.as_time_interpolator().as_jobject()
  args.set_obj(1, held1)
  m_layout_transition__set_interpolator.invoke_void(self.0, args)
  m_layout_transition__set_interpolator.release_args()
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__set_stagger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"setStagger", b"(IJ)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#setStagger(int,%20long)>
pub fn LayoutTransition::set_stagger(self : LayoutTransition, transition_type : Int, duration : Int64) -> Unit {
  let args = m_layout_transition__set_stagger.borrow_args(2)
  args.set_i32(0, transition_type)
  args.set_i64(1, duration)
  m_layout_transition__set_stagger.invoke_void(self.0, args)
  m_layout_transition__set_stagger.release_args()
}

let m_layout_transition__set_start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"setStartDelay", b"(IJ)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#setStartDelay(int,%20long)>
pub fn LayoutTransition::set_start_delay(self : LayoutTransition, transition_type : Int, delay : Int64) -> Unit {
  let args = m_layout_transition__set_start_delay.borrow_args(2)
  args.set_i32(0, transition_type)
  args.set_i64(1, delay)
  m_layout_transition__set_start_delay.invoke_void(self.0, args)
  m_layout_transition__set_start_delay.release_args()
}

let m_layout_transition__show_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"showChild", b"(Landroid/view/ViewGroup;Landroid/view/View;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#showChild(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] LayoutTransition::show_child(self : LayoutTransition, parent : T0, child : T1) -> Unit {
  let args = m_layout_transition__show_child.borrow_args(2)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  m_layout_transition__show_child.invoke_void(self.0, args)
  m_layout_transition__show_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__show_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"showChild", b"(Landroid/view/ViewGroup;Landroid/view/View;I)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#showChild(android.view.ViewGroup,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] LayoutTransition::show_child_int(self : LayoutTransition, parent : T0, child : T1, old_visibility : Int) -> Unit {
  let args = m_layout_transition__show_child_int.borrow_args(3)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, old_visibility)
  m_layout_transition__show_child_int.invoke_void(self.0, args)
  m_layout_transition__show_child_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_layout_transition__transition_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/LayoutTransition", b"getTransitionListeners", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<Landroid/animation/LayoutTransition$TransitionListener;>;
/// Docs: <https://developer.android.com/reference/android/animation/LayoutTransition#getTransitionListeners()>
pub fn LayoutTransition::transition_listeners(self : LayoutTransition) -> @JavaUtil.List[LayoutTransition_TransitionListener]? {
  let value = m_layout_transition__transition_listeners.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] LayoutTransition::cast(obj : T) -> LayoutTransition? {
  @JniRuntime.cast(obj.as_jobject())
}

