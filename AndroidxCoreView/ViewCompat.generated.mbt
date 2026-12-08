///|
/// Helper for accessing features in `View`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat>
/// java: androidx.core.view.ViewCompat
pub struct ViewCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat with fn from_jobject(obj) {
  ViewCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat with fn static_class_name() {
  Some(b"androidx/core/view/ViewCompat")
}

///|
pub impl Eq for ViewCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewCompat with Eq::{equal, not_equal}

///|
pub extend ViewCompat with Hash::{hash_combine, hash}

///|
pub extend ViewCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewCompat with fn to_repr(self) {
  @debug.Repr::opaque_("ViewCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewCompat {
  fn as_view_compat(Self) -> ViewCompat
}

///|
pub impl IsViewCompat for ViewCompat with fn as_view_compat(self) {
  self
}

///|
pub extend ViewCompat with IsViewCompat::{as_view_compat}

///|
pub impl @JavaLang.IsObject for ViewCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#ACCESSIBILITY_LIVE_REGION_ASSERTIVE>
pub const ViewCompat_ACCESSIBILITY_LIVE_REGION_ASSERTIVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#ACCESSIBILITY_LIVE_REGION_NONE>
pub const ViewCompat_ACCESSIBILITY_LIVE_REGION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#ACCESSIBILITY_LIVE_REGION_POLITE>
pub const ViewCompat_ACCESSIBILITY_LIVE_REGION_POLITE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_ACCESSIBILITY_AUTO>
pub const ViewCompat_IMPORTANT_FOR_ACCESSIBILITY_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_ACCESSIBILITY_NO>
pub const ViewCompat_IMPORTANT_FOR_ACCESSIBILITY_NO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS>
pub const ViewCompat_IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_ACCESSIBILITY_YES>
pub const ViewCompat_IMPORTANT_FOR_ACCESSIBILITY_YES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_CONTENT_CAPTURE_AUTO>
pub const ViewCompat_IMPORTANT_FOR_CONTENT_CAPTURE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_CONTENT_CAPTURE_NO>
pub const ViewCompat_IMPORTANT_FOR_CONTENT_CAPTURE_NO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_CONTENT_CAPTURE_NO_EXCLUDE_DESCENDANTS>
pub const ViewCompat_IMPORTANT_FOR_CONTENT_CAPTURE_NO_EXCLUDE_DESCENDANTS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_CONTENT_CAPTURE_YES>
pub const ViewCompat_IMPORTANT_FOR_CONTENT_CAPTURE_YES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#IMPORTANT_FOR_CONTENT_CAPTURE_YES_EXCLUDE_DESCENDANTS>
pub const ViewCompat_IMPORTANT_FOR_CONTENT_CAPTURE_YES_EXCLUDE_DESCENDANTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#LAYER_TYPE_HARDWARE>
pub const ViewCompat_LAYER_TYPE_HARDWARE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#LAYER_TYPE_NONE>
pub const ViewCompat_LAYER_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#LAYER_TYPE_SOFTWARE>
pub const ViewCompat_LAYER_TYPE_SOFTWARE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#LAYOUT_DIRECTION_INHERIT>
pub const ViewCompat_LAYOUT_DIRECTION_INHERIT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#LAYOUT_DIRECTION_LOCALE>
pub const ViewCompat_LAYOUT_DIRECTION_LOCALE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#LAYOUT_DIRECTION_LTR>
pub const ViewCompat_LAYOUT_DIRECTION_LTR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#LAYOUT_DIRECTION_RTL>
pub const ViewCompat_LAYOUT_DIRECTION_RTL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#MEASURED_HEIGHT_STATE_SHIFT>
pub const ViewCompat_MEASURED_HEIGHT_STATE_SHIFT : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#MEASURED_SIZE_MASK>
pub const ViewCompat_MEASURED_SIZE_MASK : Int32 = 16777215

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#MEASURED_STATE_MASK>
pub const ViewCompat_MEASURED_STATE_MASK : Int32 = -16777216

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#MEASURED_STATE_TOO_SMALL>
pub const ViewCompat_MEASURED_STATE_TOO_SMALL : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#OVER_SCROLL_ALWAYS>
pub const ViewCompat_OVER_SCROLL_ALWAYS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#OVER_SCROLL_IF_CONTENT_SCROLLS>
pub const ViewCompat_OVER_SCROLL_IF_CONTENT_SCROLLS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#OVER_SCROLL_NEVER>
pub const ViewCompat_OVER_SCROLL_NEVER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_AXIS_HORIZONTAL>
pub const ViewCompat_SCROLL_AXIS_HORIZONTAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_AXIS_NONE>
pub const ViewCompat_SCROLL_AXIS_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_AXIS_VERTICAL>
pub const ViewCompat_SCROLL_AXIS_VERTICAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_INDICATOR_BOTTOM>
pub const ViewCompat_SCROLL_INDICATOR_BOTTOM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_INDICATOR_END>
pub const ViewCompat_SCROLL_INDICATOR_END : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_INDICATOR_LEFT>
pub const ViewCompat_SCROLL_INDICATOR_LEFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_INDICATOR_RIGHT>
pub const ViewCompat_SCROLL_INDICATOR_RIGHT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_INDICATOR_START>
pub const ViewCompat_SCROLL_INDICATOR_START : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#SCROLL_INDICATOR_TOP>
pub const ViewCompat_SCROLL_INDICATOR_TOP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#TYPE_NON_TOUCH>
pub const ViewCompat_TYPE_NON_TOUCH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#TYPE_TOUCH>
pub const ViewCompat_TYPE_TOUCH : Int32 = 0

///|
let m_view_compat__add_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"addAccessibilityAction", b"(Landroid/view/View;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)I",
  true,
)

///|
/// Adds an accessibility action that can be performed on a node associated with a view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#addAccessibilityAction(android.view.View,%20java.lang.CharSequence,%20androidx.core.view.accessibility.AccessibilityViewCommand)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidxCoreViewAccessibility.IsAccessibilityViewCommand,
] ViewCompat::add_accessibility_action(
  view : T0,
  label : T1,
  command : T2,
) -> Int32 {
  let args = m_view_compat__add_accessibility_action.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = label.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = command.as_accessibility_view_command().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_compat__add_accessibility_action.invoke_static_i32(args)
  m_view_compat__add_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_compat__add_keyboard_navigation_clusters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"addKeyboardNavigationClusters", b"(Landroid/view/View;Ljava/util/Collection;I)V",
  true,
)

///|
/// Adds any keyboard navigation cluster roots that are descendants of `view` ( including `view` if it is a cluster root itself) to `views`.
/// signature: (Landroid/view/View;Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#addKeyboardNavigationClusters(android.view.View,%20java.util.Collection,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaUtil.IsCollection] ViewCompat::add_keyboard_navigation_clusters(
  view : T0,
  views : T1,
  direction : Int32,
) -> Unit {
  let args = m_view_compat__add_keyboard_navigation_clusters.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = views.as_collection().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, direction)
  m_view_compat__add_keyboard_navigation_clusters.invoke_static_void(args)
  m_view_compat__add_keyboard_navigation_clusters.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__add_on_unhandled_key_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"addOnUnhandledKeyEventListener", b"(Landroid/view/View;Landroidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat;)V",
  true,
)

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#addOnUnhandledKeyEventListener(android.view.View,%20androidx.core.view.ViewCompat.OnUnhandledKeyEventListenerCompat)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsViewCompat_OnUnhandledKeyEventListenerCompat,
] ViewCompat::add_on_unhandled_key_event_listener(
  view : T0,
  listener : T1,
) -> Unit {
  let args = m_view_compat__add_on_unhandled_key_event_listener.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_view_compat_on_unhandled_key_event_listener_compat()
    .as_jobject()
  args.set_obj(1, held1)
  m_view_compat__add_on_unhandled_key_event_listener.invoke_static_void(args)
  m_view_compat__add_on_unhandled_key_event_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__add_overlay_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"addOverlayView", b"(Landroid/view/ViewGroup;Landroid/view/View;)V",
  true,
)

///|
/// Convenience method to add `overlay` to `overlayHost`'s `View#getOverlay() overlay` and assign the `ViewTree#setViewTreeDisjointParent(View, ViewParent) disjointParent` in the overlay
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#addOverlayView(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] ViewCompat::add_overlay_view(
  overlay_host : T0,
  overlay : T1,
) -> Unit {
  let args = m_view_compat__add_overlay_view.borrow_args(2)
  let held0 = overlay_host.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = overlay.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__add_overlay_view.invoke_static_void(args)
  m_view_compat__add_overlay_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__animate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"animate", b"(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  true,
)

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#animate(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::animate(
  view : T,
) -> ViewPropertyAnimatorCompat {
  let value = m_view_compat__animate.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_compat__can_scroll_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"canScrollHorizontally", b"(Landroid/view/View;I)Z",
  true,
)

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#canScrollHorizontally(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::can_scroll_horizontally(
  view : T,
  direction : Int32,
) -> Bool {
  let args = m_view_compat__can_scroll_horizontally.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view_compat__can_scroll_horizontally.invoke_static_bool(args)
  m_view_compat__can_scroll_horizontally.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__can_scroll_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"canScrollVertically", b"(Landroid/view/View;I)Z",
  true,
)

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#canScrollVertically(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::can_scroll_vertically(
  view : T,
  direction : Int32,
) -> Bool {
  let args = m_view_compat__can_scroll_vertically.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view_compat__can_scroll_vertically.invoke_static_bool(args)
  m_view_compat__can_scroll_vertically.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__cancel_drag_and_drop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"cancelDragAndDrop", b"(Landroid/view/View;)V",
  true,
)

///|
/// Cancel the drag and drop operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#cancelDragAndDrop(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::cancel_drag_and_drop(v : T) -> Unit {
  m_view_compat__cancel_drag_and_drop.invoke_static_void_obj(
    v.as_view().as_jobject(),
  )
}

///|
let m_view_compat__combine_measured_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"combineMeasuredStates", b"(II)I", true,
)

///|
/// Merge two states as returned by `#getMeasuredState(View)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#combineMeasuredStates(int,%20int)>
pub fn ViewCompat::combine_measured_states(
  cur_state : Int32,
  new_state : Int32,
) -> Int32 {
  let args = m_view_compat__combine_measured_states.borrow_args(2)
  args.set_i32(0, cur_state)
  args.set_i32(1, new_state)
  let value = m_view_compat__combine_measured_states.invoke_static_i32(args)
  m_view_compat__combine_measured_states.release_args()
  value
}

///|
let m_view_compat__compute_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"computeSystemWindowInsets", b"(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;Landroid/graphics/Rect;)Landroidx/core/view/WindowInsetsCompat;",
  true,
)

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#computeSystemWindowInsets(android.view.View,%20androidx.core.view.WindowInsetsCompat,%20android.graphics.Rect)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsWindowInsetsCompat,
  T2 : @AndroidGraphics.IsRect,
] ViewCompat::compute_system_window_insets(
  view : T0,
  insets : T1,
  out_local_insets : T2,
) -> WindowInsetsCompat {
  let args = m_view_compat__compute_system_window_insets.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = insets.as_window_insets_compat().as_jobject()
  args.set_obj(1, held1)
  let held2 = out_local_insets.as_rect().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_compat__compute_system_window_insets.invoke_static_obj(
    args,
  )
  m_view_compat__compute_system_window_insets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_view_compat__dispatch_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchApplyWindowInsets", b"(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;",
  true,
)

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchApplyWindowInsets(android.view.View,%20androidx.core.view.WindowInsetsCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : IsWindowInsetsCompat] ViewCompat::dispatch_apply_window_insets(
  view : T0,
  insets : T1,
) -> WindowInsetsCompat {
  let args = m_view_compat__dispatch_apply_window_insets.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = insets.as_window_insets_compat().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_compat__dispatch_apply_window_insets.invoke_static_obj(
    args,
  )
  m_view_compat__dispatch_apply_window_insets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_view_compat__dispatch_finish_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchFinishTemporaryDetach", b"(Landroid/view/View;)V",
  true,
)

///|
/// Notify a view that its temporary detach has ended; the view is now reattached.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchFinishTemporaryDetach(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_finish_temporary_detach(
  view : T,
) -> Unit {
  m_view_compat__dispatch_finish_temporary_detach.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
let m_view_compat__dispatch_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchNestedFling", b"(Landroid/view/View;FFZ)Z",
  true,
)

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_nested_fling(
  view : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_view_compat__dispatch_nested_fling.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  args.set_bool(3, consumed)
  let value = m_view_compat__dispatch_nested_fling.invoke_static_bool(args)
  m_view_compat__dispatch_nested_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__dispatch_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchNestedPreFling", b"(Landroid/view/View;FF)Z",
  true,
)

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_nested_pre_fling(
  view : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_view_compat__dispatch_nested_pre_fling.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  let value = m_view_compat__dispatch_nested_pre_fling.invoke_static_bool(args)
  m_view_compat__dispatch_nested_pre_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__dispatch_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchNestedPreScroll", b"(Landroid/view/View;II[I[I)Z",
  true,
)

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchNestedPreScroll(android.view.View,%20int,%20int,%20int[],%20int[])>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_nested_pre_scroll(
  view : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_view_compat__dispatch_nested_pre_scroll.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = match consumed {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_view_compat__dispatch_nested_pre_scroll.invoke_static_bool(args)
  m_view_compat__dispatch_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_view_compat__dispatch_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchNestedPreScroll", b"(Landroid/view/View;II[I[II)Z",
  true,
)

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchNestedPreScroll(android.view.View,%20int,%20int,%20int[],%20int[],%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_nested_pre_scroll_int(
  view : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
) -> Bool {
  let args = m_view_compat__dispatch_nested_pre_scroll_int.borrow_args(6)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = match consumed {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, type_)
  let value = m_view_compat__dispatch_nested_pre_scroll_int.invoke_static_bool(
    args,
  )
  m_view_compat__dispatch_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_view_compat__dispatch_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchNestedScroll", b"(Landroid/view/View;IIII[I)Z",
  true,
)

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_nested_scroll(
  view : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_view_compat__dispatch_nested_scroll.borrow_args(6)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  let held5 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  let value = m_view_compat__dispatch_nested_scroll.invoke_static_bool(args)
  m_view_compat__dispatch_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  value
}

///|
let m_view_compat__dispatch_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchNestedScroll", b"(Landroid/view/View;IIII[II)Z",
  true,
)

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int[],%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_nested_scroll_int(
  view : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
) -> Bool {
  let args = m_view_compat__dispatch_nested_scroll_int.borrow_args(7)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  let held5 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  args.set_i32(6, type_)
  let value = m_view_compat__dispatch_nested_scroll_int.invoke_static_bool(args)
  m_view_compat__dispatch_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  value
}

///|
let m_view_compat__dispatch_nested_scroll_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchNestedScroll", b"(Landroid/view/View;IIII[II[I)V",
  true,
)

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int[],%20int,%20int[])>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_nested_scroll_int_array_int(
  view : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_view_compat__dispatch_nested_scroll_int_array_int.borrow_args(8)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  let held5 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  args.set_i32(6, type_)
  let held7 = consumed.as_jobject()
  args.set_obj(7, held7)
  m_view_compat__dispatch_nested_scroll_int_array_int.invoke_static_void(args)
  m_view_compat__dispatch_nested_scroll_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
}

///|
let m_view_compat__dispatch_start_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"dispatchStartTemporaryDetach", b"(Landroid/view/View;)V",
  true,
)

///|
/// Notify a view that it is being temporarily detached.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#dispatchStartTemporaryDetach(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::dispatch_start_temporary_detach(
  view : T,
) -> Unit {
  m_view_compat__dispatch_start_temporary_detach.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
let m_view_compat__enable_accessible_clickable_span_support : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"enableAccessibleClickableSpanSupport", b"(Landroid/view/View;)V",
  true,
)

///|
/// Allow accessibility services to find and activate clickable spans in the application.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#enableAccessibleClickableSpanSupport(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::enable_accessible_clickable_span_support(
  view : T,
) -> Unit {
  m_view_compat__enable_accessible_clickable_span_support.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
let m_view_compat__generate_view_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"generateViewId", b"()I", true,
)

///|
/// Generate a value suitable for use in `View#setId(int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#generateViewId()>
pub fn ViewCompat::generate_view_id() -> Int32 {
  let value = m_view_compat__generate_view_id.invoke_static_i32_0()
  value
}

///|
let m_view_compat__get_accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getAccessibilityDelegate", b"(Landroid/view/View;)Landroidx/core/view/AccessibilityDelegateCompat;",
  true,
)

///|
/// Get the current accessibility delegate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getAccessibilityDelegate(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_accessibility_delegate(
  view : T,
) -> AccessibilityDelegateCompat? {
  let value = m_view_compat__get_accessibility_delegate.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityDelegateCompat::from_jobject(obj))
  }
}

///|
let m_view_compat__get_accessibility_live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getAccessibilityLiveRegion", b"(Landroid/view/View;)I",
  true,
)

///|
/// Gets the live region mode for the specified View.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getAccessibilityLiveRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_accessibility_live_region(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_accessibility_live_region.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_accessibility_node_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getAccessibilityNodeProvider", b"(Landroid/view/View;)Landroidx/core/view/accessibility/AccessibilityNodeProviderCompat;",
  true,
)

///|
/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `android.accessibilityservice.AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getAccessibilityNodeProvider(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_accessibility_node_provider(
  view : T,
) -> @AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat? {
  let value = m_view_compat__get_accessibility_node_provider.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_view_compat__get_accessibility_pane_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getAccessibilityPaneTitle", b"(Landroid/view/View;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Get the title of the pane for purposes of accessibility.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getAccessibilityPaneTitle(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_accessibility_pane_title(
  view : T,
) -> @JavaLang.CharSequence? {
  let value = m_view_compat__get_accessibility_pane_title.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_view_compat__get_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getAlpha", b"(Landroid/view/View;)F", true,
)

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getAlpha(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_alpha(view : T) -> Float {
  let args = m_view_compat__get_alpha.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_alpha.invoke_static_f32(args)
  m_view_compat__get_alpha.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_autofill_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getAutofillId", b"(Landroid/view/View;)Landroidx/core/view/autofill/AutofillIdCompat;",
  true,
)

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getAutofillId(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_autofill_id(
  v : T,
) -> @AndroidxCoreViewAutofill.AutofillIdCompat? {
  let value = m_view_compat__get_autofill_id.invoke_static_obj_obj(
    v.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreViewAutofill.AutofillIdCompat::from_jobject(obj))
  }
}

///|
let m_view_compat__get_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getBackgroundTintList", b"(Landroid/view/View;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getBackgroundTintList(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_background_tint_list(
  view : T,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_view_compat__get_background_tint_list.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_view_compat__get_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getBackgroundTintMode", b"(Landroid/view/View;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getBackgroundTintMode(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_background_tint_mode(
  view : T,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_view_compat__get_background_tint_mode.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_view_compat__get_clip_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getClipBounds", b"(Landroid/view/View;)Landroid/graphics/Rect;",
  true,
)

///|
/// Returns a copy of the current `#setClipBounds(View, Rect)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getClipBounds(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_clip_bounds(
  view : T,
) -> @AndroidGraphics.Rect? {
  let value = m_view_compat__get_clip_bounds.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_view_compat__get_content_capture_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getContentCaptureSession", b"(Landroid/view/View;)Landroidx/core/view/contentcapture/ContentCaptureSessionCompat;",
  true,
)

///|
/// Gets the session used to notify content capture events.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getContentCaptureSession(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_content_capture_session(
  v : T,
) -> @AndroidxCoreViewContentcapture.ContentCaptureSessionCompat? {
  let value = m_view_compat__get_content_capture_session.invoke_static_obj_obj(
    v.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxCoreViewContentcapture.ContentCaptureSessionCompat::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_view_compat__get_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getDisplay", b"(Landroid/view/View;)Landroid/view/Display;",
  true,
)

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getDisplay(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_display(
  view : T,
) -> @AndroidView.Display? {
  let value = m_view_compat__get_display.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Display::from_jobject(obj))
  }
}

///|
let m_view_compat__get_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getElevation", b"(Landroid/view/View;)F", true,
)

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getElevation(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_elevation(view : T) -> Float {
  let args = m_view_compat__get_elevation.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_elevation.invoke_static_f32(args)
  m_view_compat__get_elevation.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_fits_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getFitsSystemWindows", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns true if this view should adapt to fit system window insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getFitsSystemWindows(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_fits_system_windows(
  view : T,
) -> Bool {
  let value = m_view_compat__get_fits_system_windows.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getImportantForAccessibility", b"(Landroid/view/View;)I",
  true,
)

///|
/// Gets the mode for determining whether this View is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getImportantForAccessibility(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_important_for_accessibility(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_important_for_accessibility.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_important_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getImportantForAutofill", b"(Landroid/view/View;)I",
  true,
)

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getImportantForAutofill(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_important_for_autofill(
  v : T,
) -> Int32 {
  let value = m_view_compat__get_important_for_autofill.invoke_static_i32_obj(
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_important_for_content_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getImportantForContentCapture", b"(Landroid/view/View;)I",
  true,
)

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getImportantForContentCapture(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_important_for_content_capture(
  v : T,
) -> Int32 {
  let value = m_view_compat__get_important_for_content_capture.invoke_static_i32_obj(
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_label_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getLabelFor", b"(Landroid/view/View;)I", true,
)

///|
/// Gets the id of a view for which a given view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getLabelFor(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_label_for(view : T) -> Int32 {
  let value = m_view_compat__get_label_for.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_layer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getLayerType", b"(Landroid/view/View;)I", true,
)

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getLayerType(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_layer_type(view : T) -> Int32 {
  let value = m_view_compat__get_layer_type.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getLayoutDirection", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getLayoutDirection(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_layout_direction(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_layout_direction.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getMatrix", b"(Landroid/view/View;)Landroid/graphics/Matrix;",
  true,
)

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getMatrix(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_matrix(
  view : T,
) -> @AndroidGraphics.Matrix? {
  let value = m_view_compat__get_matrix.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Matrix::from_jobject(obj))
  }
}

///|
let m_view_compat__get_measured_height_and_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getMeasuredHeightAndState", b"(Landroid/view/View;)I",
  true,
)

///|
/// Return the full height measurement information for this view as computed by the most recent call to `android.view.View#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getMeasuredHeightAndState(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_measured_height_and_state(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_measured_height_and_state.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_measured_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getMeasuredState", b"(Landroid/view/View;)I",
  true,
)

///|
/// Return only the state bits of `#getMeasuredWidthAndState` and `#getMeasuredHeightAndState`, combined into one integer.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getMeasuredState(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_measured_state(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_measured_state.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_measured_width_and_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getMeasuredWidthAndState", b"(Landroid/view/View;)I",
  true,
)

///|
/// Return the full width measurement information for this view as computed by the most recent call to `android.view.View#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getMeasuredWidthAndState(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_measured_width_and_state(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_measured_width_and_state.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getMinimumHeight", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getMinimumHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_minimum_height(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_minimum_height.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getMinimumWidth", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getMinimumWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_minimum_width(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_minimum_width.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_next_cluster_forward_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getNextClusterForwardId", b"(Landroid/view/View;)I",
  true,
)

///|
/// Gets the ID of the next keyboard navigation cluster root.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getNextClusterForwardId(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_next_cluster_forward_id(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_next_cluster_forward_id.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_on_receive_content_mime_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getOnReceiveContentMimeTypes", b"(Landroid/view/View;)[Ljava/lang/String;",
  true,
)

///|
/// Returns the MIME types accepted by the listener configured on the given view via `#setOnReceiveContentListener`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getOnReceiveContentMimeTypes(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_on_receive_content_mime_types(
  view : T,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_view_compat__get_on_receive_content_mime_types.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_view_compat__get_over_scroll_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getOverScrollMode", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getOverScrollMode(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_over_scroll_mode(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_over_scroll_mode.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_padding_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getPaddingEnd", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns the end padding of the specified view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getPaddingEnd(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_padding_end(view : T) -> Int32 {
  let value = m_view_compat__get_padding_end.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_padding_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getPaddingStart", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns the start padding of the specified view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getPaddingStart(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_padding_start(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_padding_start.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_parent_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getParentForAccessibility", b"(Landroid/view/View;)Landroid/view/ViewParent;",
  true,
)

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getParentForAccessibility(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_parent_for_accessibility(
  view : T,
) -> @AndroidView.ViewParent? {
  let value = m_view_compat__get_parent_for_accessibility.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ViewParent::from_jobject(obj))
  }
}

///|
let m_view_compat__get_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getPivotX", b"(Landroid/view/View;)F", true,
)

///|
/// The x location of the point around which the view is `#setRotation(View, float) rotated` and `#setScaleX(View, float) scaled`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getPivotX(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_pivot_x(view : T) -> Float {
  let args = m_view_compat__get_pivot_x.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_pivot_x.invoke_static_f32(args)
  m_view_compat__get_pivot_x.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getPivotY", b"(Landroid/view/View;)F", true,
)

///|
/// The y location of the point around which the view is `#setRotation(View,` float) rotated} and `#setScaleY(View, float) scaled`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getPivotY(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_pivot_y(view : T) -> Float {
  let args = m_view_compat__get_pivot_y.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_pivot_y.invoke_static_f32(args)
  m_view_compat__get_pivot_y.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_root_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getRootWindowInsets", b"(Landroid/view/View;)Landroidx/core/view/WindowInsetsCompat;",
  true,
)

///|
/// Provide original `WindowInsetsCompat` that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getRootWindowInsets(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_root_window_insets(
  view : T,
) -> WindowInsetsCompat? {
  let value = m_view_compat__get_root_window_insets.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WindowInsetsCompat::from_jobject(obj))
  }
}

///|
let m_view_compat__get_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getRotation", b"(Landroid/view/View;)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getRotation(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_rotation(view : T) -> Float {
  let args = m_view_compat__get_rotation.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_rotation.invoke_static_f32(args)
  m_view_compat__get_rotation.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getRotationX", b"(Landroid/view/View;)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getRotationX(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_rotation_x(view : T) -> Float {
  let args = m_view_compat__get_rotation_x.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_rotation_x.invoke_static_f32(args)
  m_view_compat__get_rotation_x.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getRotationY", b"(Landroid/view/View;)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getRotationY(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_rotation_y(view : T) -> Float {
  let args = m_view_compat__get_rotation_y.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_rotation_y.invoke_static_f32(args)
  m_view_compat__get_rotation_y.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getScaleX", b"(Landroid/view/View;)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getScaleX(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_scale_x(view : T) -> Float {
  let args = m_view_compat__get_scale_x.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_scale_x.invoke_static_f32(args)
  m_view_compat__get_scale_x.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getScaleY", b"(Landroid/view/View;)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getScaleY(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_scale_y(view : T) -> Float {
  let args = m_view_compat__get_scale_y.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_scale_y.invoke_static_f32(args)
  m_view_compat__get_scale_y.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_scroll_indicators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getScrollIndicators", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getScrollIndicators(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_scroll_indicators(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_scroll_indicators.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getStateDescription", b"(Landroid/view/View;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the `View`'s state description.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getStateDescription(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_state_description(
  view : T,
) -> @JavaLang.CharSequence? {
  let value = m_view_compat__get_state_description.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_view_compat__get_system_gesture_exclusion_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getSystemGestureExclusionRects", b"(Landroid/view/View;)Ljava/util/List;",
  true,
)

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Landroid/view/View;)Ljava/util/List<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getSystemGestureExclusionRects(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_system_gesture_exclusion_rects(
  view : T,
) -> @JavaUtil.List[@AndroidGraphics.Rect] {
  let value = m_view_compat__get_system_gesture_exclusion_rects.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_view_compat__get_transition_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getTransitionName", b"(Landroid/view/View;)Ljava/lang/String;",
  true,
)

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getTransitionName(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_transition_name(
  view : T,
) -> String? {
  let value = m_view_compat__get_transition_name.invoke_static_string_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getTranslationX", b"(Landroid/view/View;)F",
  true,
)

///|
/// The horizontal location of this view relative to its `View#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getTranslationX(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_translation_x(
  view : T,
) -> Float {
  let args = m_view_compat__get_translation_x.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_translation_x.invoke_static_f32(args)
  m_view_compat__get_translation_x.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getTranslationY", b"(Landroid/view/View;)F",
  true,
)

///|
/// The vertical location of this view relative to its `View#getTop() top` position.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getTranslationY(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_translation_y(
  view : T,
) -> Float {
  let args = m_view_compat__get_translation_y.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_translation_y.invoke_static_f32(args)
  m_view_compat__get_translation_y.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getTranslationZ", b"(Landroid/view/View;)F",
  true,
)

///|
/// The depth location of this view relative to its `#getElevation(View) elevation`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getTranslationZ(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_translation_z(
  view : T,
) -> Float {
  let args = m_view_compat__get_translation_z.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_translation_z.invoke_static_f32(args)
  m_view_compat__get_translation_z.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_window_insets_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getWindowInsetsController", b"(Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;",
  true,
)

///|
/// Retrieves a `WindowInsetsControllerCompat` of the window this view is attached to.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getWindowInsetsController(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_window_insets_controller(
  view : T,
) -> WindowInsetsControllerCompat? {
  let value = m_view_compat__get_window_insets_controller.invoke_static_obj_obj(
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WindowInsetsControllerCompat::from_jobject(obj))
  }
}

///|
let m_view_compat__get_window_system_ui_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getWindowSystemUiVisibility", b"(Landroid/view/View;)I",
  true,
)

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getWindowSystemUiVisibility(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_window_system_ui_visibility(
  view : T,
) -> Int32 {
  let value = m_view_compat__get_window_system_ui_visibility.invoke_static_i32_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__get_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getX", b"(Landroid/view/View;)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getX(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_x(view : T) -> Float {
  let args = m_view_compat__get_x.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_x.invoke_static_f32(args)
  m_view_compat__get_x.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getY", b"(Landroid/view/View;)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getY(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_y(view : T) -> Float {
  let args = m_view_compat__get_y.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_y.invoke_static_f32(args)
  m_view_compat__get_y.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__get_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"getZ", b"(Landroid/view/View;)F", true,
)

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#getZ(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::get_z(view : T) -> Float {
  let args = m_view_compat__get_z.borrow_args(1)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let value = m_view_compat__get_z.invoke_static_f32(args)
  m_view_compat__get_z.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__has_accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"hasAccessibilityDelegate", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Checks whether provided View has an accessibility delegate attached to it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#hasAccessibilityDelegate(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::has_accessibility_delegate(
  view : T,
) -> Bool {
  let value = m_view_compat__has_accessibility_delegate.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__has_explicit_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"hasExplicitFocusable", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `View#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#hasExplicitFocusable(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::has_explicit_focusable(
  view : T,
) -> Bool {
  let value = m_view_compat__has_explicit_focusable.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__has_nested_scrolling_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"hasNestedScrollingParent", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#hasNestedScrollingParent(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::has_nested_scrolling_parent(
  view : T,
) -> Bool {
  let value = m_view_compat__has_nested_scrolling_parent.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__has_nested_scrolling_parent_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"hasNestedScrollingParent", b"(Landroid/view/View;I)Z",
  true,
)

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#hasNestedScrollingParent(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::has_nested_scrolling_parent_int(
  view : T,
  type_ : Int32,
) -> Bool {
  let args = m_view_compat__has_nested_scrolling_parent_int.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_view_compat__has_nested_scrolling_parent_int.invoke_static_bool(
    args,
  )
  m_view_compat__has_nested_scrolling_parent_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__has_on_click_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"hasOnClickListeners", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns whether the provided view has an attached `View.OnClickListener`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#hasOnClickListeners(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::has_on_click_listeners(
  view : T,
) -> Bool {
  let value = m_view_compat__has_on_click_listeners.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__has_overlapping_rendering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"hasOverlappingRendering", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#hasOverlappingRendering(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::has_overlapping_rendering(
  view : T,
) -> Bool {
  let value = m_view_compat__has_overlapping_rendering.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__has_transient_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"hasTransientState", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#hasTransientState(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::has_transient_state(
  view : T,
) -> Bool {
  let value = m_view_compat__has_transient_state.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_accessibility_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isAccessibilityHeading", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isAccessibilityHeading(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_accessibility_heading(
  view : T,
) -> Bool {
  let value = m_view_compat__is_accessibility_heading.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isAttachedToWindow", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns true if the provided view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_attached_to_window(
  view : T,
) -> Bool {
  let value = m_view_compat__is_attached_to_window.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_focused_by_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isFocusedByDefault", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns whether `view` should receive focus when the focus is restored for the view hierarchy containing it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isFocusedByDefault(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_focused_by_default(
  view : T,
) -> Bool {
  let value = m_view_compat__is_focused_by_default.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isImportantForAccessibility", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isImportantForAccessibility(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_important_for_accessibility(
  view : T,
) -> Bool {
  let value = m_view_compat__is_important_for_accessibility.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_important_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isImportantForAutofill", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isImportantForAutofill(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_important_for_autofill(
  v : T,
) -> Bool {
  let value = m_view_compat__is_important_for_autofill.invoke_static_bool_obj(
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_important_for_content_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isImportantForContentCapture", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isImportantForContentCapture(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_important_for_content_capture(
  v : T,
) -> Bool {
  let value = m_view_compat__is_important_for_content_capture.invoke_static_bool_obj(
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_in_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isInLayout", b"(Landroid/view/View;)Z", true,
)

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_in_layout(view : T) -> Bool {
  let value = m_view_compat__is_in_layout.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_keyboard_navigation_cluster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isKeyboardNavigationCluster", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns whether `view` is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isKeyboardNavigationCluster(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_keyboard_navigation_cluster(
  view : T,
) -> Bool {
  let value = m_view_compat__is_keyboard_navigation_cluster.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_laid_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isLaidOut", b"(Landroid/view/View;)Z", true,
)

///|
/// Returns true if `view` has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isLaidOut(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_laid_out(view : T) -> Bool {
  let value = m_view_compat__is_laid_out.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_layout_direction_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isLayoutDirectionResolved", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns whether layout direction has been resolved.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isLayoutDirectionResolved(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_layout_direction_resolved(
  view : T,
) -> Bool {
  let value = m_view_compat__is_layout_direction_resolved.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isNestedScrollingEnabled", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isNestedScrollingEnabled(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_nested_scrolling_enabled(
  view : T,
) -> Bool {
  let value = m_view_compat__is_nested_scrolling_enabled.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isOpaque", b"(Landroid/view/View;)Z", true,
)

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isOpaque(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_opaque(view : T) -> Bool {
  let value = m_view_compat__is_opaque.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_padding_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isPaddingRelative", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Return if the padding as been set through relative values `View.setPaddingRelative(int, int, int, int)` or thru
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isPaddingRelative(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_padding_relative(
  view : T,
) -> Bool {
  let value = m_view_compat__is_padding_relative.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__is_screen_reader_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"isScreenReaderFocusable", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#isScreenReaderFocusable(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::is_screen_reader_focusable(
  view : T,
) -> Bool {
  let value = m_view_compat__is_screen_reader_focusable.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__jump_drawables_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"jumpDrawablesToCurrentState", b"(Landroid/view/View;)V",
  true,
)

///|
/// On API 11 devices and above, call Drawable.jumpToCurrentState() on all Drawable objects associated with this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#jumpDrawablesToCurrentState(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::jump_drawables_to_current_state(
  view : T,
) -> Unit {
  m_view_compat__jump_drawables_to_current_state.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
let m_view_compat__keyboard_navigation_cluster_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"keyboardNavigationClusterSearch", b"(Landroid/view/View;Landroid/view/View;I)Landroid/view/View;",
  true,
)

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#keyboardNavigationClusterSearch(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ViewCompat::keyboard_navigation_cluster_search(
  view : T0,
  current_cluster : T1?,
  direction : Int32,
) -> @AndroidView.View? {
  let args = m_view_compat__keyboard_navigation_cluster_search.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match current_cluster {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, direction)
  let value = m_view_compat__keyboard_navigation_cluster_search.invoke_static_obj(
    args,
  )
  m_view_compat__keyboard_navigation_cluster_search.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_view_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#ViewCompat()>
pub fn ViewCompat::new() -> ViewCompat {
  let made = m_view_compat__new.invoke_new_0()
  match made {
    Some(obj) => ViewCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_compat__offset_left_and_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"offsetLeftAndRight", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#offsetLeftAndRight(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::offset_left_and_right(
  view : T,
  offset : Int32,
) -> Unit {
  let args = m_view_compat__offset_left_and_right.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  m_view_compat__offset_left_and_right.invoke_static_void(args)
  m_view_compat__offset_left_and_right.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__offset_top_and_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"offsetTopAndBottom", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#offsetTopAndBottom(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::offset_top_and_bottom(
  view : T,
  offset : Int32,
) -> Unit {
  let args = m_view_compat__offset_top_and_bottom.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  m_view_compat__offset_top_and_bottom.invoke_static_void(args)
  m_view_compat__offset_top_and_bottom.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__on_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"onApplyWindowInsets", b"(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;",
  true,
)

///|
/// Called when the view should apply `WindowInsetsCompat` according to its internal policy.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#onApplyWindowInsets(android.view.View,%20androidx.core.view.WindowInsetsCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : IsWindowInsetsCompat] ViewCompat::on_apply_window_insets(
  view : T0,
  insets : T1,
) -> WindowInsetsCompat {
  let args = m_view_compat__on_apply_window_insets.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = insets.as_window_insets_compat().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_compat__on_apply_window_insets.invoke_static_obj(args)
  m_view_compat__on_apply_window_insets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_view_compat__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"onInitializeAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V",
  true,
)

///|
/// Initializes an `AccessibilityEvent` with information about this View which is the event source.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#onInitializeAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidViewAccessibility.IsAccessibilityEvent,
] ViewCompat::on_initialize_accessibility_event(
  v : T0,
  event : T1,
) -> Unit {
  let args = m_view_compat__on_initialize_accessibility_event.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__on_initialize_accessibility_event.invoke_static_void(args)
  m_view_compat__on_initialize_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  true,
)

///|
/// Initializes an `AccessibilityNodeInfoCompat` with information about this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#onInitializeAccessibilityNodeInfo(android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] ViewCompat::on_initialize_accessibility_node_info(
  v : T0,
  info : T1,
) -> Unit {
  let args = m_view_compat__on_initialize_accessibility_node_info.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__on_initialize_accessibility_node_info.invoke_static_void(args)
  m_view_compat__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__on_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"onPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V",
  true,
)

///|
/// Called from `View#dispatchPopulateAccessibilityEvent(AccessibilityEvent)` giving a chance to this View to populate the accessibility event with its text content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#onPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidViewAccessibility.IsAccessibilityEvent,
] ViewCompat::on_populate_accessibility_event(
  v : T0,
  event : T1,
) -> Unit {
  let args = m_view_compat__on_populate_accessibility_event.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__on_populate_accessibility_event.invoke_static_void(args)
  m_view_compat__on_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"performAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z",
  true,
)

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#performAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] ViewCompat::perform_accessibility_action(
  view : T0,
  action : Int32,
  arguments : T2?,
) -> Bool {
  let args = m_view_compat__perform_accessibility_action.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_view_compat__perform_accessibility_action.invoke_static_bool(
    args,
  )
  m_view_compat__perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_compat__perform_haptic_feedback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"performHapticFeedback", b"(Landroid/view/View;I)Z",
  true,
)

///|
/// Perform a haptic feedback to the user for the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#performHapticFeedback(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::perform_haptic_feedback(
  view : T,
  feedback_constant : Int32,
) -> Bool {
  let args = m_view_compat__perform_haptic_feedback.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, feedback_constant)
  let value = m_view_compat__perform_haptic_feedback.invoke_static_bool(args)
  m_view_compat__perform_haptic_feedback.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__perform_haptic_feedback_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"performHapticFeedback", b"(Landroid/view/View;II)Z",
  true,
)

///|
/// Perform a haptic feedback to the user for the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#performHapticFeedback(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::perform_haptic_feedback_int(
  view : T,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  let args = m_view_compat__perform_haptic_feedback_int.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, feedback_constant)
  args.set_i32(2, flags)
  let value = m_view_compat__perform_haptic_feedback_int.invoke_static_bool(
    args,
  )
  m_view_compat__perform_haptic_feedback_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__perform_receive_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"performReceiveContent", b"(Landroid/view/View;Landroidx/core/view/ContentInfoCompat;)Landroidx/core/view/ContentInfoCompat;",
  true,
)

///|
/// Receives the given content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#performReceiveContent(android.view.View,%20androidx.core.view.ContentInfoCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : IsContentInfoCompat] ViewCompat::perform_receive_content(
  view : T0,
  payload : T1,
) -> ContentInfoCompat? {
  let args = m_view_compat__perform_receive_content.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = payload.as_content_info_compat().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_compat__perform_receive_content.invoke_static_obj(args)
  m_view_compat__perform_receive_content.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ContentInfoCompat::from_jobject(obj))
  }
}

///|
let m_view_compat__post_invalidate_on_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"postInvalidateOnAnimation", b"(Landroid/view/View;)V",
  true,
)

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#postInvalidateOnAnimation(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::post_invalidate_on_animation(
  view : T,
) -> Unit {
  m_view_compat__post_invalidate_on_animation.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
let m_view_compat__post_invalidate_on_animation_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"postInvalidateOnAnimation", b"(Landroid/view/View;IIII)V",
  true,
)

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#postInvalidateOnAnimation(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::post_invalidate_on_animation_int_int_int_int(
  view : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view_compat__post_invalidate_on_animation_int_int_int_int.borrow_args(
    5,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_view_compat__post_invalidate_on_animation_int_int_int_int.invoke_static_void(
    args,
  )
  m_view_compat__post_invalidate_on_animation_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__post_on_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"postOnAnimation", b"(Landroid/view/View;Ljava/lang/Runnable;)V",
  true,
)

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#postOnAnimation(android.view.View,%20java.lang.Runnable)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsRunnable] ViewCompat::post_on_animation(
  view : T0,
  action : T1,
) -> Unit {
  let args = m_view_compat__post_on_animation.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_runnable().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__post_on_animation.invoke_static_void(args)
  m_view_compat__post_on_animation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__post_on_animation_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"postOnAnimationDelayed", b"(Landroid/view/View;Ljava/lang/Runnable;J)V",
  true,
)

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#postOnAnimationDelayed(android.view.View,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsRunnable] ViewCompat::post_on_animation_delayed(
  view : T0,
  action : T1,
  delay_millis : Int64,
) -> Unit {
  let args = m_view_compat__post_on_animation_delayed.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, delay_millis)
  m_view_compat__post_on_animation_delayed.invoke_static_void(args)
  m_view_compat__post_on_animation_delayed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__remove_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"removeAccessibilityAction", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Removes an accessibility action that can be performed on a node associated with a view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#removeAccessibilityAction(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::remove_accessibility_action(
  view : T,
  action_id : Int32,
) -> Unit {
  let args = m_view_compat__remove_accessibility_action.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action_id)
  m_view_compat__remove_accessibility_action.invoke_static_void(args)
  m_view_compat__remove_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__remove_on_unhandled_key_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"removeOnUnhandledKeyEventListener", b"(Landroid/view/View;Landroidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat;)V",
  true,
)

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#removeOnUnhandledKeyEventListener(android.view.View,%20androidx.core.view.ViewCompat.OnUnhandledKeyEventListenerCompat)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsViewCompat_OnUnhandledKeyEventListenerCompat,
] ViewCompat::remove_on_unhandled_key_event_listener(
  view : T0,
  listener : T1,
) -> Unit {
  let args = m_view_compat__remove_on_unhandled_key_event_listener.borrow_args(
    2,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_view_compat_on_unhandled_key_event_listener_compat()
    .as_jobject()
  args.set_obj(1, held1)
  m_view_compat__remove_on_unhandled_key_event_listener.invoke_static_void(args)
  m_view_compat__remove_on_unhandled_key_event_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__replace_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"replaceAccessibilityAction", b"(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V",
  true,
)

///|
/// Replaces an action. This can be used to change the default behavior or label of the action specified.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#replaceAccessibilityAction(android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat.AccessibilityActionCompat,%20java.lang.CharSequence,%20androidx.core.view.accessibility.AccessibilityViewCommand)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat_AccessibilityActionCompat,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidxCoreViewAccessibility.IsAccessibilityViewCommand,
] ViewCompat::replace_accessibility_action(
  view : T0,
  replaced_action : T1,
  label : T2,
  command : T3?,
) -> Unit {
  let args = m_view_compat__replace_accessibility_action.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = replaced_action
    .as_accessibility_node_info_compat_accessibility_action_compat()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = match command {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_accessibility_view_command().as_jobject()
  }
  args.set_obj(3, held3)
  m_view_compat__replace_accessibility_action.invoke_static_void(args)
  m_view_compat__replace_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_view_compat__request_apply_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"requestApplyInsets", b"(Landroid/view/View;)V",
  true,
)

///|
/// Ask that a new dispatch of `View.onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#requestApplyInsets(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::request_apply_insets(
  view : T,
) -> Unit {
  m_view_compat__request_apply_insets.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
let m_view_compat__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"requireViewById", b"(Landroid/view/View;I)Landroid/view/View;",
  true,
)

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `View#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching
/// signature: <T:Landroid/view/View;>(Landroid/view/View;I)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#requireViewById(android.view.View,%20int)>
pub fn[W : @AndroidView.IsView] ViewCompat::require_view_by_id(
  view : W,
  id : Int32,
) -> @AndroidView.View {
  let args = m_view_compat__require_view_by_id.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_view_compat__require_view_by_id.invoke_static_obj(args)
  m_view_compat__require_view_by_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_view_compat__resolve_size_and_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"resolveSizeAndState", b"(III)I", true,
)

///|
/// Utility to reconcile a desired size and state, with constraints imposed by a MeasureSpec.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#resolveSizeAndState(int,%20int,%20int)>
pub fn ViewCompat::resolve_size_and_state(
  size : Int32,
  measure_spec : Int32,
  child_measured_state : Int32,
) -> Int32 {
  let args = m_view_compat__resolve_size_and_state.borrow_args(3)
  args.set_i32(0, size)
  args.set_i32(1, measure_spec)
  args.set_i32(2, child_measured_state)
  let value = m_view_compat__resolve_size_and_state.invoke_static_i32(args)
  m_view_compat__resolve_size_and_state.release_args()
  value
}

///|
let m_view_compat__restore_default_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"restoreDefaultFocus", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Gives focus to the default-focus view in the view hierarchy rooted at `view`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#restoreDefaultFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::restore_default_focus(
  view : T,
) -> Bool {
  let value = m_view_compat__restore_default_focus.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_compat__save_attribute_data_for_styleable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"saveAttributeDataForStyleable", b"(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V",
  true,
)

///|
/// Stores debugging information about attributes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#saveAttributeDataForStyleable(android.view.View,%20android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
  T4 : @AndroidContentRes.IsTypedArray,
] ViewCompat::save_attribute_data_for_styleable(
  view : T0,
  context : T1,
  styleable : @JniRuntime.JIntArray,
  attrs : T3?,
  t : T4,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit {
  let args = m_view_compat__save_attribute_data_for_styleable.borrow_args(7)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = styleable.as_jobject()
  args.set_obj(2, held2)
  let held3 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = t.as_typed_array().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, def_style_attr)
  args.set_i32(6, def_style_res)
  m_view_compat__save_attribute_data_for_styleable.invoke_static_void(args)
  m_view_compat__save_attribute_data_for_styleable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_view_compat__set_accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setAccessibilityDelegate", b"(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V",
  true,
)

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityDelegate(android.view.View,%20androidx.core.view.AccessibilityDelegateCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : IsAccessibilityDelegateCompat] ViewCompat::set_accessibility_delegate(
  v : T0,
  delegate : T1?,
) -> Unit {
  let args = m_view_compat__set_accessibility_delegate.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match delegate {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_accessibility_delegate_compat().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_accessibility_delegate.invoke_static_void(args)
  m_view_compat__set_accessibility_delegate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_accessibility_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setAccessibilityHeading", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityHeading(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_accessibility_heading(
  view : T,
  is_heading : Bool,
) -> Unit {
  let args = m_view_compat__set_accessibility_heading.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_heading)
  m_view_compat__set_accessibility_heading.invoke_static_void(args)
  m_view_compat__set_accessibility_heading.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_accessibility_live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setAccessibilityLiveRegion", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityLiveRegion(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_accessibility_live_region(
  view : T,
  mode : Int32,
) -> Unit {
  let args = m_view_compat__set_accessibility_live_region.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  m_view_compat__set_accessibility_live_region.invoke_static_void(args)
  m_view_compat__set_accessibility_live_region.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_accessibility_pane_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setAccessibilityPaneTitle", b"(Landroid/view/View;Ljava/lang/CharSequence;)V",
  true,
)

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityPaneTitle(android.view.View,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.ToCharSequence] ViewCompat::set_accessibility_pane_title(
  view : T0,
  accessibility_pane_title : T1,
) -> Unit {
  let args = m_view_compat__set_accessibility_pane_title.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = accessibility_pane_title.to_char_sequence()
  args.set_obj(1, held1)
  m_view_compat__set_accessibility_pane_title.invoke_static_void(args)
  m_view_compat__set_accessibility_pane_title.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setActivated", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setActivated(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_activated(
  view : T,
  activated : Bool,
) -> Unit {
  let args = m_view_compat__set_activated.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, activated)
  m_view_compat__set_activated.invoke_static_void(args)
  m_view_compat__set_activated.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setAlpha", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the opacity of the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setAlpha(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_alpha(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_alpha.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_alpha.invoke_static_void(args)
  m_view_compat__set_alpha.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_autofill_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setAutofillHints", b"(Landroid/view/View;[Ljava/lang/String;)V",
  true,
)

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setAutofillHints(android.view.View,%20java.lang.String[])>
pub fn[T : @AndroidView.IsView] ViewCompat::set_autofill_hints(
  view : T,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let args = m_view_compat__set_autofill_hints.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match autofill_hints {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_autofill_hints.invoke_static_void(args)
  m_view_compat__set_autofill_hints.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_autofill_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setAutofillId", b"(Landroid/view/View;Landroidx/core/view/autofill/AutofillIdCompat;)V",
  true,
)

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setAutofillId(android.view.View,%20androidx.core.view.autofill.AutofillIdCompat)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidxCoreViewAutofill.IsAutofillIdCompat,
] ViewCompat::set_autofill_id(
  v : T0,
  id : T1?,
) -> Unit {
  let args = m_view_compat__set_autofill_id.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_autofill_id_compat().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_autofill_id.invoke_static_void(args)
  m_view_compat__set_autofill_id.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setBackground", b"(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V",
  true,
)

///|
/// Set the background of the `view` to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setBackground(android.view.View,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphicsDrawable.IsDrawable] ViewCompat::set_background(
  view : T0,
  background : T1?,
) -> Unit {
  let args = m_view_compat__set_background.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match background {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_background.invoke_static_void(args)
  m_view_compat__set_background.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setBackgroundTintList", b"(Landroid/view/View;Landroid/content/res/ColorStateList;)V",
  true,
)

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setBackgroundTintList(android.view.View,%20android.content.res.ColorStateList)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidContentRes.IsColorStateList] ViewCompat::set_background_tint_list(
  view : T0,
  tint_list : T1?,
) -> Unit {
  let args = m_view_compat__set_background_tint_list.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_background_tint_list.invoke_static_void(args)
  m_view_compat__set_background_tint_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setBackgroundTintMode", b"(Landroid/view/View;Landroid/graphics/PorterDuff$Mode;)V",
  true,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(android.view.View, android.content.res.ColorStateList)` to the background drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setBackgroundTintMode(android.view.View,%20android.graphics.PorterDuff.Mode)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsPorterDuff_Mode] ViewCompat::set_background_tint_mode(
  view : T0,
  mode : T1?,
) -> Unit {
  let args = m_view_compat__set_background_tint_mode.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_background_tint_mode.invoke_static_void(args)
  m_view_compat__set_background_tint_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_children_drawing_order_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setChildrenDrawingOrderEnabled", b"(Landroid/view/ViewGroup;Z)V",
  true,
)

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `ViewGroup.getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setChildrenDrawingOrderEnabled(android.view.ViewGroup,%20boolean)>
pub fn[T : @AndroidView.IsViewGroup] ViewCompat::set_children_drawing_order_enabled(
  view_group : T,
  enabled : Bool,
) -> Unit {
  let args = m_view_compat__set_children_drawing_order_enabled.borrow_args(2)
  let held0 = view_group.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_view_compat__set_children_drawing_order_enabled.invoke_static_void(args)
  m_view_compat__set_children_drawing_order_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_clip_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setClipBounds", b"(Landroid/view/View;Landroid/graphics/Rect;)V",
  true,
)

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setClipBounds(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] ViewCompat::set_clip_bounds(
  view : T0,
  clip_bounds : T1?,
) -> Unit {
  let args = m_view_compat__set_clip_bounds.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match clip_bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_clip_bounds.invoke_static_void(args)
  m_view_compat__set_clip_bounds.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_content_capture_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setContentCaptureSession", b"(Landroid/view/View;Landroidx/core/view/contentcapture/ContentCaptureSessionCompat;)V",
  true,
)

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setContentCaptureSession(android.view.View,%20androidx.core.view.contentcapture.ContentCaptureSessionCompat)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidxCoreViewContentcapture.IsContentCaptureSessionCompat,
] ViewCompat::set_content_capture_session(
  v : T0,
  content_capture_session : T1?,
) -> Unit {
  let args = m_view_compat__set_content_capture_session.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match content_capture_session {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_capture_session_compat().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_content_capture_session.invoke_static_void(args)
  m_view_compat__set_content_capture_session.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setElevation", b"(Landroid/view/View;F)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setElevation(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_elevation(
  view : T,
  elevation : Float,
) -> Unit {
  let args = m_view_compat__set_elevation.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, elevation)
  m_view_compat__set_elevation.invoke_static_void(args)
  m_view_compat__set_elevation.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_fits_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setFitsSystemWindows", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `View#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setFitsSystemWindows(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_fits_system_windows(
  view : T,
  fit_system_windows : Bool,
) -> Unit {
  let args = m_view_compat__set_fits_system_windows.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, fit_system_windows)
  m_view_compat__set_fits_system_windows.invoke_static_void(args)
  m_view_compat__set_fits_system_windows.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_focused_by_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setFocusedByDefault", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Sets whether `view` should receive focus when the focus is restored for the view hierarchy containing it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setFocusedByDefault(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_focused_by_default(
  view : T,
  is_focused_by_default : Bool,
) -> Unit {
  let args = m_view_compat__set_focused_by_default.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_focused_by_default)
  m_view_compat__set_focused_by_default.invoke_static_void(args)
  m_view_compat__set_focused_by_default.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_has_transient_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setHasTransientState", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setHasTransientState(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_has_transient_state(
  view : T,
  has_transient_state : Bool,
) -> Unit {
  let args = m_view_compat__set_has_transient_state.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, has_transient_state)
  m_view_compat__set_has_transient_state.invoke_static_void(args)
  m_view_compat__set_has_transient_state.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setImportantForAccessibility", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setImportantForAccessibility(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_important_for_accessibility(
  view : T,
  mode : Int32,
) -> Unit {
  let args = m_view_compat__set_important_for_accessibility.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  m_view_compat__set_important_for_accessibility.invoke_static_void(args)
  m_view_compat__set_important_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_important_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setImportantForAutofill", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setImportantForAutofill(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_important_for_autofill(
  v : T,
  mode : Int32,
) -> Unit {
  let args = m_view_compat__set_important_for_autofill.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  m_view_compat__set_important_for_autofill.invoke_static_void(args)
  m_view_compat__set_important_for_autofill.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_important_for_content_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setImportantForContentCapture", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setImportantForContentCapture(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_important_for_content_capture(
  v : T,
  mode : Int32,
) -> Unit {
  let args = m_view_compat__set_important_for_content_capture.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  m_view_compat__set_important_for_content_capture.invoke_static_void(args)
  m_view_compat__set_important_for_content_capture.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_keyboard_navigation_cluster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setKeyboardNavigationCluster", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Set whether `view` is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setKeyboardNavigationCluster(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_keyboard_navigation_cluster(
  view : T,
  is_cluster : Bool,
) -> Unit {
  let args = m_view_compat__set_keyboard_navigation_cluster.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_cluster)
  m_view_compat__set_keyboard_navigation_cluster.invoke_static_void(args)
  m_view_compat__set_keyboard_navigation_cluster.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_label_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setLabelFor", b"(Landroid/view/View;I)V", true,
)

///|
/// Sets the id of a view for which a given view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setLabelFor(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_label_for(
  view : T,
  labeled_id : Int32,
) -> Unit {
  let args = m_view_compat__set_label_for.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, labeled_id)
  m_view_compat__set_label_for.invoke_static_void(args)
  m_view_compat__set_label_for.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_layer_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setLayerPaint", b"(Landroid/view/View;Landroid/graphics/Paint;)V",
  true,
)

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `View#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setLayerPaint(android.view.View,%20android.graphics.Paint)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsPaint] ViewCompat::set_layer_paint(
  view : T0,
  paint : T1?,
) -> Unit {
  let args = m_view_compat__set_layer_paint.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_layer_paint.invoke_static_void(args)
  m_view_compat__set_layer_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_layer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setLayerType", b"(Landroid/view/View;ILandroid/graphics/Paint;)V",
  true,
)

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setLayerType(android.view.View,%20int,%20android.graphics.Paint)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidGraphics.IsPaint] ViewCompat::set_layer_type(
  view : T0,
  layer_type : Int32,
  paint : T2,
) -> Unit {
  let args = m_view_compat__set_layer_type.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layer_type)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_view_compat__set_layer_type.invoke_static_void(args)
  m_view_compat__set_layer_type.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_compat__set_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setLayoutDirection", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setLayoutDirection(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_layout_direction(
  view : T,
  layout_direction : Int32,
) -> Unit {
  let args = m_view_compat__set_layout_direction.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout_direction)
  m_view_compat__set_layout_direction.invoke_static_void(args)
  m_view_compat__set_layout_direction.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setNestedScrollingEnabled", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setNestedScrollingEnabled(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_nested_scrolling_enabled(
  view : T,
  enabled : Bool,
) -> Unit {
  let args = m_view_compat__set_nested_scrolling_enabled.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_view_compat__set_nested_scrolling_enabled.invoke_static_void(args)
  m_view_compat__set_nested_scrolling_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_next_cluster_forward_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setNextClusterForwardId", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Sets the ID of the next keyboard navigation cluster root view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setNextClusterForwardId(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_next_cluster_forward_id(
  view : T,
  next_cluster_forward_id : Int32,
) -> Unit {
  let args = m_view_compat__set_next_cluster_forward_id.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, next_cluster_forward_id)
  m_view_compat__set_next_cluster_forward_id.invoke_static_void(args)
  m_view_compat__set_next_cluster_forward_id.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_on_apply_window_insets_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setOnApplyWindowInsetsListener", b"(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V",
  true,
)

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setOnApplyWindowInsetsListener(android.view.View,%20androidx.core.view.OnApplyWindowInsetsListener)>
pub fn[T0 : @AndroidView.IsView, T1 : IsOnApplyWindowInsetsListener] ViewCompat::set_on_apply_window_insets_listener(
  view : T0,
  listener : T1?,
) -> Unit {
  let args = m_view_compat__set_on_apply_window_insets_listener.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_on_apply_window_insets_listener().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_on_apply_window_insets_listener.invoke_static_void(args)
  m_view_compat__set_on_apply_window_insets_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_on_receive_content_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setOnReceiveContentListener", b"(Landroid/view/View;[Ljava/lang/String;Landroidx/core/view/OnReceiveContentListener;)V",
  true,
)

///|
/// Sets the listener to be used to handle insertion of content into the given view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setOnReceiveContentListener(android.view.View,%20java.lang.String[],%20androidx.core.view.OnReceiveContentListener)>
pub fn[T0 : @AndroidView.IsView, T2 : IsOnReceiveContentListener] ViewCompat::set_on_receive_content_listener(
  view : T0,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T2?,
) -> Unit {
  let args = m_view_compat__set_on_receive_content_listener.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match mime_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_on_receive_content_listener().as_jobject()
  }
  args.set_obj(2, held2)
  m_view_compat__set_on_receive_content_listener.invoke_static_void(args)
  m_view_compat__set_on_receive_content_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_compat__set_over_scroll_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setOverScrollMode", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setOverScrollMode(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_over_scroll_mode(
  view : T,
  over_scroll_mode : Int32,
) -> Unit {
  let args = m_view_compat__set_over_scroll_mode.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, over_scroll_mode)
  m_view_compat__set_over_scroll_mode.invoke_static_void(args)
  m_view_compat__set_over_scroll_mode.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_padding_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setPaddingRelative", b"(Landroid/view/View;IIII)V",
  true,
)

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setPaddingRelative(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_padding_relative(
  view : T,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view_compat__set_padding_relative.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, top)
  args.set_i32(3, end)
  args.set_i32(4, bottom)
  m_view_compat__set_padding_relative.invoke_static_void(args)
  m_view_compat__set_padding_relative.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setPivotX", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the x location of the point around which the view is `#setRotation(View, float) rotated` and `#setScaleX(View, float) scaled`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setPivotX(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_pivot_x(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_pivot_x.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_pivot_x.invoke_static_void(args)
  m_view_compat__set_pivot_x.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setPivotY", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the y location of the point around which the view is `#setRotation(View, float) rotated` and `#setScaleY(View, float) scaled`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setPivotY(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_pivot_y(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_pivot_y.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_pivot_y.invoke_static_void(args)
  m_view_compat__set_pivot_y.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setPointerIcon", b"(Landroid/view/View;Landroidx/core/view/PointerIconCompat;)V",
  true,
)

///|
/// Set the pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setPointerIcon(android.view.View,%20androidx.core.view.PointerIconCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : IsPointerIconCompat] ViewCompat::set_pointer_icon(
  view : T0,
  pointer_icon : T1?,
) -> Unit {
  let args = m_view_compat__set_pointer_icon.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match pointer_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pointer_icon_compat().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_pointer_icon.invoke_static_void(args)
  m_view_compat__set_pointer_icon.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setRotation", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setRotation(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_rotation(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_rotation.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_rotation.invoke_static_void(args)
  m_view_compat__set_rotation.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setRotationX", b"(Landroid/view/View;F)V",
  true,
)

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setRotationX(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_rotation_x(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_rotation_x.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_rotation_x.invoke_static_void(args)
  m_view_compat__set_rotation_x.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setRotationY", b"(Landroid/view/View;F)V",
  true,
)

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setRotationY(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_rotation_y(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_rotation_y.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_rotation_y.invoke_static_void(args)
  m_view_compat__set_rotation_y.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_save_from_parent_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setSaveFromParentEnabled", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setSaveFromParentEnabled(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_save_from_parent_enabled(
  view : T,
  enabled : Bool,
) -> Unit {
  let args = m_view_compat__set_save_from_parent_enabled.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_view_compat__set_save_from_parent_enabled.invoke_static_void(args)
  m_view_compat__set_save_from_parent_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setScaleX", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setScaleX(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_scale_x(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_scale_x.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_scale_x.invoke_static_void(args)
  m_view_compat__set_scale_x.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setScaleY", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setScaleY(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_scale_y(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_scale_y.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_scale_y.invoke_static_void(args)
  m_view_compat__set_scale_y.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_screen_reader_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setScreenReaderFocusable", b"(Landroid/view/View;Z)V",
  true,
)

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setScreenReaderFocusable(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_screen_reader_focusable(
  view : T,
  screen_reader_focusable : Bool,
) -> Unit {
  let args = m_view_compat__set_screen_reader_focusable.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, screen_reader_focusable)
  m_view_compat__set_screen_reader_focusable.invoke_static_void(args)
  m_view_compat__set_screen_reader_focusable.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_scroll_indicators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setScrollIndicators", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setScrollIndicators(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_scroll_indicators(
  view : T,
  indicators : Int32,
) -> Unit {
  let args = m_view_compat__set_scroll_indicators.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, indicators)
  m_view_compat__set_scroll_indicators.invoke_static_void(args)
  m_view_compat__set_scroll_indicators.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_scroll_indicators_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setScrollIndicators", b"(Landroid/view/View;II)V",
  true,
)

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setScrollIndicators(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_scroll_indicators_int(
  view : T,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  let args = m_view_compat__set_scroll_indicators_int.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, indicators)
  args.set_i32(2, mask)
  m_view_compat__set_scroll_indicators_int.invoke_static_void(args)
  m_view_compat__set_scroll_indicators_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setStateDescription", b"(Landroid/view/View;Ljava/lang/CharSequence;)V",
  true,
)

///|
/// Sets the state description of this node.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setStateDescription(android.view.View,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.ToCharSequence] ViewCompat::set_state_description(
  view : T0,
  state_description : T1,
) -> Unit {
  let args = m_view_compat__set_state_description.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = state_description.to_char_sequence()
  args.set_obj(1, held1)
  m_view_compat__set_state_description.invoke_static_void(args)
  m_view_compat__set_state_description.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_system_gesture_exclusion_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setSystemGestureExclusionRects", b"(Landroid/view/View;Ljava/util/List;)V",
  true,
)

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Landroid/view/View;Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setSystemGestureExclusionRects(android.view.View,%20java.util.List)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaUtil.IsList] ViewCompat::set_system_gesture_exclusion_rects(
  view : T0,
  rects : T1,
) -> Unit {
  let args = m_view_compat__set_system_gesture_exclusion_rects.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = rects.as_list().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__set_system_gesture_exclusion_rects.invoke_static_void(args)
  m_view_compat__set_system_gesture_exclusion_rects.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setTooltipText", b"(Landroid/view/View;Ljava/lang/CharSequence;)V",
  true,
)

///|
/// Sets the tooltip for the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setTooltipText(android.view.View,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.ToCharSequence] ViewCompat::set_tooltip_text(
  view : T0,
  tooltip_text : T1,
) -> Unit {
  let args = m_view_compat__set_tooltip_text.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = tooltip_text.to_char_sequence()
  args.set_obj(1, held1)
  m_view_compat__set_tooltip_text.invoke_static_void(args)
  m_view_compat__set_tooltip_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_transition_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setTransitionName", b"(Landroid/view/View;Ljava/lang/String;)V",
  true,
)

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setTransitionName(android.view.View,%20java.lang.String)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_transition_name(
  view : T,
  transition_name : String?,
) -> Unit {
  let args = m_view_compat__set_transition_name.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, transition_name)
  m_view_compat__set_transition_name.invoke_static_void(args)
  args.drop_locals()
  m_view_compat__set_transition_name.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setTranslationX", b"(Landroid/view/View;F)V",
  true,
)

///|
/// Sets the horizontal location of this view relative to its left position.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setTranslationX(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_translation_x(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_translation_x.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_translation_x.invoke_static_void(args)
  m_view_compat__set_translation_x.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setTranslationY", b"(Landroid/view/View;F)V",
  true,
)

///|
/// Sets the vertical location of this view relative to its top position.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setTranslationY(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_translation_y(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_translation_y.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_translation_y.invoke_static_void(args)
  m_view_compat__set_translation_y.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setTranslationZ", b"(Landroid/view/View;F)V",
  true,
)

///|
/// Sets the depth location of this view relative to its `#getElevation(View) elevation`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setTranslationZ(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_translation_z(
  view : T,
  translation_z : Float,
) -> Unit {
  let args = m_view_compat__set_translation_z.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, translation_z)
  m_view_compat__set_translation_z.invoke_static_void(args)
  m_view_compat__set_translation_z.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_window_insets_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setWindowInsetsAnimationCallback", b"(Landroid/view/View;Landroidx/core/view/WindowInsetsAnimationCompat$Callback;)V",
  true,
)

///|
/// Sets a `WindowInsetsAnimationCompat.Callback` to be notified about animations of windows that cause insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setWindowInsetsAnimationCallback(android.view.View,%20androidx.core.view.WindowInsetsAnimationCompat.Callback)>
pub fn[T0 : @AndroidView.IsView, T1 : IsWindowInsetsAnimationCompat_Callback] ViewCompat::set_window_insets_animation_callback(
  view : T0,
  callback : T1?,
) -> Unit {
  let args = m_view_compat__set_window_insets_animation_callback.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets_animation_compat_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_compat__set_window_insets_animation_callback.invoke_static_void(args)
  m_view_compat__set_window_insets_animation_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__set_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setX", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setX(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_x(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_x.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_x.invoke_static_void(args)
  m_view_compat__set_x.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setY", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setY(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_y(
  view : T,
  value : Float,
) -> Unit {
  let args = m_view_compat__set_y.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_view_compat__set_y.invoke_static_void(args)
  m_view_compat__set_y.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__set_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"setZ", b"(Landroid/view/View;F)V", true,
)

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#setZ(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewCompat::set_z(view : T, z : Float) -> Unit {
  let args = m_view_compat__set_z.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, z)
  m_view_compat__set_z.invoke_static_void(args)
  m_view_compat__set_z.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__start_drag_and_drop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"startDragAndDrop", b"(Landroid/view/View;Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z",
  true,
)

///|
/// Start the drag and drop operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#startDragAndDrop(android.view.View,%20android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsClipData,
  T2 : @AndroidView.IsView_DragShadowBuilder,
  T3 : @JavaLang.IsObject,
] ViewCompat::start_drag_and_drop(
  v : T0,
  data : T1?,
  shadow_builder : T2,
  my_local_state : T3?,
  flags : Int32,
) -> Bool {
  let args = m_view_compat__start_drag_and_drop.borrow_args(5)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_clip_data().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = shadow_builder.as_view_drag_shadow_builder().as_jobject()
  args.set_obj(2, held2)
  let held3 = match my_local_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, flags)
  let value = m_view_compat__start_drag_and_drop.invoke_static_bool(args)
  m_view_compat__start_drag_and_drop.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_view_compat__start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"startNestedScroll", b"(Landroid/view/View;I)Z",
  true,
)

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#startNestedScroll(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::start_nested_scroll(
  view : T,
  axes : Int32,
) -> Bool {
  let args = m_view_compat__start_nested_scroll.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axes)
  let value = m_view_compat__start_nested_scroll.invoke_static_bool(args)
  m_view_compat__start_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"startNestedScroll", b"(Landroid/view/View;II)Z",
  true,
)

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#startNestedScroll(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::start_nested_scroll_int(
  view : T,
  axes : Int32,
  type_ : Int32,
) -> Bool {
  let args = m_view_compat__start_nested_scroll_int.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axes)
  args.set_i32(2, type_)
  let value = m_view_compat__start_nested_scroll_int.invoke_static_bool(args)
  m_view_compat__start_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_compat__stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"stopNestedScroll", b"(Landroid/view/View;)V",
  true,
)

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#stopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewCompat::stop_nested_scroll(
  view : T,
) -> Unit {
  m_view_compat__stop_nested_scroll.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
let m_view_compat__stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"stopNestedScroll", b"(Landroid/view/View;I)V",
  true,
)

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#stopNestedScroll(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewCompat::stop_nested_scroll_int(
  view : T,
  type_ : Int32,
) -> Unit {
  let args = m_view_compat__stop_nested_scroll_int.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  m_view_compat__stop_nested_scroll_int.invoke_static_void(args)
  m_view_compat__stop_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_compat__transform_matrix_to_global : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"transformMatrixToGlobal", b"(Landroid/view/View;Landroid/graphics/Matrix;)V",
  true,
)

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates for the provided view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#transformMatrixToGlobal(android.view.View,%20android.graphics.Matrix)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsMatrix] ViewCompat::transform_matrix_to_global(
  view : T0,
  matrix : T1,
) -> Unit {
  let args = m_view_compat__transform_matrix_to_global.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = matrix.as_matrix().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__transform_matrix_to_global.invoke_static_void(args)
  m_view_compat__transform_matrix_to_global.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_compat__update_drag_shadow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat", b"updateDragShadow", b"(Landroid/view/View;Landroid/view/View$DragShadowBuilder;)V",
  true,
)

///|
/// Update the drag shadow while drag and drop is in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat#updateDragShadow(android.view.View,%20android.view.View.DragShadowBuilder)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView_DragShadowBuilder] ViewCompat::update_drag_shadow(
  v : T0,
  shadow_builder : T1,
) -> Unit {
  let args = m_view_compat__update_drag_shadow.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = shadow_builder.as_view_drag_shadow_builder().as_jobject()
  args.set_obj(1, held1)
  m_view_compat__update_drag_shadow.invoke_static_void(args)
  m_view_compat__update_drag_shadow.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewCompat::cast(obj : T) -> ViewCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
