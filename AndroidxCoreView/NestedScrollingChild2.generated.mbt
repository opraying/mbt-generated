/// This interface should be implemented by `View View` subclasses that wish to support dispatching nested scrolling operations to a cooperating parent `android.view.ViewGroup ViewGroup`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild2>
/// java: androidx.core.view.NestedScrollingChild2
pub struct NestedScrollingChild2(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NestedScrollingChild2 with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NestedScrollingChild2 with from_jobject(obj) {
  NestedScrollingChild2(obj)
}

pub impl @JniRuntime.JavaObject for NestedScrollingChild2 with static_class_name() {
  Some(b"androidx/core/view/NestedScrollingChild2")
}

pub impl Eq for NestedScrollingChild2 with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NestedScrollingChild2 with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NestedScrollingChild2 with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NestedScrollingChild2 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NestedScrollingChild2 with Eq::{equal, not_equal}

pub extend NestedScrollingChild2 with Hash::{hash_combine, hash}

pub extend NestedScrollingChild2 with Show::{output, to_string}

pub impl @debug.Debug for NestedScrollingChild2 with to_repr(self) {
  @debug.Repr::opaque_("NestedScrollingChild2", @debug.Repr::literal(self.0.to_string()))
}

pub extend NestedScrollingChild2 with @debug.Debug::{to_repr}

pub(open) trait IsNestedScrollingChild2 {
  as_nested_scrolling_child2(Self) -> NestedScrollingChild2
}

pub impl IsNestedScrollingChild2 for NestedScrollingChild2 with as_nested_scrolling_child2(self) {
  self
}

pub extend NestedScrollingChild2 with IsNestedScrollingChild2::{as_nested_scrolling_child2}

pub impl IsNestedScrollingChild for NestedScrollingChild2 with as_nested_scrolling_child(self) {
  NestedScrollingChild::from_jobject(self.0)
}

pub extend NestedScrollingChild2 with IsNestedScrollingChild::{as_nested_scrolling_child}

pub impl @JavaLang.IsObject for NestedScrollingChild2 with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend NestedScrollingChild2 with @JavaLang.IsObject::{as_object}

let m_nested_scrolling_child2__dispatch_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild2", b"dispatchNestedPreScroll", b"(II[I[II)Z", false)
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild2#dispatchNestedPreScroll(int,%20int,%20int[],%20int[],%20int)>
pub fn NestedScrollingChild2::dispatch_nested_pre_scroll_int(self : NestedScrollingChild2, dx : Int, dy : Int, consumed : @JniRuntime.JIntArray?, offset_in_window : @JniRuntime.JIntArray?, type_ : Int) -> Bool {
  let args = m_nested_scrolling_child2__dispatch_nested_pre_scroll_int.borrow_args(5)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = match consumed {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, type_)
  let value = m_nested_scrolling_child2__dispatch_nested_pre_scroll_int.invoke_bool(self.0, args)
  m_nested_scrolling_child2__dispatch_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

let m_nested_scrolling_child2__dispatch_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild2", b"dispatchNestedScroll", b"(IIII[II)Z", false)
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild2#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[],%20int)>
pub fn NestedScrollingChild2::dispatch_nested_scroll_int(self : NestedScrollingChild2, dx_consumed : Int, dy_consumed : Int, dx_unconsumed : Int, dy_unconsumed : Int, offset_in_window : @JniRuntime.JIntArray?, type_ : Int) -> Bool {
  let args = m_nested_scrolling_child2__dispatch_nested_scroll_int.borrow_args(6)
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, type_)
  let value = m_nested_scrolling_child2__dispatch_nested_scroll_int.invoke_bool(self.0, args)
  m_nested_scrolling_child2__dispatch_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held4)
  value
}

let m_nested_scrolling_child2__has_nested_scrolling_parent_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild2", b"hasNestedScrollingParent", b"(I)Z", false)
/// Returns true if this view has a nested scrolling parent for the given input type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild2#hasNestedScrollingParent(int)>
pub fn NestedScrollingChild2::has_nested_scrolling_parent_int(self : NestedScrollingChild2, type_ : Int) -> Bool {
  let value = m_nested_scrolling_child2__has_nested_scrolling_parent_int.invoke_bool_i32(self.0, type_)
  value
}

let m_nested_scrolling_child2__start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild2", b"startNestedScroll", b"(II)Z", false)
/// Begin a nestable scroll operation along the given axes, for the given input type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild2#startNestedScroll(int,%20int)>
pub fn NestedScrollingChild2::start_nested_scroll_int(self : NestedScrollingChild2, axes : Int, type_ : Int) -> Bool {
  let args = m_nested_scrolling_child2__start_nested_scroll_int.borrow_args(2)
  args.set_i32(0, axes)
  args.set_i32(1, type_)
  let value = m_nested_scrolling_child2__start_nested_scroll_int.invoke_bool(self.0, args)
  m_nested_scrolling_child2__start_nested_scroll_int.release_args()
  value
}

let m_nested_scrolling_child2__stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild2", b"stopNestedScroll", b"(I)V", false)
/// Stop a nested scroll in progress for the given input type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild2#stopNestedScroll(int)>
pub fn NestedScrollingChild2::stop_nested_scroll_int(self : NestedScrollingChild2, type_ : Int) -> Unit {
  m_nested_scrolling_child2__stop_nested_scroll_int.invoke_void_i32(self.0, type_)
}

pub fn[T : @JniRuntime.JavaObject] NestedScrollingChild2::cast(obj : T) -> NestedScrollingChild2? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#setNestedScrollingEnabled(boolean)>
pub fn NestedScrollingChild2::set_nested_scrolling_enabled(self : NestedScrollingChild2, enabled : Bool) -> Unit {
  self.as_nested_scrolling_child().set_nested_scrolling_enabled(enabled)
}

/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#isNestedScrollingEnabled()>
pub fn NestedScrollingChild2::is_nested_scrolling_enabled(self : NestedScrollingChild2) -> Bool {
  self.as_nested_scrolling_child().is_nested_scrolling_enabled()
}

/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#startNestedScroll(int)>
pub fn NestedScrollingChild2::start_nested_scroll(self : NestedScrollingChild2, axes : Int) -> Bool {
  self.as_nested_scrolling_child().start_nested_scroll(axes)
}

/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#stopNestedScroll()>
pub fn NestedScrollingChild2::stop_nested_scroll(self : NestedScrollingChild2) -> Unit {
  self.as_nested_scrolling_child().stop_nested_scroll()
}

/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#hasNestedScrollingParent()>
pub fn NestedScrollingChild2::has_nested_scrolling_parent(self : NestedScrollingChild2) -> Bool {
  self.as_nested_scrolling_child().has_nested_scrolling_parent()
}

/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn NestedScrollingChild2::dispatch_nested_scroll(self : NestedScrollingChild2, dx_consumed : Int, dy_consumed : Int, dx_unconsumed : Int, dy_unconsumed : Int, offset_in_window : @JniRuntime.JIntArray?) -> Bool {
  self.as_nested_scrolling_child().dispatch_nested_scroll(dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window)
}

/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn NestedScrollingChild2::dispatch_nested_pre_scroll(self : NestedScrollingChild2, dx : Int, dy : Int, consumed : @JniRuntime.JIntArray?, offset_in_window : @JniRuntime.JIntArray?) -> Bool {
  self.as_nested_scrolling_child().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedFling(float,%20float,%20boolean)>
pub fn NestedScrollingChild2::dispatch_nested_fling(self : NestedScrollingChild2, velocity_x : Float, velocity_y : Float, consumed : Bool) -> Bool {
  self.as_nested_scrolling_child().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedPreFling(float,%20float)>
pub fn NestedScrollingChild2::dispatch_nested_pre_fling(self : NestedScrollingChild2, velocity_x : Float, velocity_y : Float) -> Bool {
  self.as_nested_scrolling_child().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

