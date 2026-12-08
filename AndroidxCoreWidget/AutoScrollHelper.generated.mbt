///|
/// AutoScrollHelper is a utility class for adding automatic edge-triggered scrolling to Views.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper>
/// java: androidx.core.widget.AutoScrollHelper
pub struct AutoScrollHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutoScrollHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutoScrollHelper with fn from_jobject(obj) {
  AutoScrollHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutoScrollHelper with fn static_class_name() {
  Some(b"androidx/core/widget/AutoScrollHelper")
}

///|
pub impl Eq for AutoScrollHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutoScrollHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutoScrollHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutoScrollHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutoScrollHelper with Eq::{equal, not_equal}

///|
pub extend AutoScrollHelper with Hash::{hash_combine, hash}

///|
pub extend AutoScrollHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for AutoScrollHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutoScrollHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutoScrollHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutoScrollHelper {
  fn as_auto_scroll_helper(Self) -> AutoScrollHelper
}

///|
pub impl IsAutoScrollHelper for AutoScrollHelper with fn as_auto_scroll_helper(
  self,
) {
  self
}

///|
pub extend AutoScrollHelper with IsAutoScrollHelper::{as_auto_scroll_helper}

///|
pub impl @AndroidView.IsView_OnTouchListener for AutoScrollHelper with fn as_view_on_touch_listener(
  self,
) {
  @AndroidView.View_OnTouchListener::from_jobject(self.0)
}

///|
pub extend AutoScrollHelper with @AndroidView.IsView_OnTouchListener::{
  as_view_on_touch_listener,
}

///|
pub impl @JavaLang.IsObject for AutoScrollHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutoScrollHelper with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#EDGE_TYPE_INSIDE>
pub const AutoScrollHelper_EDGE_TYPE_INSIDE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#EDGE_TYPE_INSIDE_EXTEND>
pub const AutoScrollHelper_EDGE_TYPE_INSIDE_EXTEND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#EDGE_TYPE_OUTSIDE>
pub const AutoScrollHelper_EDGE_TYPE_OUTSIDE : Int32 = 2

///|
let f_auto_scroll_helper__no_max : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"NO_MAX", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#NO_MAX>
pub fn AutoScrollHelper::get_no_max() -> Float {
  f_auto_scroll_helper__no_max.get_static_f32()
}

///|
let f_auto_scroll_helper__no_min : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"NO_MIN", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#NO_MIN>
pub fn AutoScrollHelper::get_no_min() -> Float {
  f_auto_scroll_helper__no_min.get_static_f32()
}

///|
let f_auto_scroll_helper__relative_unspecified : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"RELATIVE_UNSPECIFIED", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#RELATIVE_UNSPECIFIED>
pub fn AutoScrollHelper::get_relative_unspecified() -> Float {
  f_auto_scroll_helper__relative_unspecified.get_static_f32()
}

///|
let m_auto_scroll_helper__can_target_scroll_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"canTargetScrollHorizontally", b"(I)Z",
  false,
)

///|
/// Override this method to return whether the target view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#canTargetScrollHorizontally(int)>
pub fn AutoScrollHelper::can_target_scroll_horizontally(
  self : AutoScrollHelper,
  direction : Int32,
) -> Bool {
  let value = m_auto_scroll_helper__can_target_scroll_horizontally.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
let m_auto_scroll_helper__can_target_scroll_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"canTargetScrollVertically", b"(I)Z",
  false,
)

///|
/// Override this method to return whether the target view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#canTargetScrollVertically(int)>
pub fn AutoScrollHelper::can_target_scroll_vertically(
  self : AutoScrollHelper,
  direction : Int32,
) -> Bool {
  let value = m_auto_scroll_helper__can_target_scroll_vertically.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
let m_auto_scroll_helper__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#isEnabled()>
pub fn AutoScrollHelper::is_enabled(self : AutoScrollHelper) -> Bool {
  let value = m_auto_scroll_helper__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_auto_scroll_helper__is_exclusive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"isExclusive", b"()Z", false,
)

///|
/// Indicates whether the scroll helper handles touch events exclusively during scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#isExclusive()>
pub fn AutoScrollHelper::is_exclusive(self : AutoScrollHelper) -> Bool {
  let value = m_auto_scroll_helper__is_exclusive.invoke_bool_0(self.0)
  value
}

///|
let m_auto_scroll_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Creates a new helper for scrolling the specified target view.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#AutoScrollHelper(android.view.View)>
pub fn[T : @AndroidView.IsView] AutoScrollHelper::new(
  target : T,
) -> AutoScrollHelper {
  let made = m_auto_scroll_helper__new.invoke_new_obj(
    target.as_view().as_jobject(),
  )
  match made {
    Some(obj) => AutoScrollHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_auto_scroll_helper__on_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"onTouch", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Handles touch events by activating automatic scrolling, adjusting scroll velocity, or stopping.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#onTouch(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsMotionEvent] AutoScrollHelper::on_touch(
  self : AutoScrollHelper,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_auto_scroll_helper__on_touch.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_auto_scroll_helper__on_touch.invoke_bool(self.0, args)
  m_auto_scroll_helper__on_touch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_auto_scroll_helper__scroll_target_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"scrollTargetBy", b"(II)V", false,
)

///|
/// Override this method to scroll the target view by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#scrollTargetBy(int,%20int)>
pub fn AutoScrollHelper::scroll_target_by(
  self : AutoScrollHelper,
  delta_x : Int32,
  delta_y : Int32,
) -> Unit {
  m_auto_scroll_helper__scroll_target_by.invoke_void_i32_i32(
    self.0,
    delta_x,
    delta_y,
  )
}

///|
let m_auto_scroll_helper__set_activation_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setActivationDelay", b"(I)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the delay after entering an activation edge before activation of auto-scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setActivationDelay(int)>
pub fn AutoScrollHelper::set_activation_delay(
  self : AutoScrollHelper,
  delay_millis : Int32,
) -> AutoScrollHelper {
  let value = m_auto_scroll_helper__set_activation_delay.invoke_obj_i32(
    self.0,
    delay_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_edge_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setEdgeType", b"(I)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the activation edge type, one of: `#EDGE_TYPE_INSIDE` for edges that respond to touches inside the bounds of the host view.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setEdgeType(int)>
pub fn AutoScrollHelper::set_edge_type(
  self : AutoScrollHelper,
  type_ : Int32,
) -> AutoScrollHelper {
  let value = m_auto_scroll_helper__set_edge_type.invoke_obj_i32(self.0, type_)
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setEnabled", b"(Z)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets whether the scroll helper is enabled and should respond to touch events.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setEnabled(boolean)>
pub fn AutoScrollHelper::set_enabled(
  self : AutoScrollHelper,
  enabled : Bool,
) -> AutoScrollHelper? {
  let args = m_auto_scroll_helper__set_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_auto_scroll_helper__set_enabled.invoke_obj(self.0, args)
  m_auto_scroll_helper__set_enabled.release_args()
  match value {
    None => None
    Some(obj) => Some(AutoScrollHelper::from_jobject(obj))
  }
}

///|
let m_auto_scroll_helper__set_exclusive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setExclusive", b"(Z)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Enables or disables exclusive handling of touch events during scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setExclusive(boolean)>
pub fn AutoScrollHelper::set_exclusive(
  self : AutoScrollHelper,
  exclusive : Bool,
) -> AutoScrollHelper? {
  let args = m_auto_scroll_helper__set_exclusive.borrow_args(1)
  args.set_bool(0, exclusive)
  let value = m_auto_scroll_helper__set_exclusive.invoke_obj(self.0, args)
  m_auto_scroll_helper__set_exclusive.release_args()
  match value {
    None => None
    Some(obj) => Some(AutoScrollHelper::from_jobject(obj))
  }
}

///|
let m_auto_scroll_helper__set_maximum_edges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setMaximumEdges", b"(FF)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the absolute maximum edge size.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setMaximumEdges(float,%20float)>
pub fn AutoScrollHelper::set_maximum_edges(
  self : AutoScrollHelper,
  horizontal_max : Float,
  vertical_max : Float,
) -> AutoScrollHelper {
  let args = m_auto_scroll_helper__set_maximum_edges.borrow_args(2)
  args.set_f32(0, horizontal_max)
  args.set_f32(1, vertical_max)
  let value = m_auto_scroll_helper__set_maximum_edges.invoke_obj(self.0, args)
  m_auto_scroll_helper__set_maximum_edges.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_maximum_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setMaximumVelocity", b"(FF)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the absolute maximum scrolling velocity.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setMaximumVelocity(float,%20float)>
pub fn AutoScrollHelper::set_maximum_velocity(
  self : AutoScrollHelper,
  horizontal_max : Float,
  vertical_max : Float,
) -> AutoScrollHelper {
  let args = m_auto_scroll_helper__set_maximum_velocity.borrow_args(2)
  args.set_f32(0, horizontal_max)
  args.set_f32(1, vertical_max)
  let value = m_auto_scroll_helper__set_maximum_velocity.invoke_obj(
    self.0,
    args,
  )
  m_auto_scroll_helper__set_maximum_velocity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_minimum_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setMinimumVelocity", b"(FF)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the absolute minimum scrolling velocity.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setMinimumVelocity(float,%20float)>
pub fn AutoScrollHelper::set_minimum_velocity(
  self : AutoScrollHelper,
  horizontal_min : Float,
  vertical_min : Float,
) -> AutoScrollHelper {
  let args = m_auto_scroll_helper__set_minimum_velocity.borrow_args(2)
  args.set_f32(0, horizontal_min)
  args.set_f32(1, vertical_min)
  let value = m_auto_scroll_helper__set_minimum_velocity.invoke_obj(
    self.0,
    args,
  )
  m_auto_scroll_helper__set_minimum_velocity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_ramp_down_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setRampDownDuration", b"(I)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the amount of time after de-activation of auto-scrolling that is takes to slow to a stop.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRampDownDuration(int)>
pub fn AutoScrollHelper::set_ramp_down_duration(
  self : AutoScrollHelper,
  duration_millis : Int32,
) -> AutoScrollHelper {
  let value = m_auto_scroll_helper__set_ramp_down_duration.invoke_obj_i32(
    self.0,
    duration_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_ramp_up_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setRampUpDuration", b"(I)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the amount of time after activation of auto-scrolling that is takes to reach target velocity for the current touch position.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRampUpDuration(int)>
pub fn AutoScrollHelper::set_ramp_up_duration(
  self : AutoScrollHelper,
  duration_millis : Int32,
) -> AutoScrollHelper {
  let value = m_auto_scroll_helper__set_ramp_up_duration.invoke_obj_i32(
    self.0,
    duration_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_relative_edges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setRelativeEdges", b"(FF)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the activation edge size relative to the host view's dimensions.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRelativeEdges(float,%20float)>
pub fn AutoScrollHelper::set_relative_edges(
  self : AutoScrollHelper,
  horizontal : Float,
  vertical : Float,
) -> AutoScrollHelper {
  let args = m_auto_scroll_helper__set_relative_edges.borrow_args(2)
  args.set_f32(0, horizontal)
  args.set_f32(1, vertical)
  let value = m_auto_scroll_helper__set_relative_edges.invoke_obj(self.0, args)
  m_auto_scroll_helper__set_relative_edges.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
let m_auto_scroll_helper__set_relative_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoScrollHelper", b"setRelativeVelocity", b"(FF)Landroidx/core/widget/AutoScrollHelper;",
  false,
)

///|
/// Sets the target scrolling velocity relative to the host view's dimensions.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRelativeVelocity(float,%20float)>
pub fn AutoScrollHelper::set_relative_velocity(
  self : AutoScrollHelper,
  horizontal : Float,
  vertical : Float,
) -> AutoScrollHelper {
  let args = m_auto_scroll_helper__set_relative_velocity.borrow_args(2)
  args.set_f32(0, horizontal)
  args.set_f32(1, vertical)
  let value = m_auto_scroll_helper__set_relative_velocity.invoke_obj(
    self.0,
    args,
  )
  m_auto_scroll_helper__set_relative_velocity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AutoScrollHelper::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AutoScrollHelper::cast(
  obj : T,
) -> AutoScrollHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
