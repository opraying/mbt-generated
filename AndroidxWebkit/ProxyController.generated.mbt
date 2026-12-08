///|
/// Manages setting and clearing a process-specific override for the Android system-wide proxy settings that govern network requests made by `android.webkit.WebView`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyController>
/// java: androidx.webkit.ProxyController
pub struct ProxyController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxyController with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxyController with fn from_jobject(obj) {
  ProxyController(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxyController with fn static_class_name() {
  Some(b"androidx/webkit/ProxyController")
}

///|
pub impl Eq for ProxyController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxyController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxyController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxyController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxyController with Eq::{equal, not_equal}

///|
pub extend ProxyController with Hash::{hash_combine, hash}

///|
pub extend ProxyController with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxyController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProxyController with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyController {
  fn as_proxy_controller(Self) -> ProxyController
}

///|
pub impl IsProxyController for ProxyController with fn as_proxy_controller(self) {
  self
}

///|
pub extend ProxyController with IsProxyController::{as_proxy_controller}

///|
pub impl @JavaLang.IsObject for ProxyController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxyController with @JavaLang.IsObject::{as_object}

///|
let m_proxy_controller__clear_proxy_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyController", b"clearProxyOverride", b"(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyController#clearProxyOverride(java.util.concurrent.Executor,%20java.lang.Runnable)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaLang.IsRunnable] ProxyController::clear_proxy_override(
  self : ProxyController,
  executor : T0,
  listener : T1,
) -> Unit {
  m_proxy_controller__clear_proxy_override.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_runnable().as_jobject(),
  )
}

///|
let m_proxy_controller__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyController", b"getInstance", b"()Landroidx/webkit/ProxyController;",
  true,
)

///|
/// Returns the `ProxyController` instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyController#getInstance()>
pub fn ProxyController::instance() -> ProxyController {
  let value = m_proxy_controller__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyController::from_jobject(obj)
  }
}

///|
let m_proxy_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyController", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyController#ProxyController()>
pub fn ProxyController::new() -> ProxyController {
  let made = m_proxy_controller__new.invoke_new_0()
  match made {
    Some(obj) => ProxyController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_controller__set_proxy_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyController", b"setProxyOverride", b"(Landroidx/webkit/ProxyConfig;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyController#setProxyOverride(androidx.webkit.ProxyConfig,%20java.util.concurrent.Executor,%20java.lang.Runnable)>
pub fn[
  T0 : IsProxyConfig,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaLang.IsRunnable,
] ProxyController::set_proxy_override(
  self : ProxyController,
  proxyConfig : T0,
  executor : T1,
  listener : T2,
) -> Unit {
  let args = m_proxy_controller__set_proxy_override.borrow_args(3)
  let held0 = proxyConfig.as_proxy_config().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_runnable().as_jobject()
  args.set_obj(2, held2)
  m_proxy_controller__set_proxy_override.invoke_void(self.0, args)
  m_proxy_controller__set_proxy_override.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyController::cast(
  obj : T,
) -> ProxyController? {
  @JniRuntime.cast(obj.as_jobject())
}
