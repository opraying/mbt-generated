///|
/// The `ZoomButtonsController` handles showing and hiding the zoom controls and positioning it relative to an owner view.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController>
/// java: android.widget.ZoomButtonsController
pub struct ZoomButtonsController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ZoomButtonsController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ZoomButtonsController with fn from_jobject(
  obj,
) {
  ZoomButtonsController(obj)
}

///|
pub impl @JniRuntime.JavaObject for ZoomButtonsController with fn static_class_name() {
  Some(b"android/widget/ZoomButtonsController")
}

///|
pub impl Eq for ZoomButtonsController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ZoomButtonsController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ZoomButtonsController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ZoomButtonsController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ZoomButtonsController with Eq::{equal, not_equal}

///|
pub extend ZoomButtonsController with Hash::{hash_combine, hash}

///|
pub extend ZoomButtonsController with Show::{output, to_string}

///|
pub impl @debug.Debug for ZoomButtonsController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ZoomButtonsController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ZoomButtonsController with @debug.Debug::{to_repr}

///|
pub(open) trait IsZoomButtonsController {
  fn as_zoom_buttons_controller(Self) -> ZoomButtonsController
}

///|
pub impl IsZoomButtonsController for ZoomButtonsController with fn as_zoom_buttons_controller(
  self,
) {
  self
}

///|
pub extend ZoomButtonsController with IsZoomButtonsController::{
  as_zoom_buttons_controller,
}

///|
pub impl @AndroidView.IsView_OnTouchListener for ZoomButtonsController with fn as_view_on_touch_listener(
  self,
) {
  @AndroidView.View_OnTouchListener::from_jobject(self.0)
}

///|
pub extend ZoomButtonsController with @AndroidView.IsView_OnTouchListener::{
  as_view_on_touch_listener,
}

///|
pub impl @JavaLang.IsObject for ZoomButtonsController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ZoomButtonsController with @JavaLang.IsObject::{as_object}

///|
let m_zoom_buttons_controller__container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"getContainer", b"()Landroid/view/ViewGroup;",
  false,
)

///|
/// Gets the container that is the parent of the zoom controls.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#getContainer()>
pub fn ZoomButtonsController::container(
  self : ZoomButtonsController,
) -> @AndroidView.ViewGroup? {
  let value = m_zoom_buttons_controller__container.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ViewGroup::from_jobject(obj))
  }
}

///|
let m_zoom_buttons_controller__is_auto_dismissed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"isAutoDismissed", b"()Z", false,
)

///|
/// Whether the zoom controls will be automatically dismissed after showing.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#isAutoDismissed()>
pub fn ZoomButtonsController::is_auto_dismissed(
  self : ZoomButtonsController,
) -> Bool {
  let value = m_zoom_buttons_controller__is_auto_dismissed.invoke_bool_0(self.0)
  value
}

///|
let m_zoom_buttons_controller__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"isVisible", b"()Z", false,
)

///|
/// Whether the zoom controls are visible to the user.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#isVisible()>
pub fn ZoomButtonsController::is_visible(self : ZoomButtonsController) -> Bool {
  let value = m_zoom_buttons_controller__is_visible.invoke_bool_0(self.0)
  value
}

///|
let m_zoom_buttons_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Constructor for the `ZoomButtonsController`.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#ZoomButtonsController(android.view.View)>
pub fn[T : @AndroidView.IsView] ZoomButtonsController::new(
  owner_view : T,
) -> ZoomButtonsController {
  let made = m_zoom_buttons_controller__new.invoke_new_obj(
    owner_view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => ZoomButtonsController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ZoomButtonsController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_zoom_buttons_controller__on_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"onTouch", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#onTouch(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsMotionEvent] ZoomButtonsController::on_touch(
  self : ZoomButtonsController,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_zoom_buttons_controller__on_touch.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_zoom_buttons_controller__on_touch.invoke_bool(self.0, args)
  m_zoom_buttons_controller__on_touch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_zoom_buttons_controller__set_auto_dismissed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"setAutoDismissed", b"(Z)V", false,
)

///|
/// Sets whether the zoom controls will be automatically dismissed after showing.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#setAutoDismissed(boolean)>
pub fn ZoomButtonsController::set_auto_dismissed(
  self : ZoomButtonsController,
  auto_dismiss : Bool,
) -> Unit {
  m_zoom_buttons_controller__set_auto_dismissed.invoke_void_bool(
    self.0,
    auto_dismiss,
  )
}

///|
let m_zoom_buttons_controller__set_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"setFocusable", b"(Z)V", false,
)

///|
/// Sets whether the zoom controls should be focusable.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#setFocusable(boolean)>
pub fn ZoomButtonsController::set_focusable(
  self : ZoomButtonsController,
  focusable : Bool,
) -> Unit {
  m_zoom_buttons_controller__set_focusable.invoke_void_bool(self.0, focusable)
}

///|
let m_zoom_buttons_controller__set_on_zoom_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"setOnZoomListener", b"(Landroid/widget/ZoomButtonsController$OnZoomListener;)V",
  false,
)

///|
/// Sets the `OnZoomListener` listener that receives callbacks to zoom.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#setOnZoomListener(android.widget.ZoomButtonsController.OnZoomListener)>
pub fn[T : IsZoomButtonsController_OnZoomListener] ZoomButtonsController::set_on_zoom_listener(
  self : ZoomButtonsController,
  listener : T,
) -> Unit {
  m_zoom_buttons_controller__set_on_zoom_listener.invoke_void_obj(
    self.0,
    listener.as_zoom_buttons_controller_on_zoom_listener().as_jobject(),
  )
}

///|
let m_zoom_buttons_controller__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"setVisible", b"(Z)V", false,
)

///|
/// Sets whether the zoom controls should be visible to the user.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#setVisible(boolean)>
pub fn ZoomButtonsController::set_visible(
  self : ZoomButtonsController,
  visible : Bool,
) -> Unit {
  m_zoom_buttons_controller__set_visible.invoke_void_bool(self.0, visible)
}

///|
let m_zoom_buttons_controller__set_zoom_in_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"setZoomInEnabled", b"(Z)V", false,
)

///|
/// Whether to enable the zoom in control.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#setZoomInEnabled(boolean)>
pub fn ZoomButtonsController::set_zoom_in_enabled(
  self : ZoomButtonsController,
  enabled : Bool,
) -> Unit {
  m_zoom_buttons_controller__set_zoom_in_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_zoom_buttons_controller__set_zoom_out_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"setZoomOutEnabled", b"(Z)V", false,
)

///|
/// Whether to enable the zoom out control.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#setZoomOutEnabled(boolean)>
pub fn ZoomButtonsController::set_zoom_out_enabled(
  self : ZoomButtonsController,
  enabled : Bool,
) -> Unit {
  m_zoom_buttons_controller__set_zoom_out_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_zoom_buttons_controller__set_zoom_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"setZoomSpeed", b"(J)V", false,
)

///|
/// Sets the delay between zoom callbacks as the user holds a zoom button.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#setZoomSpeed(long)>
pub fn ZoomButtonsController::set_zoom_speed(
  self : ZoomButtonsController,
  speed : Int64,
) -> Unit {
  m_zoom_buttons_controller__set_zoom_speed.invoke_void_i64(self.0, speed)
}

///|
let m_zoom_buttons_controller__zoom_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController", b"getZoomControls", b"()Landroid/view/View;",
  false,
)

///|
/// Gets the view for the zoom controls.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController#getZoomControls()>
pub fn ZoomButtonsController::zoom_controls(
  self : ZoomButtonsController,
) -> @AndroidView.View? {
  let value = m_zoom_buttons_controller__zoom_controls.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ZoomButtonsController::cast(
  obj : T,
) -> ZoomButtonsController? {
  @JniRuntime.cast(obj.as_jobject())
}
