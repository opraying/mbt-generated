/// This interface should be implemented by `android.view.View View` subclasses that wish to support dispatching nested scrolling operations to a cooperating parent `android.view.ViewGroup ViewGroup`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild>
/// java: androidx.core.view.NestedScrollingChild
pub struct NestedScrollingChild(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NestedScrollingChild with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NestedScrollingChild with from_jobject(obj) {
  NestedScrollingChild(obj)
}

pub impl @JniRuntime.JavaObject for NestedScrollingChild with static_class_name() {
  Some(b"androidx/core/view/NestedScrollingChild")
}

pub impl Eq for NestedScrollingChild with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NestedScrollingChild with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NestedScrollingChild with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NestedScrollingChild with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NestedScrollingChild with Eq::{equal, not_equal}

pub extend NestedScrollingChild with Hash::{hash_combine, hash}

pub extend NestedScrollingChild with Show::{output, to_string}

pub impl @debug.Debug for NestedScrollingChild with to_repr(self) {
  @debug.Repr::opaque_("NestedScrollingChild", @debug.Repr::literal(self.0.to_string()))
}

pub extend NestedScrollingChild with @debug.Debug::{to_repr}

pub(open) trait IsNestedScrollingChild {
  as_nested_scrolling_child(Self) -> NestedScrollingChild
}

pub impl IsNestedScrollingChild for NestedScrollingChild with as_nested_scrolling_child(self) {
  self
}

pub extend NestedScrollingChild with IsNestedScrollingChild::{as_nested_scrolling_child}

pub impl @JavaLang.IsObject for NestedScrollingChild with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend NestedScrollingChild with @JavaLang.IsObject::{as_object}

let m_nested_scrolling_child__dispatch_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"dispatchNestedFling", b"(FFZ)Z", false)
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedFling(float,%20float,%20boolean)>
pub fn NestedScrollingChild::dispatch_nested_fling(self : NestedScrollingChild, velocity_x : Float, velocity_y : Float, consumed : Bool) -> Bool {
  let args = m_nested_scrolling_child__dispatch_nested_fling.borrow_args(3)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  args.set_bool(2, consumed)
  let value = m_nested_scrolling_child__dispatch_nested_fling.invoke_bool(self.0, args)
  m_nested_scrolling_child__dispatch_nested_fling.release_args()
  value
}

let m_nested_scrolling_child__dispatch_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"dispatchNestedPreFling", b"(FF)Z", false)
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedPreFling(float,%20float)>
pub fn NestedScrollingChild::dispatch_nested_pre_fling(self : NestedScrollingChild, velocity_x : Float, velocity_y : Float) -> Bool {
  let args = m_nested_scrolling_child__dispatch_nested_pre_fling.borrow_args(2)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  let value = m_nested_scrolling_child__dispatch_nested_pre_fling.invoke_bool(self.0, args)
  m_nested_scrolling_child__dispatch_nested_pre_fling.release_args()
  value
}

let m_nested_scrolling_child__dispatch_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"dispatchNestedPreScroll", b"(II[I[I)Z", false)
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn NestedScrollingChild::dispatch_nested_pre_scroll(self : NestedScrollingChild, dx : Int, dy : Int, consumed : @JniRuntime.JIntArray?, offset_in_window : @JniRuntime.JIntArray?) -> Bool {
  let args = m_nested_scrolling_child__dispatch_nested_pre_scroll.borrow_args(4)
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
  let value = m_nested_scrolling_child__dispatch_nested_pre_scroll.invoke_bool(self.0, args)
  m_nested_scrolling_child__dispatch_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

let m_nested_scrolling_child__dispatch_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"dispatchNestedScroll", b"(IIII[I)Z", false)
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn NestedScrollingChild::dispatch_nested_scroll(self : NestedScrollingChild, dx_consumed : Int, dy_consumed : Int, dx_unconsumed : Int, dy_unconsumed : Int, offset_in_window : @JniRuntime.JIntArray?) -> Bool {
  let args = m_nested_scrolling_child__dispatch_nested_scroll.borrow_args(5)
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_nested_scrolling_child__dispatch_nested_scroll.invoke_bool(self.0, args)
  m_nested_scrolling_child__dispatch_nested_scroll.release_args()
  @JniRuntime.keepalive(held4)
  value
}

let m_nested_scrolling_child__has_nested_scrolling_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"hasNestedScrollingParent", b"()Z", false)
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#hasNestedScrollingParent()>
pub fn NestedScrollingChild::has_nested_scrolling_parent(self : NestedScrollingChild) -> Bool {
  let value = m_nested_scrolling_child__has_nested_scrolling_parent.invoke_bool_0(self.0)
  value
}

let m_nested_scrolling_child__is_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"isNestedScrollingEnabled", b"()Z", false)
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#isNestedScrollingEnabled()>
pub fn NestedScrollingChild::is_nested_scrolling_enabled(self : NestedScrollingChild) -> Bool {
  let value = m_nested_scrolling_child__is_nested_scrolling_enabled.invoke_bool_0(self.0)
  value
}

let m_nested_scrolling_child__set_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"setNestedScrollingEnabled", b"(Z)V", false)
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#setNestedScrollingEnabled(boolean)>
pub fn NestedScrollingChild::set_nested_scrolling_enabled(self : NestedScrollingChild, enabled : Bool) -> Unit {
  m_nested_scrolling_child__set_nested_scrolling_enabled.invoke_void_bool(self.0, enabled)
}

let m_nested_scrolling_child__start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"startNestedScroll", b"(I)Z", false)
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#startNestedScroll(int)>
pub fn NestedScrollingChild::start_nested_scroll(self : NestedScrollingChild, axes : Int) -> Bool {
  let value = m_nested_scrolling_child__start_nested_scroll.invoke_bool_i32(self.0, axes)
  value
}

let m_nested_scrolling_child__stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/NestedScrollingChild", b"stopNestedScroll", b"()V", false)
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChild#stopNestedScroll()>
pub fn NestedScrollingChild::stop_nested_scroll(self : NestedScrollingChild) -> Unit {
  m_nested_scrolling_child__stop_nested_scroll.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] NestedScrollingChild::cast(obj : T) -> NestedScrollingChild? {
  @JniRuntime.cast(obj.as_jobject())
}

