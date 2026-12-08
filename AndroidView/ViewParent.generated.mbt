///|
/// Defines the responsibilities for a class that will be a parent of a View.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent>
/// java: android.view.ViewParent
pub struct ViewParent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewParent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewParent with fn from_jobject(obj) {
  ViewParent(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewParent with fn static_class_name() {
  Some(b"android/view/ViewParent")
}

///|
pub impl Eq for ViewParent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewParent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewParent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewParent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewParent with Eq::{equal, not_equal}

///|
pub extend ViewParent with Hash::{hash_combine, hash}

///|
pub extend ViewParent with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewParent with fn to_repr(self) {
  @debug.Repr::opaque_("ViewParent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewParent with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewParent {
  fn as_view_parent(Self) -> ViewParent
}

///|
pub impl IsViewParent for ViewParent with fn as_view_parent(self) {
  self
}

///|
pub extend ViewParent with IsViewParent::{as_view_parent}

///|
pub impl @JavaLang.IsObject for ViewParent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewParent with @JavaLang.IsObject::{as_object}

///|
let m_view_parent__bring_child_to_front : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"bringChildToFront", b"(Landroid/view/View;)V", false,
)

///|
/// Change the z order of the child so it's on top of all other children.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#bringChildToFront(android.view.View)>
pub fn[T : IsView] ViewParent::bring_child_to_front(
  self : ViewParent,
  child : T,
) -> Unit {
  m_view_parent__bring_child_to_front.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_parent__can_resolve_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"canResolveLayoutDirection", b"()Z", false,
)

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn ViewParent::can_resolve_layout_direction(self : ViewParent) -> Bool {
  let value = m_view_parent__can_resolve_layout_direction.invoke_bool_0(self.0)
  value
}

///|
let m_view_parent__can_resolve_text_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"canResolveTextAlignment", b"()Z", false,
)

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn ViewParent::can_resolve_text_alignment(self : ViewParent) -> Bool {
  let value = m_view_parent__can_resolve_text_alignment.invoke_bool_0(self.0)
  value
}

///|
let m_view_parent__can_resolve_text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"canResolveTextDirection", b"()Z", false,
)

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn ViewParent::can_resolve_text_direction(self : ViewParent) -> Bool {
  let value = m_view_parent__can_resolve_text_direction.invoke_bool_0(self.0)
  value
}

///|
let m_view_parent__child_drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"childDrawableStateChanged", b"(Landroid/view/View;)V",
  false,
)

///|
/// This method is called on the parent when a child's drawable state has changed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#childDrawableStateChanged(android.view.View)>
pub fn[T : IsView] ViewParent::child_drawable_state_changed(
  self : ViewParent,
  child : T,
) -> Unit {
  m_view_parent__child_drawable_state_changed.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_parent__child_has_transient_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"childHasTransientStateChanged", b"(Landroid/view/View;Z)V",
  false,
)

///|
/// Called when a child view now has or no longer is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : IsView] ViewParent::child_has_transient_state_changed(
  self : ViewParent,
  child : T,
  has_transient_state : Bool,
) -> Unit {
  let args = m_view_parent__child_has_transient_state_changed.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, has_transient_state)
  m_view_parent__child_has_transient_state_changed.invoke_void(self.0, args)
  m_view_parent__child_has_transient_state_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_parent__clear_child_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"clearChildFocus", b"(Landroid/view/View;)V", false,
)

///|
/// Called when a child of this parent is giving up focus
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#clearChildFocus(android.view.View)>
pub fn[T : IsView] ViewParent::clear_child_focus(
  self : ViewParent,
  child : T,
) -> Unit {
  m_view_parent__clear_child_focus.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_parent__create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"createContextMenu", b"(Landroid/view/ContextMenu;)V",
  false,
)

///|
/// Have the parent populate the specified context menu if it has anything to add (and then recurse on its parent).
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#createContextMenu(android.view.ContextMenu)>
pub fn[T : IsContextMenu] ViewParent::create_context_menu(
  self : ViewParent,
  menu : T,
) -> Unit {
  m_view_parent__create_context_menu.invoke_void_obj(
    self.0,
    menu.as_context_menu().as_jobject(),
  )
}

///|
let m_view_parent__find_on_back_invoked_dispatcher_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"findOnBackInvokedDispatcherForChild", b"(Landroid/view/View;Landroid/view/View;)Landroid/window/OnBackInvokedDispatcher;",
  false,
)

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#findOnBackInvokedDispatcherForChild(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewParent::find_on_back_invoked_dispatcher_for_child(
  self : ViewParent,
  child : T0,
  requester : T1,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_view_parent__find_on_back_invoked_dispatcher_for_child.invoke_obj_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    requester.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWindow.OnBackInvokedDispatcher::from_jobject(obj))
  }
}

///|
pub fn ViewParent::find_on_back_invoked_dispatcher_for_child_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view_parent__focus_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"focusSearch", b"(Landroid/view/View;I)Landroid/view/View;",
  false,
)

///|
/// Find the nearest view in the specified direction that wants to take focus
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#focusSearch(android.view.View,%20int)>
pub fn[T : IsView] ViewParent::focus_search(
  self : ViewParent,
  v : T,
  direction : Int32,
) -> View? {
  let args = m_view_parent__focus_search.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view_parent__focus_search.invoke_obj(self.0, args)
  m_view_parent__focus_search.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view_parent__focusable_view_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"focusableViewAvailable", b"(Landroid/view/View;)V",
  false,
)

///|
/// Tells the parent that a new focusable view has become available.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#focusableViewAvailable(android.view.View)>
pub fn[T : IsView] ViewParent::focusable_view_available(
  self : ViewParent,
  v : T,
) -> Unit {
  m_view_parent__focusable_view_available.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_view_parent__get_child_visible_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"getChildVisibleRect", b"(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)Z",
  false,
)

///|
/// Compute the visible part of a rectangular region defined in terms of a child view's coordinates.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getChildVisibleRect(android.view.View,%20android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect, T2 : @AndroidGraphics.IsPoint] ViewParent::get_child_visible_rect(
  self : ViewParent,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  let args = m_view_parent__get_child_visible_rect.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = offset.as_point().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_parent__get_child_visible_rect.invoke_bool(self.0, args)
  m_view_parent__get_child_visible_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_parent__invalidate_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"invalidateChild", b"(Landroid/view/View;Landroid/graphics/Rect;)V",
  false,
)

///|
/// All or part of a child is dirty and needs to be redrawn.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect] ViewParent::invalidate_child(
  self : ViewParent,
  child : T0,
  r : T1,
) -> Unit {
  m_view_parent__invalidate_child.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    r.as_rect().as_jobject(),
  )
}

///|
let m_view_parent__invalidate_child_in_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"invalidateChildInParent", b"([ILandroid/graphics/Rect;)Landroid/view/ViewParent;",
  false,
)

///|
/// All or part of a child is dirty and needs to be redrawn.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ViewParent::invalidate_child_in_parent(
  self : ViewParent,
  location : @JniRuntime.JIntArray,
  r : T,
) -> ViewParent? {
  let value = m_view_parent__invalidate_child_in_parent.invoke_obj_obj_obj(
    self.0,
    location.as_jobject(),
    r.as_rect().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewParent::from_jobject(obj))
  }
}

///|
let m_view_parent__is_layout_direction_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"isLayoutDirectionResolved", b"()Z", false,
)

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn ViewParent::is_layout_direction_resolved(self : ViewParent) -> Bool {
  let value = m_view_parent__is_layout_direction_resolved.invoke_bool_0(self.0)
  value
}

///|
let m_view_parent__is_layout_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"isLayoutRequested", b"()Z", false,
)

///|
/// Indicates whether layout was requested on this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutRequested()>
pub fn ViewParent::is_layout_requested(self : ViewParent) -> Bool {
  let value = m_view_parent__is_layout_requested.invoke_bool_0(self.0)
  value
}

///|
let m_view_parent__is_text_alignment_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"isTextAlignmentResolved", b"()Z", false,
)

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn ViewParent::is_text_alignment_resolved(self : ViewParent) -> Bool {
  let value = m_view_parent__is_text_alignment_resolved.invoke_bool_0(self.0)
  value
}

///|
let m_view_parent__is_text_direction_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"isTextDirectionResolved", b"()Z", false,
)

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn ViewParent::is_text_direction_resolved(self : ViewParent) -> Bool {
  let value = m_view_parent__is_text_direction_resolved.invoke_bool_0(self.0)
  value
}

///|
let m_view_parent__keyboard_navigation_cluster_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"keyboardNavigationClusterSearch", b"(Landroid/view/View;I)Landroid/view/View;",
  false,
)

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : IsView] ViewParent::keyboard_navigation_cluster_search(
  self : ViewParent,
  current_cluster : T,
  direction : Int32,
) -> View? {
  let args = m_view_parent__keyboard_navigation_cluster_search.borrow_args(2)
  let held0 = current_cluster.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view_parent__keyboard_navigation_cluster_search.invoke_obj(
    self.0,
    args,
  )
  m_view_parent__keyboard_navigation_cluster_search.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view_parent__layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"getLayoutDirection", b"()I", false,
)

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn ViewParent::layout_direction(self : ViewParent) -> Int32 {
  let value = m_view_parent__layout_direction.invoke_i32_0(self.0)
  value
}

///|
let m_view_parent__notify_subtree_accessibility_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"notifySubtreeAccessibilityStateChanged", b"(Landroid/view/View;Landroid/view/View;I)V",
  false,
)

///|
/// Notifies a view parent that the accessibility state of one of its descendants has changed and that the structure of the subtree is different.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : IsView, T1 : IsView] ViewParent::notify_subtree_accessibility_state_changed(
  self : ViewParent,
  child : T0,
  source : T1,
  change_type : Int32,
) -> Unit {
  let args = m_view_parent__notify_subtree_accessibility_state_changed.borrow_args(
    3,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = source.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, change_type)
  m_view_parent__notify_subtree_accessibility_state_changed.invoke_void(
    self.0,
    args,
  )
  m_view_parent__notify_subtree_accessibility_state_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_parent__on_descendant_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onDescendantInvalidated", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// The target View has been invalidated, or has had a drawing property changed that requires the hierarchy to re-render.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewParent::on_descendant_invalidated(
  self : ViewParent,
  child : T0,
  target : T1,
) -> Unit {
  m_view_parent__on_descendant_invalidated.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    target.as_view().as_jobject(),
  )
}

///|
let m_view_parent__on_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onNestedFling", b"(Landroid/view/View;FFZ)Z", false,
)

///|
/// Request a fling from a nested scroll.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : IsView] ViewParent::on_nested_fling(
  self : ViewParent,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_view_parent__on_nested_fling.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  args.set_bool(3, consumed)
  let value = m_view_parent__on_nested_fling.invoke_bool(self.0, args)
  m_view_parent__on_nested_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_parent__on_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onNestedPreFling", b"(Landroid/view/View;FF)Z", false,
)

///|
/// React to a nested fling before the target view consumes it.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : IsView] ViewParent::on_nested_pre_fling(
  self : ViewParent,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_view_parent__on_nested_pre_fling.borrow_args(3)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  let value = m_view_parent__on_nested_pre_fling.invoke_bool(self.0, args)
  m_view_parent__on_nested_pre_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_parent__on_nested_pre_perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onNestedPrePerformAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// React to an accessibility action delegated by a target descendant view before the target processes it.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onNestedPrePerformAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : IsView, T2 : @AndroidOs.IsBundle] ViewParent::on_nested_pre_perform_accessibility_action(
  self : ViewParent,
  target : T0,
  action : Int32,
  arguments : T2?,
) -> Bool {
  let args = m_view_parent__on_nested_pre_perform_accessibility_action.borrow_args(
    3,
  )
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_view_parent__on_nested_pre_perform_accessibility_action.invoke_bool(
    self.0,
    args,
  )
  m_view_parent__on_nested_pre_perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_parent__on_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onNestedPreScroll", b"(Landroid/view/View;II[I)V",
  false,
)

///|
/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : IsView] ViewParent::on_nested_pre_scroll(
  self : ViewParent,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_view_parent__on_nested_pre_scroll.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = consumed.as_jobject()
  args.set_obj(3, held3)
  m_view_parent__on_nested_pre_scroll.invoke_void(self.0, args)
  m_view_parent__on_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_view_parent__on_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onNestedScroll", b"(Landroid/view/View;IIII)V", false,
)

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : IsView] ViewParent::on_nested_scroll(
  self : ViewParent,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  let args = m_view_parent__on_nested_scroll.borrow_args(5)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  m_view_parent__on_nested_scroll.invoke_void(self.0, args)
  m_view_parent__on_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_parent__on_nested_scroll_accepted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;I)V",
  false,
)

///|
/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : IsView, T1 : IsView] ViewParent::on_nested_scroll_accepted(
  self : ViewParent,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Unit {
  let args = m_view_parent__on_nested_scroll_accepted.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, nested_scroll_axes)
  m_view_parent__on_nested_scroll_accepted.invoke_void(self.0, args)
  m_view_parent__on_nested_scroll_accepted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_parent__on_start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onStartNestedScroll", b"(Landroid/view/View;Landroid/view/View;I)Z",
  false,
)

///|
/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : IsView, T1 : IsView] ViewParent::on_start_nested_scroll(
  self : ViewParent,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  let args = m_view_parent__on_start_nested_scroll.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, nested_scroll_axes)
  let value = m_view_parent__on_start_nested_scroll.invoke_bool(self.0, args)
  m_view_parent__on_start_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_parent__on_stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"onStopNestedScroll", b"(Landroid/view/View;)V", false,
)

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#onStopNestedScroll(android.view.View)>
pub fn[T : IsView] ViewParent::on_stop_nested_scroll(
  self : ViewParent,
  target : T,
) -> Unit {
  m_view_parent__on_stop_nested_scroll.invoke_void_obj(
    self.0,
    target.as_view().as_jobject(),
  )
}

///|
let m_view_parent__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"getParent", b"()Landroid/view/ViewParent;", false,
)

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn ViewParent::parent(self : ViewParent) -> ViewParent? {
  let value = m_view_parent__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewParent::from_jobject(obj))
  }
}

///|
let m_view_parent__parent_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"getParentForAccessibility", b"()Landroid/view/ViewParent;",
  false,
)

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn ViewParent::parent_for_accessibility(self : ViewParent) -> ViewParent? {
  let value = m_view_parent__parent_for_accessibility.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewParent::from_jobject(obj))
  }
}

///|
let m_view_parent__recompute_view_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"recomputeViewAttributes", b"(Landroid/view/View;)V",
  false,
)

///|
/// Tell view hierarchy that the global view attributes need to be re-evaluated.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#recomputeViewAttributes(android.view.View)>
pub fn[T : IsView] ViewParent::recompute_view_attributes(
  self : ViewParent,
  child : T,
) -> Unit {
  m_view_parent__recompute_view_attributes.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_parent__request_child_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"requestChildFocus", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Called when a child of this parent wants focus
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewParent::request_child_focus(
  self : ViewParent,
  child : T0,
  focused : T1,
) -> Unit {
  m_view_parent__request_child_focus.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    focused.as_view().as_jobject(),
  )
}

///|
let m_view_parent__request_child_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"requestChildRectangleOnScreen", b"(Landroid/view/View;Landroid/graphics/Rect;Z)Z",
  false,
)

///|
/// Called when a child of this group wants a particular rectangle to be positioned onto the screen.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsRect] ViewParent::request_child_rectangle_on_screen(
  self : ViewParent,
  child : T0,
  rectangle : T1,
  immediate : Bool,
) -> Bool {
  let args = m_view_parent__request_child_rectangle_on_screen.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = rectangle.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, immediate)
  let value = m_view_parent__request_child_rectangle_on_screen.invoke_bool(
    self.0,
    args,
  )
  m_view_parent__request_child_rectangle_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_parent__request_disallow_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"requestDisallowInterceptTouchEvent", b"(Z)V", false,
)

///|
/// Called when a child does not want this parent and its ancestors to intercept touch events with `ViewGroup#onInterceptTouchEvent(MotionEvent)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestDisallowInterceptTouchEvent(boolean)>
pub fn ViewParent::request_disallow_intercept_touch_event(
  self : ViewParent,
  disallow_intercept : Bool,
) -> Unit {
  m_view_parent__request_disallow_intercept_touch_event.invoke_void_bool(
    self.0,
    disallow_intercept,
  )
}

///|
let m_view_parent__request_fit_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"requestFitSystemWindows", b"()V", false,
)

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn ViewParent::request_fit_system_windows(self : ViewParent) -> Unit {
  m_view_parent__request_fit_system_windows.invoke_void_0(self.0)
}

///|
let m_view_parent__request_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"requestLayout", b"()V", false,
)

///|
/// Called when something has changed which has invalidated the layout of a child of this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestLayout()>
pub fn ViewParent::request_layout(self : ViewParent) -> Unit {
  m_view_parent__request_layout.invoke_void_0(self.0)
}

///|
let m_view_parent__request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"requestSendAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Called by a child to request from its parent to send an `AccessibilityEvent`.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestSendAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsView] ViewParent::request_send_accessibility_event(
  self : ViewParent,
  child : T,
  event : @JniRuntime.JObject,
) -> Bool {
  let args = m_view_parent__request_send_accessibility_event.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_jobject()
  args.set_obj(1, held1)
  let value = m_view_parent__request_send_accessibility_event.invoke_bool(
    self.0,
    args,
  )
  m_view_parent__request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_parent__request_transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"requestTransparentRegion", b"(Landroid/view/View;)V",
  false,
)

///|
/// Called when a child wants the view hierarchy to gather and report transparent regions to the window compositor.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestTransparentRegion(android.view.View)>
pub fn[T : IsView] ViewParent::request_transparent_region(
  self : ViewParent,
  child : T,
) -> Unit {
  m_view_parent__request_transparent_region.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_view_parent__show_context_menu_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"showContextMenuForChild", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Shows the context menu for the specified view or its ancestors.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#showContextMenuForChild(android.view.View)>
pub fn[T : IsView] ViewParent::show_context_menu_for_child(
  self : ViewParent,
  original_view : T,
) -> Bool {
  let value = m_view_parent__show_context_menu_for_child.invoke_bool_obj(
    self.0,
    original_view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_parent__show_context_menu_for_child_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"showContextMenuForChild", b"(Landroid/view/View;FF)Z",
  false,
)

///|
/// Shows the context menu for the specified view or its ancestors anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : IsView] ViewParent::show_context_menu_for_child_float_float(
  self : ViewParent,
  original_view : T,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_view_parent__show_context_menu_for_child_float_float.borrow_args(
    3,
  )
  let held0 = original_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let value = m_view_parent__show_context_menu_for_child_float_float.invoke_bool(
    self.0,
    args,
  )
  m_view_parent__show_context_menu_for_child_float_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view_parent__start_action_mode_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"startActionModeForChild", b"(Landroid/view/View;Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;",
  false,
)

///|
/// Start an action mode for the specified view with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : IsView, T1 : IsActionMode_Callback] ViewParent::start_action_mode_for_child(
  self : ViewParent,
  original_view : T0,
  callback : T1,
) -> ActionMode? {
  let value = m_view_parent__start_action_mode_for_child.invoke_obj_obj_obj(
    self.0,
    original_view.as_view().as_jobject(),
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
let m_view_parent__start_action_mode_for_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"startActionModeForChild", b"(Landroid/view/View;Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;",
  false,
)

///|
/// Start an action mode of a specific type for the specified view.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : IsView, T1 : IsActionMode_Callback] ViewParent::start_action_mode_for_child_int(
  self : ViewParent,
  original_view : T0,
  callback : T1,
  type_ : Int32,
) -> ActionMode? {
  let args = m_view_parent__start_action_mode_for_child_int.borrow_args(3)
  let held0 = original_view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, type_)
  let value = m_view_parent__start_action_mode_for_child_int.invoke_obj(
    self.0,
    args,
  )
  m_view_parent__start_action_mode_for_child_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
let m_view_parent__text_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"getTextAlignment", b"()I", false,
)

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn ViewParent::text_alignment(self : ViewParent) -> Int32 {
  let value = m_view_parent__text_alignment.invoke_i32_0(self.0)
  value
}

///|
let m_view_parent__text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewParent", b"getTextDirection", b"()I", false,
)

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn ViewParent::text_direction(self : ViewParent) -> Int32 {
  let value = m_view_parent__text_direction.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewParent::cast(obj : T) -> ViewParent? {
  @JniRuntime.cast(obj.as_jobject())
}
