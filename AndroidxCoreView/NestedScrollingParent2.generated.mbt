/// This interface should be implemented by `android.view.ViewGroup ViewGroup` subclasses that wish to support scrolling operations delegated by a nested child view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2>
/// java: androidx.core.view.NestedScrollingParent2
pub struct NestedScrollingParent2(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NestedScrollingParent2 with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NestedScrollingParent2 with from_jobject(obj) {
  NestedScrollingParent2(obj)
}

pub impl @JniRuntime.JavaObject for NestedScrollingParent2 with static_class_name() {
  Some(b"androidx/core/view/NestedScrollingParent2")
}

pub impl Eq for NestedScrollingParent2 with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NestedScrollingParent2 with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NestedScrollingParent2 with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NestedScrollingParent2 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NestedScrollingParent2 with Eq::{equal, not_equal}

pub extend NestedScrollingParent2 with Hash::{hash_combine, hash}

pub extend NestedScrollingParent2 with Show::{output, to_string}

pub impl @debug.Debug for NestedScrollingParent2 with to_repr(self) {
  @debug.Repr::opaque_("NestedScrollingParent2", @debug.Repr::literal(self.0.to_string()))
}

pub extend NestedScrollingParent2 with @debug.Debug::{to_repr}

pub(open) trait IsNestedScrollingParent2 {
  as_nested_scrolling_parent2(Self) -> NestedScrollingParent2
}

pub impl IsNestedScrollingParent2 for NestedScrollingParent2 with as_nested_scrolling_parent2(self) {
  self
}

pub extend NestedScrollingParent2 with IsNestedScrollingParent2::{as_nested_scrolling_parent2}

pub impl IsNestedScrollingParent for NestedScrollingParent2 with as_nested_scrolling_parent(self) {
  NestedScrollingParent::from_jobject(self.0)
}

pub extend NestedScrollingParent2 with IsNestedScrollingParent::{as_nested_scrolling_parent}

pub impl @JavaLang.IsObject for NestedScrollingParent2 with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend NestedScrollingParent2 with @JavaLang.IsObject::{as_object}

let m_nested_scrolling_parent2__on_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingParent2", b"onNestedPreScroll", b"(Landroid/view/View;II[II)V", false)
/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onNestedPreScroll(android.view.View,%20int,%20int,%20int[],%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_nested_pre_scroll_int(self : NestedScrollingParent2, target : T, dx : Int, dy : Int, consumed : @JniRuntime.JIntArray, type_ : Int) -> Unit {
  let args = m_nested_scrolling_parent2__on_nested_pre_scroll_int.borrow_args(5)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = consumed.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, type_)
  m_nested_scrolling_parent2__on_nested_pre_scroll_int.invoke_void(self.0, args)
  m_nested_scrolling_parent2__on_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

let m_nested_scrolling_parent2__on_nested_scroll_accepted_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingParent2", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;II)V", false)
/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent2::on_nested_scroll_accepted_int(self : NestedScrollingParent2, child : T0, target : T1, axes : Int, type_ : Int) -> Unit {
  let args = m_nested_scrolling_parent2__on_nested_scroll_accepted_int.borrow_args(4)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  args.set_i32(3, type_)
  m_nested_scrolling_parent2__on_nested_scroll_accepted_int.invoke_void(self.0, args)
  m_nested_scrolling_parent2__on_nested_scroll_accepted_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_nested_scrolling_parent2__on_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingParent2", b"onNestedScroll", b"(Landroid/view/View;IIIII)V", false)
/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_nested_scroll_int(self : NestedScrollingParent2, target : T, dx_consumed : Int, dy_consumed : Int, dx_unconsumed : Int, dy_unconsumed : Int, type_ : Int) -> Unit {
  let args = m_nested_scrolling_parent2__on_nested_scroll_int.borrow_args(6)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  args.set_i32(5, type_)
  m_nested_scrolling_parent2__on_nested_scroll_int.invoke_void(self.0, args)
  m_nested_scrolling_parent2__on_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_nested_scrolling_parent2__on_start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingParent2", b"onStartNestedScroll", b"(Landroid/view/View;Landroid/view/View;II)Z", false)
/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onStartNestedScroll(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent2::on_start_nested_scroll_int(self : NestedScrollingParent2, child : T0, target : T1, axes : Int, type_ : Int) -> Bool {
  let args = m_nested_scrolling_parent2__on_start_nested_scroll_int.borrow_args(4)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  args.set_i32(3, type_)
  let value = m_nested_scrolling_parent2__on_start_nested_scroll_int.invoke_bool(self.0, args)
  m_nested_scrolling_parent2__on_start_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_nested_scrolling_parent2__on_stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingParent2", b"onStopNestedScroll", b"(Landroid/view/View;I)V", false)
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent2#onStopNestedScroll(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_stop_nested_scroll_int(self : NestedScrollingParent2, target : T, type_ : Int) -> Unit {
  let args = m_nested_scrolling_parent2__on_stop_nested_scroll_int.borrow_args(2)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  m_nested_scrolling_parent2__on_stop_nested_scroll_int.invoke_void(self.0, args)
  m_nested_scrolling_parent2__on_stop_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] NestedScrollingParent2::cast(obj : T) -> NestedScrollingParent2? {
  @JniRuntime.cast(obj.as_jobject())
}

/// React to a descendant view initiating a nestable scroll operation, claiming the nested scroll operation if appropriate.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent2::on_start_nested_scroll(self : NestedScrollingParent2, child : T0, target : T1, axes : Int) -> Bool {
  self.as_nested_scrolling_parent().on_start_nested_scroll(child, target, axes)
}

/// React to the successful claiming of a nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParent2::on_nested_scroll_accepted(self : NestedScrollingParent2, child : T0, target : T1, axes : Int) -> Unit {
  self.as_nested_scrolling_parent().on_nested_scroll_accepted(child, target, axes)
}

/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_stop_nested_scroll(self : NestedScrollingParent2, target : T) -> Unit {
  self.as_nested_scrolling_parent().on_stop_nested_scroll(target)
}

/// React to a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_nested_scroll(self : NestedScrollingParent2, target : T, dx_consumed : Int, dy_consumed : Int, dx_unconsumed : Int, dy_unconsumed : Int) -> Unit {
  self.as_nested_scrolling_parent().on_nested_scroll(target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed)
}

/// React to a nested scroll in progress before the target view consumes a portion of the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_nested_pre_scroll(self : NestedScrollingParent2, target : T, dx : Int, dy : Int, consumed : @JniRuntime.JIntArray) -> Unit {
  self.as_nested_scrolling_parent().on_nested_pre_scroll(target, dx, dy, consumed)
}

/// Request a fling from a nested scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_nested_fling(self : NestedScrollingParent2, target : T, velocity_x : Float, velocity_y : Float, consumed : Bool) -> Bool {
  self.as_nested_scrolling_parent().on_nested_fling(target, velocity_x, velocity_y, consumed)
}

/// React to a nested fling before the target view consumes it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] NestedScrollingParent2::on_nested_pre_fling(self : NestedScrollingParent2, target : T, velocity_x : Float, velocity_y : Float) -> Bool {
  self.as_nested_scrolling_parent().on_nested_pre_fling(target, velocity_x, velocity_y)
}

/// Return the current axes of nested scrolling for this NestedScrollingParent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParent#getNestedScrollAxes()>
pub fn NestedScrollingParent2::nested_scroll_axes(self : NestedScrollingParent2) -> Int {
  self.as_nested_scrolling_parent().nested_scroll_axes()
}

