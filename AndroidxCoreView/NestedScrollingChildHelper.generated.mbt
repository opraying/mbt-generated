///|
/// Helper class for implementing nested scrolling child views compatible with Android platform versions earlier than Android 5.0 Lollipop (API 21).
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper>
/// java: androidx.core.view.NestedScrollingChildHelper
pub struct NestedScrollingChildHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NestedScrollingChildHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingChildHelper with fn from_jobject(
  obj,
) {
  NestedScrollingChildHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingChildHelper with fn static_class_name() {
  Some(b"androidx/core/view/NestedScrollingChildHelper")
}

///|
pub impl Eq for NestedScrollingChildHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NestedScrollingChildHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NestedScrollingChildHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NestedScrollingChildHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NestedScrollingChildHelper with Eq::{equal, not_equal}

///|
pub extend NestedScrollingChildHelper with Hash::{hash_combine, hash}

///|
pub extend NestedScrollingChildHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for NestedScrollingChildHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NestedScrollingChildHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NestedScrollingChildHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsNestedScrollingChildHelper {
  fn as_nested_scrolling_child_helper(Self) -> NestedScrollingChildHelper
}

///|
pub impl IsNestedScrollingChildHelper for NestedScrollingChildHelper with fn as_nested_scrolling_child_helper(
  self,
) {
  self
}

///|
pub extend NestedScrollingChildHelper with IsNestedScrollingChildHelper::{
  as_nested_scrolling_child_helper,
}

///|
pub impl @JavaLang.IsObject for NestedScrollingChildHelper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NestedScrollingChildHelper with @JavaLang.IsObject::{as_object}

///|
let m_nested_scrolling_child_helper__dispatch_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"dispatchNestedFling", b"(FFZ)Z",
  false,
)

///|
/// Dispatch a nested fling operation to the current nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#dispatchNestedFling(float,%20float,%20boolean)>
pub fn NestedScrollingChildHelper::dispatch_nested_fling(
  self : NestedScrollingChildHelper,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_nested_scrolling_child_helper__dispatch_nested_fling.borrow_args(
    3,
  )
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  args.set_bool(2, consumed)
  let value = m_nested_scrolling_child_helper__dispatch_nested_fling.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__dispatch_nested_fling.release_args()
  value
}

///|
let m_nested_scrolling_child_helper__dispatch_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"dispatchNestedPreFling", b"(FF)Z",
  false,
)

///|
/// Dispatch a nested pre-fling operation to the current nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#dispatchNestedPreFling(float,%20float)>
pub fn NestedScrollingChildHelper::dispatch_nested_pre_fling(
  self : NestedScrollingChildHelper,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_nested_scrolling_child_helper__dispatch_nested_pre_fling.borrow_args(
    2,
  )
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  let value = m_nested_scrolling_child_helper__dispatch_nested_pre_fling.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__dispatch_nested_pre_fling.release_args()
  value
}

///|
let m_nested_scrolling_child_helper__dispatch_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"dispatchNestedPreScroll", b"(II[I[I)Z",
  false,
)

///|
/// Dispatch one step of a nested pre-scrolling operation to the current nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn NestedScrollingChildHelper::dispatch_nested_pre_scroll(
  self : NestedScrollingChildHelper,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_nested_scrolling_child_helper__dispatch_nested_pre_scroll.borrow_args(
    4,
  )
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
  let value = m_nested_scrolling_child_helper__dispatch_nested_pre_scroll.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__dispatch_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_nested_scrolling_child_helper__dispatch_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"dispatchNestedPreScroll", b"(II[I[II)Z",
  false,
)

///|
/// Dispatch one step of a nested pre-scrolling operation to the current nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#dispatchNestedPreScroll(int,%20int,%20int[],%20int[],%20int)>
pub fn NestedScrollingChildHelper::dispatch_nested_pre_scroll_int(
  self : NestedScrollingChildHelper,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
) -> Bool {
  let args = m_nested_scrolling_child_helper__dispatch_nested_pre_scroll_int.borrow_args(
    5,
  )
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
  let value = m_nested_scrolling_child_helper__dispatch_nested_pre_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__dispatch_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_nested_scrolling_child_helper__dispatch_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"dispatchNestedScroll", b"(IIII[I)Z",
  false,
)

///|
/// Dispatch one step of a nested scrolling operation to the current nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn NestedScrollingChildHelper::dispatch_nested_scroll(
  self : NestedScrollingChildHelper,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_nested_scrolling_child_helper__dispatch_nested_scroll.borrow_args(
    5,
  )
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_nested_scrolling_child_helper__dispatch_nested_scroll.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__dispatch_nested_scroll.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_nested_scrolling_child_helper__dispatch_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"dispatchNestedScroll", b"(IIII[II)Z",
  false,
)

///|
/// Dispatch one step of a nested scrolling operation to the current nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[],%20int)>
pub fn NestedScrollingChildHelper::dispatch_nested_scroll_int(
  self : NestedScrollingChildHelper,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
) -> Bool {
  let args = m_nested_scrolling_child_helper__dispatch_nested_scroll_int.borrow_args(
    6,
  )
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
  let value = m_nested_scrolling_child_helper__dispatch_nested_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__dispatch_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_nested_scrolling_child_helper__dispatch_nested_scroll_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"dispatchNestedScroll", b"(IIII[II[I)V",
  false,
)

///|
/// Dispatch one step of a nested scrolling operation to the current nested scrolling parent.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[],%20int,%20int[])>
pub fn NestedScrollingChildHelper::dispatch_nested_scroll_int_array_int(
  self : NestedScrollingChildHelper,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray?,
) -> Unit {
  let args = m_nested_scrolling_child_helper__dispatch_nested_scroll_int_array_int.borrow_args(
    7,
  )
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
  let held6 = match consumed {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(6, held6)
  m_nested_scrolling_child_helper__dispatch_nested_scroll_int_array_int.invoke_void(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__dispatch_nested_scroll_int_array_int.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
}

///|
let m_nested_scrolling_child_helper__has_nested_scrolling_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"hasNestedScrollingParent",
  b"()Z", false,
)

///|
/// Check if this view has a nested scrolling parent view currently receiving events for a nested scroll in progress with the type of touch.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#hasNestedScrollingParent()>
pub fn NestedScrollingChildHelper::has_nested_scrolling_parent(
  self : NestedScrollingChildHelper,
) -> Bool {
  let value = m_nested_scrolling_child_helper__has_nested_scrolling_parent.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_nested_scrolling_child_helper__has_nested_scrolling_parent_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"hasNestedScrollingParent",
  b"(I)Z", false,
)

///|
/// Check if this view has a nested scrolling parent view currently receiving events for a nested scroll in progress with the given type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#hasNestedScrollingParent(int)>
pub fn NestedScrollingChildHelper::has_nested_scrolling_parent_int(
  self : NestedScrollingChildHelper,
  type_ : Int32,
) -> Bool {
  let value = m_nested_scrolling_child_helper__has_nested_scrolling_parent_int.invoke_bool_i32(
    self.0,
    type_,
  )
  value
}

///|
let m_nested_scrolling_child_helper__is_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"isNestedScrollingEnabled",
  b"()Z", false,
)

///|
/// Check if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#isNestedScrollingEnabled()>
pub fn NestedScrollingChildHelper::is_nested_scrolling_enabled(
  self : NestedScrollingChildHelper,
) -> Bool {
  let value = m_nested_scrolling_child_helper__is_nested_scrolling_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_nested_scrolling_child_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Construct a new helper for a given view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#NestedScrollingChildHelper(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollingChildHelper::new(
  view : T,
) -> NestedScrollingChildHelper {
  let made = m_nested_scrolling_child_helper__new.invoke_new_obj(
    view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => NestedScrollingChildHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NestedScrollingChildHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nested_scrolling_child_helper__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"onDetachedFromWindow", b"()V",
  false,
)

///|
/// View subclasses should always call this method on their NestedScrollingChildHelper when detached from a window.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#onDetachedFromWindow()>
pub fn NestedScrollingChildHelper::on_detached_from_window(
  self : NestedScrollingChildHelper,
) -> Unit {
  m_nested_scrolling_child_helper__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_nested_scrolling_child_helper__on_stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"onStopNestedScroll", b"(Landroid/view/View;)V",
  false,
)

///|
/// Called when a nested scrolling child stops its current nested scroll operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollingChildHelper::on_stop_nested_scroll(
  self : NestedScrollingChildHelper,
  child : T,
) -> Unit {
  m_nested_scrolling_child_helper__on_stop_nested_scroll.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_nested_scrolling_child_helper__set_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"setNestedScrollingEnabled",
  b"(Z)V", false,
)

///|
/// Enable nested scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#setNestedScrollingEnabled(boolean)>
pub fn NestedScrollingChildHelper::set_nested_scrolling_enabled(
  self : NestedScrollingChildHelper,
  enabled : Bool,
) -> Unit {
  m_nested_scrolling_child_helper__set_nested_scrolling_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_nested_scrolling_child_helper__start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"startNestedScroll", b"(I)Z",
  false,
)

///|
/// Start a new nested scroll for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#startNestedScroll(int)>
pub fn NestedScrollingChildHelper::start_nested_scroll(
  self : NestedScrollingChildHelper,
  axes : Int32,
) -> Bool {
  let value = m_nested_scrolling_child_helper__start_nested_scroll.invoke_bool_i32(
    self.0,
    axes,
  )
  value
}

///|
let m_nested_scrolling_child_helper__start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"startNestedScroll", b"(II)Z",
  false,
)

///|
/// Start a new nested scroll for this view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#startNestedScroll(int,%20int)>
pub fn NestedScrollingChildHelper::start_nested_scroll_int(
  self : NestedScrollingChildHelper,
  axes : Int32,
  type_ : Int32,
) -> Bool {
  let args = m_nested_scrolling_child_helper__start_nested_scroll_int.borrow_args(
    2,
  )
  args.set_i32(0, axes)
  args.set_i32(1, type_)
  let value = m_nested_scrolling_child_helper__start_nested_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_nested_scrolling_child_helper__start_nested_scroll_int.release_args()
  value
}

///|
let m_nested_scrolling_child_helper__stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"stopNestedScroll", b"()V",
  false,
)

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#stopNestedScroll()>
pub fn NestedScrollingChildHelper::stop_nested_scroll(
  self : NestedScrollingChildHelper,
) -> Unit {
  m_nested_scrolling_child_helper__stop_nested_scroll.invoke_void_0(self.0)
}

///|
let m_nested_scrolling_child_helper__stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingChildHelper", b"stopNestedScroll", b"(I)V",
  false,
)

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingChildHelper#stopNestedScroll(int)>
pub fn NestedScrollingChildHelper::stop_nested_scroll_int(
  self : NestedScrollingChildHelper,
  type_ : Int32,
) -> Unit {
  m_nested_scrolling_child_helper__stop_nested_scroll_int.invoke_void_i32(
    self.0,
    type_,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NestedScrollingChildHelper::cast(
  obj : T,
) -> NestedScrollingChildHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
