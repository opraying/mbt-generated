///|
/// Helper for accessing features in `ViewParent`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat>
/// java: androidx.core.view.ViewParentCompat
pub struct ViewParentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewParentCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewParentCompat with fn from_jobject(obj) {
  ViewParentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewParentCompat with fn static_class_name() {
  Some(b"androidx/core/view/ViewParentCompat")
}

///|
pub impl Eq for ViewParentCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewParentCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewParentCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewParentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewParentCompat with Eq::{equal, not_equal}

///|
pub extend ViewParentCompat with Hash::{hash_combine, hash}

///|
pub extend ViewParentCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewParentCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewParentCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewParentCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewParentCompat {
  fn as_view_parent_compat(Self) -> ViewParentCompat
}

///|
pub impl IsViewParentCompat for ViewParentCompat with fn as_view_parent_compat(
  self,
) {
  self
}

///|
pub extend ViewParentCompat with IsViewParentCompat::{as_view_parent_compat}

///|
pub impl @JavaLang.IsObject for ViewParentCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewParentCompat with @JavaLang.IsObject::{as_object}

///|
let m_view_parent_compat__notify_subtree_accessibility_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"notifySubtreeAccessibilityStateChanged",
  b"(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;I)V", true,
)

///|
/// Notifies a view parent that the accessibility state of one of its descendants has changed and that the structure of the subtree is different.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#notifySubtreeAccessibilityStateChanged(android.view.ViewParent,%20android.view.View,%20android.view.View,%20int)>
pub fn[
  T0 : @AndroidView.IsViewParent,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] ViewParentCompat::notify_subtree_accessibility_state_changed(
  parent : T0,
  child : T1,
  source : T2,
  change_type : Int32,
) -> Unit {
  let args = m_view_parent_compat__notify_subtree_accessibility_state_changed.borrow_args(
    4,
  )
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = source.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, change_type)
  m_view_parent_compat__notify_subtree_accessibility_state_changed.invoke_static_void(
    args,
  )
  m_view_parent_compat__notify_subtree_accessibility_state_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_parent_compat__on_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedFling", b"(Landroid/view/ViewParent;Landroid/view/View;FFZ)Z",
  true,
)

///|
/// Request a fling from a nested scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedFling(android.view.ViewParent,%20android.view.View,%20float,%20float,%20boolean)>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_nested_fling(
  parent : T0,
  target : T1,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_view_parent_compat__on_nested_fling.borrow_args(5)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, velocity_x)
  args.set_f32(3, velocity_y)
  args.set_bool(4, consumed)
  let value = m_view_parent_compat__on_nested_fling.invoke_static_bool(args)
  m_view_parent_compat__on_nested_fling.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_parent_compat__on_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedPreFling", b"(Landroid/view/ViewParent;Landroid/view/View;FF)Z",
  true,
)

///|
/// React to a nested fling before the target view consumes it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedPreFling(android.view.ViewParent,%20android.view.View,%20float,%20float)>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_nested_pre_fling(
  parent : T0,
  target : T1,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_view_parent_compat__on_nested_pre_fling.borrow_args(4)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, velocity_x)
  args.set_f32(3, velocity_y)
  let value = m_view_parent_compat__on_nested_pre_fling.invoke_static_bool(args)
  m_view_parent_compat__on_nested_pre_fling.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_parent_compat__on_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedPreScroll", b"(Landroid/view/ViewParent;Landroid/view/View;II[I)V",
  true,
)

///|
/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedPreScroll(android.view.ViewParent,%20android.view.View,%20int,%20int,%20int[])>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_nested_pre_scroll(
  parent : T0,
  target : T1,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_view_parent_compat__on_nested_pre_scroll.borrow_args(5)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dx)
  args.set_i32(3, dy)
  let held4 = consumed.as_jobject()
  args.set_obj(4, held4)
  m_view_parent_compat__on_nested_pre_scroll.invoke_static_void(args)
  m_view_parent_compat__on_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
let m_view_parent_compat__on_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedPreScroll", b"(Landroid/view/ViewParent;Landroid/view/View;II[II)V",
  true,
)

///|
/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedPreScroll(android.view.ViewParent,%20android.view.View,%20int,%20int,%20int[],%20int)>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_nested_pre_scroll_int(
  parent : T0,
  target : T1,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
  type_ : Int32,
) -> Unit {
  let args = m_view_parent_compat__on_nested_pre_scroll_int.borrow_args(6)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dx)
  args.set_i32(3, dy)
  let held4 = consumed.as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, type_)
  m_view_parent_compat__on_nested_pre_scroll_int.invoke_static_void(args)
  m_view_parent_compat__on_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
let m_view_parent_compat__on_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedScroll", b"(Landroid/view/ViewParent;Landroid/view/View;IIII)V",
  true,
)

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedScroll(android.view.ViewParent,%20android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_nested_scroll(
  parent : T0,
  target : T1,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  let args = m_view_parent_compat__on_nested_scroll.borrow_args(6)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dx_consumed)
  args.set_i32(3, dy_consumed)
  args.set_i32(4, dx_unconsumed)
  args.set_i32(5, dy_unconsumed)
  m_view_parent_compat__on_nested_scroll.invoke_static_void(args)
  m_view_parent_compat__on_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_parent_compat__on_nested_scroll_accepted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedScrollAccepted", b"(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;I)V",
  true,
)

///|
/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedScrollAccepted(android.view.ViewParent,%20android.view.View,%20android.view.View,%20int)>
pub fn[
  T0 : @AndroidView.IsViewParent,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] ViewParentCompat::on_nested_scroll_accepted(
  parent : T0,
  child : T1,
  target : T2,
  nested_scroll_axes : Int32,
) -> Unit {
  let args = m_view_parent_compat__on_nested_scroll_accepted.borrow_args(4)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, nested_scroll_axes)
  m_view_parent_compat__on_nested_scroll_accepted.invoke_static_void(args)
  m_view_parent_compat__on_nested_scroll_accepted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_parent_compat__on_nested_scroll_accepted_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedScrollAccepted", b"(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;II)V",
  true,
)

///|
/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedScrollAccepted(android.view.ViewParent,%20android.view.View,%20android.view.View,%20int,%20int)>
pub fn[
  T0 : @AndroidView.IsViewParent,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] ViewParentCompat::on_nested_scroll_accepted_int(
  parent : T0,
  child : T1,
  target : T2,
  nested_scroll_axes : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_view_parent_compat__on_nested_scroll_accepted_int.borrow_args(5)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, nested_scroll_axes)
  args.set_i32(4, type_)
  m_view_parent_compat__on_nested_scroll_accepted_int.invoke_static_void(args)
  m_view_parent_compat__on_nested_scroll_accepted_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_parent_compat__on_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedScroll", b"(Landroid/view/ViewParent;Landroid/view/View;IIIII)V",
  true,
)

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedScroll(android.view.ViewParent,%20android.view.View,%20int,%20int,%20int,%20int,%20int)>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_nested_scroll_int(
  parent : T0,
  target : T1,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_view_parent_compat__on_nested_scroll_int.borrow_args(7)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dx_consumed)
  args.set_i32(3, dy_consumed)
  args.set_i32(4, dx_unconsumed)
  args.set_i32(5, dy_unconsumed)
  args.set_i32(6, type_)
  m_view_parent_compat__on_nested_scroll_int.invoke_static_void(args)
  m_view_parent_compat__on_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_parent_compat__on_nested_scroll_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onNestedScroll", b"(Landroid/view/ViewParent;Landroid/view/View;IIIII[I)V",
  true,
)

///|
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onNestedScroll(android.view.ViewParent,%20android.view.View,%20int,%20int,%20int,%20int,%20int,%20int[])>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_nested_scroll_int_array_int(
  parent : T0,
  target : T1,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_view_parent_compat__on_nested_scroll_int_array_int.borrow_args(8)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dx_consumed)
  args.set_i32(3, dy_consumed)
  args.set_i32(4, dx_unconsumed)
  args.set_i32(5, dy_unconsumed)
  args.set_i32(6, type_)
  let held7 = consumed.as_jobject()
  args.set_obj(7, held7)
  m_view_parent_compat__on_nested_scroll_int_array_int.invoke_static_void(args)
  m_view_parent_compat__on_nested_scroll_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
}

///|
let m_view_parent_compat__on_start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onStartNestedScroll", b"(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;I)Z",
  true,
)

///|
/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onStartNestedScroll(android.view.ViewParent,%20android.view.View,%20android.view.View,%20int)>
pub fn[
  T0 : @AndroidView.IsViewParent,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] ViewParentCompat::on_start_nested_scroll(
  parent : T0,
  child : T1,
  target : T2,
  nested_scroll_axes : Int32,
) -> Bool {
  let args = m_view_parent_compat__on_start_nested_scroll.borrow_args(4)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, nested_scroll_axes)
  let value = m_view_parent_compat__on_start_nested_scroll.invoke_static_bool(
    args,
  )
  m_view_parent_compat__on_start_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_parent_compat__on_start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onStartNestedScroll", b"(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;II)Z",
  true,
)

///|
/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onStartNestedScroll(android.view.ViewParent,%20android.view.View,%20android.view.View,%20int,%20int)>
pub fn[
  T0 : @AndroidView.IsViewParent,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] ViewParentCompat::on_start_nested_scroll_int(
  parent : T0,
  child : T1,
  target : T2,
  nested_scroll_axes : Int32,
  type_ : Int32,
) -> Bool {
  let args = m_view_parent_compat__on_start_nested_scroll_int.borrow_args(5)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, nested_scroll_axes)
  args.set_i32(4, type_)
  let value = m_view_parent_compat__on_start_nested_scroll_int.invoke_static_bool(
    args,
  )
  m_view_parent_compat__on_start_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view_parent_compat__on_stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onStopNestedScroll", b"(Landroid/view/ViewParent;Landroid/view/View;)V",
  true,
)

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onStopNestedScroll(android.view.ViewParent,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_stop_nested_scroll(
  parent : T0,
  target : T1,
) -> Unit {
  let args = m_view_parent_compat__on_stop_nested_scroll.borrow_args(2)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_parent_compat__on_stop_nested_scroll.invoke_static_void(args)
  m_view_parent_compat__on_stop_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_parent_compat__on_stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"onStopNestedScroll", b"(Landroid/view/ViewParent;Landroid/view/View;I)V",
  true,
)

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#onStopNestedScroll(android.view.ViewParent,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsViewParent, T1 : @AndroidView.IsView] ViewParentCompat::on_stop_nested_scroll_int(
  parent : T0,
  target : T1,
  type_ : Int32,
) -> Unit {
  let args = m_view_parent_compat__on_stop_nested_scroll_int.borrow_args(3)
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, type_)
  m_view_parent_compat__on_stop_nested_scroll_int.invoke_static_void(args)
  m_view_parent_compat__on_stop_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_parent_compat__request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewParentCompat", b"requestSendAccessibilityEvent", b"(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z",
  true,
)

///|
/// Called by a child to request from its parent to send an `AccessibilityEvent`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewParentCompat#requestSendAccessibilityEvent(android.view.ViewParent,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : @AndroidView.IsViewParent,
  T1 : @AndroidView.IsView,
  T2 : @AndroidViewAccessibility.IsAccessibilityEvent,
] ViewParentCompat::request_send_accessibility_event(
  parent : T0,
  child : T1,
  event : T2,
) -> Bool {
  let args = m_view_parent_compat__request_send_accessibility_event.borrow_args(
    3,
  )
  let held0 = parent.as_view_parent().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_accessibility_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_parent_compat__request_send_accessibility_event.invoke_static_bool(
    args,
  )
  m_view_parent_compat__request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewParentCompat::cast(
  obj : T,
) -> ViewParentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
