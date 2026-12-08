///|
/// Implement this in any component that dispatches `KeyEvent`s.
/// Docs: <https://developer.android.com/reference/androidx/core/view/KeyEventDispatcher.Component>
/// java: androidx.core.view.KeyEventDispatcher$Component
pub struct KeyEventDispatcher_Component(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyEventDispatcher_Component with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyEventDispatcher_Component with fn from_jobject(
  obj,
) {
  KeyEventDispatcher_Component(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyEventDispatcher_Component with fn static_class_name() {
  Some(b"androidx/core/view/KeyEventDispatcher$Component")
}

///|
pub impl Eq for KeyEventDispatcher_Component with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyEventDispatcher_Component with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyEventDispatcher_Component with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyEventDispatcher_Component with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyEventDispatcher_Component with Eq::{equal, not_equal}

///|
pub extend KeyEventDispatcher_Component with Hash::{hash_combine, hash}

///|
pub extend KeyEventDispatcher_Component with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyEventDispatcher_Component with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyEventDispatcher_Component",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyEventDispatcher_Component with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyEventDispatcher_Component {
  fn as_key_event_dispatcher_component(Self) -> KeyEventDispatcher_Component
}

///|
pub impl IsKeyEventDispatcher_Component for KeyEventDispatcher_Component with fn as_key_event_dispatcher_component(
  self,
) {
  self
}

///|
pub extend KeyEventDispatcher_Component with IsKeyEventDispatcher_Component::{
  as_key_event_dispatcher_component,
}

///|
pub impl @JavaLang.IsObject for KeyEventDispatcher_Component with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyEventDispatcher_Component with @JavaLang.IsObject::{as_object}

///|
let m_key_event_dispatcher_component__super_dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/KeyEventDispatcher$Component", b"superDispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Expected to call into the super implementation of `Window.Callback#dispatchKeyEvent`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/KeyEventDispatcher.Component#superDispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] KeyEventDispatcher_Component::super_dispatch_key_event(
  self : KeyEventDispatcher_Component,
  event : T,
) -> Bool {
  let value = m_key_event_dispatcher_component__super_dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyEventDispatcher_Component::cast(
  obj : T,
) -> KeyEventDispatcher_Component? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.KeyEventDispatcher$Component.superDispatchKeyEvent`.
pub fn KeyEventDispatcher_Component::implement(
  super_dispatch_key_event : (@AndroidView.KeyEvent) -> Bool raise?,
) -> KeyEventDispatcher_Component raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/KeyEventDispatcher$Component"],
    (__sig, __args) => {
      if __sig == "superDispatchKeyEvent(Landroid/view/KeyEvent;)Z" &&
        __args.length() >= 1 {
        let __a0 : @AndroidView.KeyEvent = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.KeyEvent::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.KeyEvent::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(super_dispatch_key_event(__a0)))
      } else {
        None
      }
    },
  )
  KeyEventDispatcher_Component::from_jobject(__proxy)
}
