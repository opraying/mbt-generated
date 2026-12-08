///|
/// Abstract class that forwards touch events to a `ShowableListMenu`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener>
/// java: androidx.appcompat.widget.ForwardingListener
pub struct ForwardingListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ForwardingListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ForwardingListener with fn from_jobject(obj) {
  ForwardingListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ForwardingListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ForwardingListener")
}

///|
pub impl Eq for ForwardingListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ForwardingListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ForwardingListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ForwardingListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ForwardingListener with Eq::{equal, not_equal}

///|
pub extend ForwardingListener with Hash::{hash_combine, hash}

///|
pub extend ForwardingListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ForwardingListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ForwardingListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ForwardingListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsForwardingListener {
  fn as_forwarding_listener(Self) -> ForwardingListener
}

///|
pub impl IsForwardingListener for ForwardingListener with fn as_forwarding_listener(
  self,
) {
  self
}

///|
pub extend ForwardingListener with IsForwardingListener::{
  as_forwarding_listener,
}

///|
pub impl @AndroidView.IsView_OnAttachStateChangeListener for ForwardingListener with fn as_view_on_attach_state_change_listener(
  self,
) {
  @AndroidView.View_OnAttachStateChangeListener::from_jobject(self.0)
}

///|
pub extend ForwardingListener with @AndroidView.IsView_OnAttachStateChangeListener::{
  as_view_on_attach_state_change_listener,
}

///|
pub impl @AndroidView.IsView_OnTouchListener for ForwardingListener with fn as_view_on_touch_listener(
  self,
) {
  @AndroidView.View_OnTouchListener::from_jobject(self.0)
}

///|
pub extend ForwardingListener with @AndroidView.IsView_OnTouchListener::{
  as_view_on_touch_listener,
}

///|
pub impl @JavaLang.IsObject for ForwardingListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ForwardingListener with @JavaLang.IsObject::{as_object}

///|
let m_forwarding_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ForwardingListener", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener#ForwardingListener(android.view.View)>
pub fn[T : @AndroidView.IsView] ForwardingListener::new(
  src : T,
) -> ForwardingListener {
  let made = m_forwarding_listener__new.invoke_new_obj(
    src.as_view().as_jobject(),
  )
  match made {
    Some(obj) => ForwardingListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ForwardingListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_forwarding_listener__on_forwarding_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ForwardingListener", b"onForwardingStarted", b"()Z",
  false,
)

///|
/// Called when forwarding would like to start.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener#onForwardingStarted()>
pub fn ForwardingListener::on_forwarding_started(
  self : ForwardingListener,
) -> Bool {
  let value = m_forwarding_listener__on_forwarding_started.invoke_bool_0(self.0)
  value
}

///|
let m_forwarding_listener__on_forwarding_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ForwardingListener", b"onForwardingStopped", b"()Z",
  false,
)

///|
/// Called when forwarding would like to stop.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener#onForwardingStopped()>
pub fn ForwardingListener::on_forwarding_stopped(
  self : ForwardingListener,
) -> Bool {
  let value = m_forwarding_listener__on_forwarding_stopped.invoke_bool_0(self.0)
  value
}

///|
let m_forwarding_listener__on_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ForwardingListener", b"onTouch", b"(Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener#onTouch(android.view.View,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsMotionEvent] ForwardingListener::on_touch(
  self : ForwardingListener,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_forwarding_listener__on_touch.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_forwarding_listener__on_touch.invoke_bool(self.0, args)
  m_forwarding_listener__on_touch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_forwarding_listener__on_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ForwardingListener", b"onViewAttachedToWindow", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener#onViewAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] ForwardingListener::on_view_attached_to_window(
  self : ForwardingListener,
  v : T,
) -> Unit {
  m_forwarding_listener__on_view_attached_to_window.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_forwarding_listener__on_view_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ForwardingListener", b"onViewDetachedFromWindow", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener#onViewDetachedFromWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] ForwardingListener::on_view_detached_from_window(
  self : ForwardingListener,
  v : T,
) -> Unit {
  m_forwarding_listener__on_view_detached_from_window.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_forwarding_listener__popup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ForwardingListener", b"getPopup", b"()Landroidx/appcompat/view/menu/ShowableListMenu;",
  false,
)

///|
/// Returns the popup to which this listener is forwarding events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ForwardingListener#getPopup()>
pub fn ForwardingListener::popup(
  self : ForwardingListener,
) -> @AndroidxAppcompatViewMenu.ShowableListMenu? {
  let value = m_forwarding_listener__popup.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxAppcompatViewMenu.ShowableListMenu::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ForwardingListener::cast(
  obj : T,
) -> ForwardingListener? {
  @JniRuntime.cast(obj.as_jobject())
}
