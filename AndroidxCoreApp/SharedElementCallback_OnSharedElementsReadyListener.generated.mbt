///|
/// Listener to be called after SharedElementCallback#onSharedElementsArrived(List, List, OnSharedElementsReadyListener)} when the shared elements are ready to be hidden in the source Activity
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback.OnSharedElementsReadyListener>
/// java: androidx.core.app.SharedElementCallback$OnSharedElementsReadyListener
pub struct SharedElementCallback_OnSharedElementsReadyListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for SharedElementCallback_OnSharedElementsReadyListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedElementCallback_OnSharedElementsReadyListener with fn from_jobject(
  obj,
) {
  SharedElementCallback_OnSharedElementsReadyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedElementCallback_OnSharedElementsReadyListener with fn static_class_name() {
  Some(b"androidx/core/app/SharedElementCallback$OnSharedElementsReadyListener")
}

///|
pub impl Eq for SharedElementCallback_OnSharedElementsReadyListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SharedElementCallback_OnSharedElementsReadyListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedElementCallback_OnSharedElementsReadyListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedElementCallback_OnSharedElementsReadyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedElementCallback_OnSharedElementsReadyListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend SharedElementCallback_OnSharedElementsReadyListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SharedElementCallback_OnSharedElementsReadyListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SharedElementCallback_OnSharedElementsReadyListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SharedElementCallback_OnSharedElementsReadyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedElementCallback_OnSharedElementsReadyListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSharedElementCallback_OnSharedElementsReadyListener {
  fn as_shared_element_callback_on_shared_elements_ready_listener(Self) -> SharedElementCallback_OnSharedElementsReadyListener
}

///|
pub impl IsSharedElementCallback_OnSharedElementsReadyListener for SharedElementCallback_OnSharedElementsReadyListener with fn as_shared_element_callback_on_shared_elements_ready_listener(
  self,
) {
  self
}

///|
pub extend SharedElementCallback_OnSharedElementsReadyListener with IsSharedElementCallback_OnSharedElementsReadyListener::{
  as_shared_element_callback_on_shared_elements_ready_listener,
}

///|
pub impl @JavaLang.IsObject for SharedElementCallback_OnSharedElementsReadyListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedElementCallback_OnSharedElementsReadyListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_shared_element_callback_on_shared_elements_ready_listener__on_shared_elements_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/SharedElementCallback$OnSharedElementsReadyListener", b"onSharedElementsReady",
  b"()V", false,
)

///|
/// Call this method during or after the OnSharedElementsReadyListener has been received in `SharedElementCallback#onSharedElementsArrived(List, List,` OnSharedElementsReadyListener)} to
/// Docs: <https://developer.android.com/reference/androidx/core/app/SharedElementCallback.OnSharedElementsReadyListener#onSharedElementsReady()>
pub fn SharedElementCallback_OnSharedElementsReadyListener::on_shared_elements_ready(
  self : SharedElementCallback_OnSharedElementsReadyListener,
) -> Unit {
  m_shared_element_callback_on_shared_elements_ready_listener__on_shared_elements_ready.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedElementCallback_OnSharedElementsReadyListener::cast(
  obj : T,
) -> SharedElementCallback_OnSharedElementsReadyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.SharedElementCallback$OnSharedElementsReadyListener.onSharedElementsReady`.
pub fn SharedElementCallback_OnSharedElementsReadyListener::implement(
  on_shared_elements_ready : () -> Unit raise?,
) -> SharedElementCallback_OnSharedElementsReadyListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/SharedElementCallback$OnSharedElementsReadyListener"],
    (__sig, _args) => {
      if __sig == "onSharedElementsReady()V" {
        on_shared_elements_ready()
        None
      } else {
        None
      }
    },
  )
  SharedElementCallback_OnSharedElementsReadyListener::from_jobject(__proxy)
}
