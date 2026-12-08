///|
/// An implementation of `AutoScrollHelper` that knows how to scroll through a `ListView`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewAutoScrollHelper>
/// java: androidx.core.widget.ListViewAutoScrollHelper
pub struct ListViewAutoScrollHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListViewAutoScrollHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListViewAutoScrollHelper with fn from_jobject(
  obj,
) {
  ListViewAutoScrollHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListViewAutoScrollHelper with fn static_class_name() {
  Some(b"androidx/core/widget/ListViewAutoScrollHelper")
}

///|
pub impl Eq for ListViewAutoScrollHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListViewAutoScrollHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListViewAutoScrollHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListViewAutoScrollHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListViewAutoScrollHelper with Eq::{equal, not_equal}

///|
pub extend ListViewAutoScrollHelper with Hash::{hash_combine, hash}

///|
pub extend ListViewAutoScrollHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for ListViewAutoScrollHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListViewAutoScrollHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListViewAutoScrollHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsListViewAutoScrollHelper {
  fn as_list_view_auto_scroll_helper(Self) -> ListViewAutoScrollHelper
}

///|
pub impl IsListViewAutoScrollHelper for ListViewAutoScrollHelper with fn as_list_view_auto_scroll_helper(
  self,
) {
  self
}

///|
pub extend ListViewAutoScrollHelper with IsListViewAutoScrollHelper::{
  as_list_view_auto_scroll_helper,
}

///|
pub impl @AndroidView.IsView_OnTouchListener for ListViewAutoScrollHelper with fn as_view_on_touch_listener(
  self,
) {
  @AndroidView.View_OnTouchListener::from_jobject(self.0)
}

///|
pub extend ListViewAutoScrollHelper with @AndroidView.IsView_OnTouchListener::{
  as_view_on_touch_listener,
}

///|
pub impl IsAutoScrollHelper for ListViewAutoScrollHelper with fn as_auto_scroll_helper(
  self,
) {
  AutoScrollHelper::from_jobject(self.0)
}

///|
pub extend ListViewAutoScrollHelper with IsAutoScrollHelper::{
  as_auto_scroll_helper,
}

///|
pub impl @JavaLang.IsObject for ListViewAutoScrollHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListViewAutoScrollHelper with @JavaLang.IsObject::{as_object}

///|
let m_list_view_auto_scroll_helper__can_target_scroll_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListViewAutoScrollHelper", b"canTargetScrollHorizontally",
  b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewAutoScrollHelper#canTargetScrollHorizontally(int)>
pub fn ListViewAutoScrollHelper::can_target_scroll_horizontally(
  self : ListViewAutoScrollHelper,
  direction : Int32,
) -> Bool {
  let value = m_list_view_auto_scroll_helper__can_target_scroll_horizontally.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
let m_list_view_auto_scroll_helper__can_target_scroll_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListViewAutoScrollHelper", b"canTargetScrollVertically",
  b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewAutoScrollHelper#canTargetScrollVertically(int)>
pub fn ListViewAutoScrollHelper::can_target_scroll_vertically(
  self : ListViewAutoScrollHelper,
  direction : Int32,
) -> Bool {
  let value = m_list_view_auto_scroll_helper__can_target_scroll_vertically.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
let m_list_view_auto_scroll_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListViewAutoScrollHelper", b"<init>", b"(Landroid/widget/ListView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewAutoScrollHelper#ListViewAutoScrollHelper(android.widget.ListView)>
pub fn[T : @AndroidWidget.IsListView] ListViewAutoScrollHelper::new(
  target : T,
) -> ListViewAutoScrollHelper {
  let made = m_list_view_auto_scroll_helper__new.invoke_new_obj(
    target.as_list_view().as_jobject(),
  )
  match made {
    Some(obj) => ListViewAutoScrollHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListViewAutoScrollHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_view_auto_scroll_helper__scroll_target_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListViewAutoScrollHelper", b"scrollTargetBy", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListViewAutoScrollHelper#scrollTargetBy(int,%20int)>
pub fn ListViewAutoScrollHelper::scroll_target_by(
  self : ListViewAutoScrollHelper,
  delta_x : Int32,
  delta_y : Int32,
) -> Unit {
  m_list_view_auto_scroll_helper__scroll_target_by.invoke_void_i32_i32(
    self.0,
    delta_x,
    delta_y,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ListViewAutoScrollHelper::cast(
  obj : T,
) -> ListViewAutoScrollHelper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets whether the scroll helper is enabled and should respond to touch events.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setEnabled(boolean)>
pub fn ListViewAutoScrollHelper::set_enabled(
  self : ListViewAutoScrollHelper,
  enabled : Bool,
) -> AutoScrollHelper? {
  self.as_auto_scroll_helper().set_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#isEnabled()>
pub fn ListViewAutoScrollHelper::is_enabled(
  self : ListViewAutoScrollHelper,
) -> Bool {
  self.as_auto_scroll_helper().is_enabled()
}

///|
/// Enables or disables exclusive handling of touch events during scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setExclusive(boolean)>
pub fn ListViewAutoScrollHelper::set_exclusive(
  self : ListViewAutoScrollHelper,
  exclusive : Bool,
) -> AutoScrollHelper? {
  self.as_auto_scroll_helper().set_exclusive(exclusive)
}

///|
/// Indicates whether the scroll helper handles touch events exclusively during scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#isExclusive()>
pub fn ListViewAutoScrollHelper::is_exclusive(
  self : ListViewAutoScrollHelper,
) -> Bool {
  self.as_auto_scroll_helper().is_exclusive()
}

///|
/// Sets the absolute maximum scrolling velocity.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setMaximumVelocity(float,%20float)>
pub fn ListViewAutoScrollHelper::set_maximum_velocity(
  self : ListViewAutoScrollHelper,
  horizontal_max : Float,
  vertical_max : Float,
) -> AutoScrollHelper {
  self
  .as_auto_scroll_helper()
  .set_maximum_velocity(horizontal_max, vertical_max)
}

///|
/// Sets the absolute minimum scrolling velocity.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setMinimumVelocity(float,%20float)>
pub fn ListViewAutoScrollHelper::set_minimum_velocity(
  self : ListViewAutoScrollHelper,
  horizontal_min : Float,
  vertical_min : Float,
) -> AutoScrollHelper {
  self
  .as_auto_scroll_helper()
  .set_minimum_velocity(horizontal_min, vertical_min)
}

///|
/// Sets the target scrolling velocity relative to the host view's dimensions.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRelativeVelocity(float,%20float)>
pub fn ListViewAutoScrollHelper::set_relative_velocity(
  self : ListViewAutoScrollHelper,
  horizontal : Float,
  vertical : Float,
) -> AutoScrollHelper {
  self.as_auto_scroll_helper().set_relative_velocity(horizontal, vertical)
}

///|
/// Sets the activation edge type, one of: `#EDGE_TYPE_INSIDE` for edges that respond to touches inside the bounds of the host view.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setEdgeType(int)>
pub fn ListViewAutoScrollHelper::set_edge_type(
  self : ListViewAutoScrollHelper,
  type_ : Int32,
) -> AutoScrollHelper {
  self.as_auto_scroll_helper().set_edge_type(type_)
}

///|
/// Sets the activation edge size relative to the host view's dimensions.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRelativeEdges(float,%20float)>
pub fn ListViewAutoScrollHelper::set_relative_edges(
  self : ListViewAutoScrollHelper,
  horizontal : Float,
  vertical : Float,
) -> AutoScrollHelper {
  self.as_auto_scroll_helper().set_relative_edges(horizontal, vertical)
}

///|
/// Sets the absolute maximum edge size.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setMaximumEdges(float,%20float)>
pub fn ListViewAutoScrollHelper::set_maximum_edges(
  self : ListViewAutoScrollHelper,
  horizontal_max : Float,
  vertical_max : Float,
) -> AutoScrollHelper {
  self.as_auto_scroll_helper().set_maximum_edges(horizontal_max, vertical_max)
}

///|
/// Sets the delay after entering an activation edge before activation of auto-scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setActivationDelay(int)>
pub fn ListViewAutoScrollHelper::set_activation_delay(
  self : ListViewAutoScrollHelper,
  delay_millis : Int32,
) -> AutoScrollHelper {
  self.as_auto_scroll_helper().set_activation_delay(delay_millis)
}

///|
/// Sets the amount of time after activation of auto-scrolling that is takes to reach target velocity for the current touch position.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRampUpDuration(int)>
pub fn ListViewAutoScrollHelper::set_ramp_up_duration(
  self : ListViewAutoScrollHelper,
  duration_millis : Int32,
) -> AutoScrollHelper {
  self.as_auto_scroll_helper().set_ramp_up_duration(duration_millis)
}

///|
/// Sets the amount of time after de-activation of auto-scrolling that is takes to slow to a stop.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#setRampDownDuration(int)>
pub fn ListViewAutoScrollHelper::set_ramp_down_duration(
  self : ListViewAutoScrollHelper,
  duration_millis : Int32,
) -> AutoScrollHelper {
  self.as_auto_scroll_helper().set_ramp_down_duration(duration_millis)
}

///|
/// Handles touch events by activating automatic scrolling, adjusting scroll velocity, or stopping.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoScrollHelper#onTouch(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsMotionEvent] ListViewAutoScrollHelper::on_touch(
  self : ListViewAutoScrollHelper,
  v : T0,
  event : T1,
) -> Bool {
  self.as_auto_scroll_helper().on_touch(v, event)
}
