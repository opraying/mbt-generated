/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl>
/// java: androidx.fragment.app.FragmentTransitionImpl
pub struct FragmentTransitionImpl(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FragmentTransitionImpl with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FragmentTransitionImpl with from_jobject(obj) {
  FragmentTransitionImpl(obj)
}

pub impl @JniRuntime.JavaObject for FragmentTransitionImpl with static_class_name() {
  Some(b"androidx/fragment/app/FragmentTransitionImpl")
}

pub impl Eq for FragmentTransitionImpl with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FragmentTransitionImpl with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FragmentTransitionImpl with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FragmentTransitionImpl with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FragmentTransitionImpl with Eq::{equal, not_equal}

pub extend FragmentTransitionImpl with Hash::{hash_combine, hash}

pub extend FragmentTransitionImpl with Show::{output, to_string}

pub impl @debug.Debug for FragmentTransitionImpl with to_repr(self) {
  @debug.Repr::opaque_("FragmentTransitionImpl", @debug.Repr::literal(self.0.to_string()))
}

pub extend FragmentTransitionImpl with @debug.Debug::{to_repr}

pub(open) trait IsFragmentTransitionImpl {
  as_fragment_transition_impl(Self) -> FragmentTransitionImpl
}

pub impl IsFragmentTransitionImpl for FragmentTransitionImpl with as_fragment_transition_impl(self) {
  self
}

pub extend FragmentTransitionImpl with IsFragmentTransitionImpl::{as_fragment_transition_impl}

pub impl @JavaLang.IsObject for FragmentTransitionImpl with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend FragmentTransitionImpl with @JavaLang.IsObject::{as_object}

let m_fragment_transition_impl__add_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"addTarget", b"(Ljava/lang/Object;Landroid/view/View;)V", false)
/// Adds a View target to a transition.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#addTarget(java.lang.Object,%20android.view.View)>
pub fn[T0 : @JavaLang.IsObject, T1 : @AndroidView.IsView] FragmentTransitionImpl::add_target(self : FragmentTransitionImpl, transition_obj : T0, view : T1) -> Unit {
  let args = m_fragment_transition_impl__add_target.borrow_args(2)
  let held0 = transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition_impl__add_target.invoke_void(self.0, args)
  m_fragment_transition_impl__add_target.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__add_targets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"addTargets", b"(Ljava/lang/Object;Ljava/util/ArrayList;)V", false)
/// This method adds views as targets to the transition, but only if the transition doesn't already have a target.
/// signature: (Ljava/lang/Object;Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#addTargets(java.lang.Object,%20java.util.ArrayList)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaUtil.IsArrayList] FragmentTransitionImpl::add_targets(self : FragmentTransitionImpl, transition_obj : T0, views : T1) -> Unit {
  let args = m_fragment_transition_impl__add_targets.borrow_args(2)
  let held0 = transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = views.as_array_list().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition_impl__add_targets.invoke_void(self.0, args)
  m_fragment_transition_impl__add_targets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__animate_to_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"animateToEnd", b"(Ljava/lang/Object;)V", false)
/// Animate the transition to end.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#animateToEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FragmentTransitionImpl::animate_to_end(self : FragmentTransitionImpl, transition_controller : T) -> Unit {
  m_fragment_transition_impl__animate_to_end.invoke_void_obj(self.0, transition_controller.as_object().as_jobject())
}

let m_fragment_transition_impl__animate_to_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"animateToStart", b"(Ljava/lang/Object;Ljava/lang/Runnable;)V", false)
/// Animate the transition to start.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#animateToStart(java.lang.Object,%20java.lang.Runnable)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsRunnable] FragmentTransitionImpl::animate_to_start(self : FragmentTransitionImpl, transition_controller : T0, complete_runnable : T1) -> Unit {
  let args = m_fragment_transition_impl__animate_to_start.borrow_args(2)
  let held0 = transition_controller.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = complete_runnable.as_runnable().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition_impl__animate_to_start.invoke_void(self.0, args)
  m_fragment_transition_impl__animate_to_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__begin_delayed_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"beginDelayedTransition", b"(Landroid/view/ViewGroup;Ljava/lang/Object;)V", false)
/// Calls `TransitionManager#beginDelayedTransition(ViewGroup, Transition)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#beginDelayedTransition(android.view.ViewGroup,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @JavaLang.IsObject] FragmentTransitionImpl::begin_delayed_transition(self : FragmentTransitionImpl, scene_root : T0, transition : T1?) -> Unit {
  let args = m_fragment_transition_impl__begin_delayed_transition.borrow_args(2)
  let held0 = scene_root.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = match transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  m_fragment_transition_impl__begin_delayed_transition.invoke_void(self.0, args)
  m_fragment_transition_impl__begin_delayed_transition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__bfs_add_view_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"bfsAddViewChildren", b"(Ljava/util/List;Landroid/view/View;)V", true)
/// Uses a breadth-first scheme to add startView and all of its children to views.
/// signature: (Ljava/util/List<Landroid/view/View;>;Landroid/view/View;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#bfsAddViewChildren(java.util.List,%20android.view.View)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsView] FragmentTransitionImpl::bfs_add_view_children(views : T0, start_view : T1) -> Unit {
  let args = m_fragment_transition_impl__bfs_add_view_children.borrow_args(2)
  let held0 = views.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = start_view.as_view().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition_impl__bfs_add_view_children.invoke_static_void(args)
  m_fragment_transition_impl__bfs_add_view_children.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__can_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"canHandle", b"(Ljava/lang/Object;)Z", false)
/// Returns `true` if this implementation can handle the specified `transition`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#canHandle(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FragmentTransitionImpl::can_handle(self : FragmentTransitionImpl, transition : T) -> Bool {
  let value = m_fragment_transition_impl__can_handle.invoke_bool_obj(self.0, transition.as_object().as_jobject())
  value
}

let m_fragment_transition_impl__clone_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"cloneTransition", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Returns a clone of a transition or null if it is null
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#cloneTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FragmentTransitionImpl::clone_transition(self : FragmentTransitionImpl, transition : T?) -> @JavaLang.Object? {
  let held0 = match transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_fragment_transition_impl__clone_transition.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_fragment_transition_impl__control_delayed_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"controlDelayedTransition", b"(Landroid/view/ViewGroup;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Allows for controlling a seekable transition
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#controlDelayedTransition(android.view.ViewGroup,%20java.lang.Object)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @JavaLang.IsObject] FragmentTransitionImpl::control_delayed_transition(self : FragmentTransitionImpl, scene_root : T0, transition : T1) -> @JavaLang.Object? {
  let args = m_fragment_transition_impl__control_delayed_transition.borrow_args(2)
  let held0 = scene_root.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = transition.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_fragment_transition_impl__control_delayed_transition.invoke_obj(self.0, args)
  m_fragment_transition_impl__control_delayed_transition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_fragment_transition_impl__get_bounds_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"getBoundsOnScreen", b"(Landroid/view/View;Landroid/graphics/Rect;)V", false)
/// Replacement for view.getBoundsOnScreen because that is not public.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#getBoundsOnScreen(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] FragmentTransitionImpl::get_bounds_on_screen(self : FragmentTransitionImpl, view : T0, epicenter : T1) -> Unit {
  let args = m_fragment_transition_impl__get_bounds_on_screen.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = epicenter.as_rect().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition_impl__get_bounds_on_screen.invoke_void(self.0, args)
  m_fragment_transition_impl__get_bounds_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__is_null_or_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"isNullOrEmpty", b"(Ljava/util/List;)Z", true)
/// Simple utility to detect if a list is null or has no elements.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#isNullOrEmpty(java.util.List)>
pub fn[T : @JavaUtil.IsList] FragmentTransitionImpl::is_null_or_empty(list : T) -> Bool {
  let value = m_fragment_transition_impl__is_null_or_empty.invoke_static_bool_obj(list.as_list().as_jobject())
  value
}

let m_fragment_transition_impl__is_seeking_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"isSeekingSupported", b"()Z", false)
/// Returns `true` if the Transition is seekable.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#isSeekingSupported()>
pub fn FragmentTransitionImpl::is_seeking_supported(self : FragmentTransitionImpl) -> Bool {
  let value = m_fragment_transition_impl__is_seeking_supported.invoke_bool_0(self.0)
  value
}

let m_fragment_transition_impl__is_seeking_supported_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"isSeekingSupported", b"(Ljava/lang/Object;)Z", false)
/// Returns `true` if the Transition is seekable.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#isSeekingSupported(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FragmentTransitionImpl::is_seeking_supported_object(self : FragmentTransitionImpl, transition : T) -> Bool {
  let value = m_fragment_transition_impl__is_seeking_supported_object.invoke_bool_obj(self.0, transition.as_object().as_jobject())
  value
}

let m_fragment_transition_impl__merge_transitions_in_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"mergeTransitionsInSequence", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Combines enter, exit, and shared element transition so that they play in the proper sequence.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#mergeTransitionsInSequence(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject, T2 : @JavaLang.IsObject] FragmentTransitionImpl::merge_transitions_in_sequence(self : FragmentTransitionImpl, exit_transition_obj : T0?, enter_transition_obj : T1?, shared_element_transition_obj : T2?) -> @JavaLang.Object? {
  let args = m_fragment_transition_impl__merge_transitions_in_sequence.borrow_args(3)
  let held0 = match exit_transition_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match enter_transition_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match shared_element_transition_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_fragment_transition_impl__merge_transitions_in_sequence.invoke_obj(self.0, args)
  m_fragment_transition_impl__merge_transitions_in_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_fragment_transition_impl__merge_transitions_together : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"mergeTransitionsTogether", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Creates a TransitionSet that plays all passed transitions together.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#mergeTransitionsTogether(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject, T2 : @JavaLang.IsObject] FragmentTransitionImpl::merge_transitions_together(self : FragmentTransitionImpl, transition1 : T0?, transition2 : T1?, transition3 : T2?) -> @JavaLang.Object? {
  let args = m_fragment_transition_impl__merge_transitions_together.borrow_args(3)
  let held0 = match transition1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match transition2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match transition3 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_fragment_transition_impl__merge_transitions_together.invoke_obj(self.0, args)
  m_fragment_transition_impl__merge_transitions_together.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_fragment_transition_impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#FragmentTransitionImpl()>
pub fn FragmentTransitionImpl::new() -> FragmentTransitionImpl {
  let made = m_fragment_transition_impl__new.invoke_new_0()
  match made {
    Some(obj) => FragmentTransitionImpl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentTransitionImpl::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_fragment_transition_impl__remove_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"removeTarget", b"(Ljava/lang/Object;Landroid/view/View;)V", false)
/// Remove a View target to a transition.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#removeTarget(java.lang.Object,%20android.view.View)>
pub fn[T0 : @JavaLang.IsObject, T1 : @AndroidView.IsView] FragmentTransitionImpl::remove_target(self : FragmentTransitionImpl, transition_obj : T0, view : T1) -> Unit {
  let args = m_fragment_transition_impl__remove_target.borrow_args(2)
  let held0 = transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition_impl__remove_target.invoke_void(self.0, args)
  m_fragment_transition_impl__remove_target.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__replace_targets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"replaceTargets", b"(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V", false)
/// This method removes the views from transitions that target ONLY those views and replaces them with the new targets list.
/// signature: (Ljava/lang/Object;Ljava/util/ArrayList<Landroid/view/View;>;Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#replaceTargets(java.lang.Object,%20java.util.ArrayList,%20java.util.ArrayList)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaUtil.IsArrayList, T2 : @JavaUtil.IsArrayList] FragmentTransitionImpl::replace_targets(self : FragmentTransitionImpl, transition_obj : T0, old_targets : T1, new_targets : T2) -> Unit {
  let args = m_fragment_transition_impl__replace_targets.borrow_args(3)
  let held0 = transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = old_targets.as_array_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = new_targets.as_array_list().as_jobject()
  args.set_obj(2, held2)
  m_fragment_transition_impl__replace_targets.invoke_void(self.0, args)
  m_fragment_transition_impl__replace_targets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_transition_impl__schedule_hide_fragment_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"scheduleHideFragmentView", b"(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V", false)
/// After the transition completes, the fragment's view is set to GONE and the exiting views are set to VISIBLE.
/// signature: (Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#scheduleHideFragmentView(java.lang.Object,%20android.view.View,%20java.util.ArrayList)>
pub fn[T0 : @JavaLang.IsObject, T1 : @AndroidView.IsView, T2 : @JavaUtil.IsArrayList] FragmentTransitionImpl::schedule_hide_fragment_view(self : FragmentTransitionImpl, exit_transition_obj : T0, fragment_view : T1, exiting_views : T2) -> Unit {
  let args = m_fragment_transition_impl__schedule_hide_fragment_view.borrow_args(3)
  let held0 = exit_transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = fragment_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = exiting_views.as_array_list().as_jobject()
  args.set_obj(2, held2)
  m_fragment_transition_impl__schedule_hide_fragment_view.invoke_void(self.0, args)
  m_fragment_transition_impl__schedule_hide_fragment_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_transition_impl__schedule_remove_targets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"scheduleRemoveTargets", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V", false)
/// After the transition has started, remove all targets that we added to the transitions so that the transitions are left in a clean state.
/// signature: (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/Object;Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/Object;Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#scheduleRemoveTargets(java.lang.Object,%20java.lang.Object,%20java.util.ArrayList,%20java.lang.Object,%20java.util.ArrayList,%20java.lang.Object,%20java.util.ArrayList)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject, T2 : @JavaUtil.IsArrayList, T3 : @JavaLang.IsObject, T4 : @JavaUtil.IsArrayList, T5 : @JavaLang.IsObject, T6 : @JavaUtil.IsArrayList] FragmentTransitionImpl::schedule_remove_targets(self : FragmentTransitionImpl, overall_transition_obj : T0, enter_transition : T1?, entering_views : T2?, exit_transition : T3?, exiting_views : T4?, shared_element_transition : T5?, shared_elements_in : T6?) -> Unit {
  let args = m_fragment_transition_impl__schedule_remove_targets.borrow_args(7)
  let held0 = overall_transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = match enter_transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match entering_views {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match exit_transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match exiting_views {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match shared_element_transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = match shared_elements_in {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(6, held6)
  m_fragment_transition_impl__schedule_remove_targets.invoke_void(self.0, args)
  m_fragment_transition_impl__schedule_remove_targets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
}

let m_fragment_transition_impl__set_current_play_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"setCurrentPlayTime", b"(Ljava/lang/Object;F)V", false)
/// Uses given progress to set the current play time of the transition.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#setCurrentPlayTime(java.lang.Object,%20float)>
pub fn[T : @JavaLang.IsObject] FragmentTransitionImpl::set_current_play_time(self : FragmentTransitionImpl, transition_controller : T, progress : Float) -> Unit {
  let args = m_fragment_transition_impl__set_current_play_time.borrow_args(2)
  let held0 = transition_controller.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, progress)
  m_fragment_transition_impl__set_current_play_time.invoke_void(self.0, args)
  m_fragment_transition_impl__set_current_play_time.release_args()
  @JniRuntime.keepalive(held0)
}

let m_fragment_transition_impl__set_epicenter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"setEpicenter", b"(Ljava/lang/Object;Landroid/graphics/Rect;)V", false)
/// Sets the epicenter of a transition to a rect object.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#setEpicenter(java.lang.Object,%20android.graphics.Rect)>
pub fn[T0 : @JavaLang.IsObject, T1 : @AndroidGraphics.IsRect] FragmentTransitionImpl::set_epicenter(self : FragmentTransitionImpl, transition_obj : T0, epicenter : T1) -> Unit {
  let args = m_fragment_transition_impl__set_epicenter.borrow_args(2)
  let held0 = transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = epicenter.as_rect().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition_impl__set_epicenter.invoke_void(self.0, args)
  m_fragment_transition_impl__set_epicenter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__set_epicenter_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"setEpicenter", b"(Ljava/lang/Object;Landroid/view/View;)V", false)
/// Sets a transition epicenter to the rectangle of a given View.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#setEpicenter(java.lang.Object,%20android.view.View)>
pub fn[T0 : @JavaLang.IsObject, T1 : @AndroidView.IsView] FragmentTransitionImpl::set_epicenter_view(self : FragmentTransitionImpl, transition_obj : T0, view : T1?) -> Unit {
  let args = m_fragment_transition_impl__set_epicenter_view.borrow_args(2)
  let held0 = transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  m_fragment_transition_impl__set_epicenter_view.invoke_void(self.0, args)
  m_fragment_transition_impl__set_epicenter_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_fragment_transition_impl__set_listener_for_transition_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"setListenerForTransitionEnd", b"(Landroidx/fragment/app/Fragment;Ljava/lang/Object;Landroidx/core/os/CancellationSignal;Ljava/lang/Runnable;)V", false)
/// Set a listener for Transition end events.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#setListenerForTransitionEnd(androidx.fragment.app.Fragment,%20java.lang.Object,%20androidx.core.os.CancellationSignal,%20java.lang.Runnable)>
pub fn[T0 : IsFragment, T1 : @JavaLang.IsObject, T2 : @AndroidxCoreOs.IsCancellationSignal, T3 : @JavaLang.IsRunnable] FragmentTransitionImpl::set_listener_for_transition_end(self : FragmentTransitionImpl, out_fragment : T0, transition : T1, signal : T2, transition_complete_runnable : T3) -> Unit {
  let args = m_fragment_transition_impl__set_listener_for_transition_end.borrow_args(4)
  let held0 = out_fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = transition.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(2, held2)
  let held3 = transition_complete_runnable.as_runnable().as_jobject()
  args.set_obj(3, held3)
  m_fragment_transition_impl__set_listener_for_transition_end.invoke_void(self.0, args)
  m_fragment_transition_impl__set_listener_for_transition_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

let m_fragment_transition_impl__set_listener_for_transition_end_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"setListenerForTransitionEnd", b"(Landroidx/fragment/app/Fragment;Ljava/lang/Object;Landroidx/core/os/CancellationSignal;Ljava/lang/Runnable;Ljava/lang/Runnable;)V", false)
/// Set a listener for Transition end events.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#setListenerForTransitionEnd(androidx.fragment.app.Fragment,%20java.lang.Object,%20androidx.core.os.CancellationSignal,%20java.lang.Runnable,%20java.lang.Runnable)>
pub fn[T0 : IsFragment, T1 : @JavaLang.IsObject, T2 : @AndroidxCoreOs.IsCancellationSignal, T3 : @JavaLang.IsRunnable, T4 : @JavaLang.IsRunnable] FragmentTransitionImpl::set_listener_for_transition_end_runnable(self : FragmentTransitionImpl, out_fragment : T0, transition : T1, signal : T2, cancel_runnable : T3, transition_complete_runnable : T4) -> Unit {
  let args = m_fragment_transition_impl__set_listener_for_transition_end_runnable.borrow_args(5)
  let held0 = out_fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = transition.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(2, held2)
  let held3 = cancel_runnable.as_runnable().as_jobject()
  args.set_obj(3, held3)
  let held4 = transition_complete_runnable.as_runnable().as_jobject()
  args.set_obj(4, held4)
  m_fragment_transition_impl__set_listener_for_transition_end_runnable.invoke_void(self.0, args)
  m_fragment_transition_impl__set_listener_for_transition_end_runnable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

let m_fragment_transition_impl__set_shared_element_targets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"setSharedElementTargets", b"(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V", false)
/// Finds all children of the shared elements and sets the wrapping TransitionSet targets to point to those.
/// signature: (Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#setSharedElementTargets(java.lang.Object,%20android.view.View,%20java.util.ArrayList)>
pub fn[T0 : @JavaLang.IsObject, T1 : @AndroidView.IsView, T2 : @JavaUtil.IsArrayList] FragmentTransitionImpl::set_shared_element_targets(self : FragmentTransitionImpl, transition_obj : T0, non_existent_view : T1, shared_views : T2) -> Unit {
  let args = m_fragment_transition_impl__set_shared_element_targets.borrow_args(3)
  let held0 = transition_obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = non_existent_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = shared_views.as_array_list().as_jobject()
  args.set_obj(2, held2)
  m_fragment_transition_impl__set_shared_element_targets.invoke_void(self.0, args)
  m_fragment_transition_impl__set_shared_element_targets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_transition_impl__swap_shared_element_targets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"swapSharedElementTargets", b"(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V", false)
/// Swap the targets for the shared element transition from those Views in sharedElementsOut to those in sharedElementsIn
/// signature: (Ljava/lang/Object;Ljava/util/ArrayList<Landroid/view/View;>;Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#swapSharedElementTargets(java.lang.Object,%20java.util.ArrayList,%20java.util.ArrayList)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaUtil.IsArrayList, T2 : @JavaUtil.IsArrayList] FragmentTransitionImpl::swap_shared_element_targets(self : FragmentTransitionImpl, shared_element_transition_obj : T0?, shared_elements_out : T1?, shared_elements_in : T2?) -> Unit {
  let args = m_fragment_transition_impl__swap_shared_element_targets.borrow_args(3)
  let held0 = match shared_element_transition_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match shared_elements_out {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match shared_elements_in {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(2, held2)
  m_fragment_transition_impl__swap_shared_element_targets.invoke_void(self.0, args)
  m_fragment_transition_impl__swap_shared_element_targets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_fragment_transition_impl__wrap_transition_in_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/FragmentTransitionImpl", b"wrapTransitionInSet", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Wraps a transition in a TransitionSet and returns the set.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransitionImpl#wrapTransitionInSet(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FragmentTransitionImpl::wrap_transition_in_set(self : FragmentTransitionImpl, transition : T?) -> @JavaLang.Object? {
  let held0 = match transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_fragment_transition_impl__wrap_transition_in_set.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] FragmentTransitionImpl::cast(obj : T) -> FragmentTransitionImpl? {
  @JniRuntime.cast(obj.as_jobject())
}

