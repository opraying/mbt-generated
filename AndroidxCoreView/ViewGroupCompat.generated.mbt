///|
/// Helper for accessing features in `ViewGroup`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat>
/// java: androidx.core.view.ViewGroupCompat
pub struct ViewGroupCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewGroupCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewGroupCompat with fn from_jobject(obj) {
  ViewGroupCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewGroupCompat with fn static_class_name() {
  Some(b"androidx/core/view/ViewGroupCompat")
}

///|
pub impl Eq for ViewGroupCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewGroupCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewGroupCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewGroupCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewGroupCompat with Eq::{equal, not_equal}

///|
pub extend ViewGroupCompat with Hash::{hash_combine, hash}

///|
pub extend ViewGroupCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewGroupCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewGroupCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewGroupCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewGroupCompat {
  fn as_view_group_compat(Self) -> ViewGroupCompat
}

///|
pub impl IsViewGroupCompat for ViewGroupCompat with fn as_view_group_compat(
  self,
) {
  self
}

///|
pub extend ViewGroupCompat with IsViewGroupCompat::{as_view_group_compat}

///|
pub impl @JavaLang.IsObject for ViewGroupCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewGroupCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#LAYOUT_MODE_CLIP_BOUNDS>
pub const ViewGroupCompat_LAYOUT_MODE_CLIP_BOUNDS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#LAYOUT_MODE_OPTICAL_BOUNDS>
pub const ViewGroupCompat_LAYOUT_MODE_OPTICAL_BOUNDS : Int32 = 1

///|
let m_view_group_compat__get_layout_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"getLayoutMode", b"(Landroid/view/ViewGroup;)I",
  true,
)

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#getLayoutMode(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupCompat::get_layout_mode(
  group : T,
) -> Int32 {
  let value = m_view_group_compat__get_layout_mode.invoke_static_i32_obj(
    group.as_view_group().as_jobject(),
  )
  value
}

///|
let m_view_group_compat__get_nested_scroll_axes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"getNestedScrollAxes", b"(Landroid/view/ViewGroup;)I",
  true,
)

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#getNestedScrollAxes(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupCompat::get_nested_scroll_axes(
  group : T,
) -> Int32 {
  let value = m_view_group_compat__get_nested_scroll_axes.invoke_static_i32_obj(
    group.as_view_group().as_jobject(),
  )
  value
}

///|
let m_view_group_compat__install_compat_insets_dispatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"installCompatInsetsDispatch", b"(Landroid/view/View;)V",
  true,
)

///|
/// Installs a custom `View.OnApplyWindowInsetsListener` which dispatches WindowInsets to the given root and its descendants in a way compatible with Android R+ that consuming or modifying
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#installCompatInsetsDispatch(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewGroupCompat::install_compat_insets_dispatch(
  root : T,
) -> Unit {
  m_view_group_compat__install_compat_insets_dispatch.invoke_static_void_obj(
    root.as_view().as_jobject(),
  )
}

///|
let m_view_group_compat__is_transition_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"isTransitionGroup", b"(Landroid/view/ViewGroup;)Z",
  true,
)

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#isTransitionGroup(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupCompat::is_transition_group(
  group : T,
) -> Bool {
  let value = m_view_group_compat__is_transition_group.invoke_static_bool_obj(
    group.as_view_group().as_jobject(),
  )
  value
}

///|
let m_view_group_compat__on_request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"onRequestSendAccessibilityEvent", b"(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z",
  true,
)

///|
/// Called when a child has requested sending an `AccessibilityEvent` and gives an opportunity to its parent to augment the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#onRequestSendAccessibilityEvent(android.view.ViewGroup,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsViewGroup,
  T1 : @AndroidView.IsView,
  T2 : @AndroidViewAccessibility.IsAccessibilityEvent,
] ViewGroupCompat::on_request_send_accessibility_event(
  group : T0,
  child : T1,
  event : T2,
) -> Bool {
  let args = m_view_group_compat__on_request_send_accessibility_event.borrow_args(
    3,
  )
  let held0 = group.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_accessibility_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_group_compat__on_request_send_accessibility_event.invoke_static_bool(
    args,
  )
  m_view_group_compat__on_request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_group_compat__set_layout_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"setLayoutMode", b"(Landroid/view/ViewGroup;I)V",
  true,
)

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#setLayoutMode(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupCompat::set_layout_mode(
  group : T,
  mode : Int32,
) -> Unit {
  let args = m_view_group_compat__set_layout_mode.borrow_args(2)
  let held0 = group.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  m_view_group_compat__set_layout_mode.invoke_static_void(args)
  m_view_group_compat__set_layout_mode.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group_compat__set_motion_event_splitting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"setMotionEventSplittingEnabled", b"(Landroid/view/ViewGroup;Z)V",
  true,
)

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#setMotionEventSplittingEnabled(android.view.ViewGroup,%20boolean)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupCompat::set_motion_event_splitting_enabled(
  group : T,
  split : Bool,
) -> Unit {
  let args = m_view_group_compat__set_motion_event_splitting_enabled.borrow_args(
    2,
  )
  let held0 = group.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, split)
  m_view_group_compat__set_motion_event_splitting_enabled.invoke_static_void(
    args,
  )
  m_view_group_compat__set_motion_event_splitting_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group_compat__set_transition_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupCompat", b"setTransitionGroup", b"(Landroid/view/ViewGroup;Z)V",
  true,
)

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupCompat#setTransitionGroup(android.view.ViewGroup,%20boolean)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupCompat::set_transition_group(
  group : T,
  is_transition_group : Bool,
) -> Unit {
  let args = m_view_group_compat__set_transition_group.borrow_args(2)
  let held0 = group.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_transition_group)
  m_view_group_compat__set_transition_group.invoke_static_void(args)
  m_view_group_compat__set_transition_group.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewGroupCompat::cast(
  obj : T,
) -> ViewGroupCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
