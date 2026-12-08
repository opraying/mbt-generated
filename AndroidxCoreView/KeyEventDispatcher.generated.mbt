///|
/// Allows dependent components to enable full `KeyEvent` dispatch compatibility in core.
/// Docs: <https://developer.android.com/reference/androidx/core/view/KeyEventDispatcher>
/// java: androidx.core.view.KeyEventDispatcher
pub struct KeyEventDispatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyEventDispatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyEventDispatcher with fn from_jobject(obj) {
  KeyEventDispatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyEventDispatcher with fn static_class_name() {
  Some(b"androidx/core/view/KeyEventDispatcher")
}

///|
pub impl Eq for KeyEventDispatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyEventDispatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyEventDispatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyEventDispatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyEventDispatcher with Eq::{equal, not_equal}

///|
pub extend KeyEventDispatcher with Hash::{hash_combine, hash}

///|
pub extend KeyEventDispatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyEventDispatcher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyEventDispatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyEventDispatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyEventDispatcher {
  fn as_key_event_dispatcher(Self) -> KeyEventDispatcher
}

///|
pub impl IsKeyEventDispatcher for KeyEventDispatcher with fn as_key_event_dispatcher(
  self,
) {
  self
}

///|
pub extend KeyEventDispatcher with IsKeyEventDispatcher::{
  as_key_event_dispatcher,
}

///|
pub impl @JavaLang.IsObject for KeyEventDispatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyEventDispatcher with @JavaLang.IsObject::{as_object}

///|
let m_key_event_dispatcher__dispatch_before_hierarchy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/KeyEventDispatcher", b"dispatchBeforeHierarchy", b"(Landroid/view/View;Landroid/view/KeyEvent;)Z",
  true,
)

///|
/// Call this before dispatching a `KeyEvent` to the view hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/core/view/KeyEventDispatcher#dispatchBeforeHierarchy(android.view.View,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsKeyEvent] KeyEventDispatcher::dispatch_before_hierarchy(
  root : T0,
  event : T1,
) -> Bool {
  let args = m_key_event_dispatcher__dispatch_before_hierarchy.borrow_args(2)
  let held0 = root.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_event_dispatcher__dispatch_before_hierarchy.invoke_static_bool(
    args,
  )
  m_key_event_dispatcher__dispatch_before_hierarchy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_key_event_dispatcher__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/KeyEventDispatcher", b"dispatchKeyEvent", b"(Landroidx/core/view/KeyEventDispatcher$Component;Landroid/view/View;Landroid/view/Window$Callback;Landroid/view/KeyEvent;)Z",
  true,
)

///|
/// Call this when dispatching a key event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/KeyEventDispatcher#dispatchKeyEvent(androidx.core.view.KeyEventDispatcher.Component,%20android.view.View,%20android.view.Window.Callback,%20android.view.KeyEvent)>
pub fn[
  T0 : IsKeyEventDispatcher_Component,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsWindow_Callback,
  T3 : @AndroidView.IsKeyEvent,
] KeyEventDispatcher::dispatch_key_event(
  component : T0,
  root : T1,
  callback : T2,
  event : T3,
) -> Bool {
  let args = m_key_event_dispatcher__dispatch_key_event.borrow_args(4)
  let held0 = component.as_key_event_dispatcher_component().as_jobject()
  args.set_obj(0, held0)
  let held1 = root.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_window_callback().as_jobject()
  args.set_obj(2, held2)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_key_event_dispatcher__dispatch_key_event.invoke_static_bool(
    args,
  )
  m_key_event_dispatcher__dispatch_key_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyEventDispatcher::cast(
  obj : T,
) -> KeyEventDispatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
