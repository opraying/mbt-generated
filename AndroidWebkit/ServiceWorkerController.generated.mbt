///|
/// Manages Service Workers used by WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerController>
/// java: android.webkit.ServiceWorkerController
pub struct ServiceWorkerController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerController with fn from_jobject(
  obj,
) {
  ServiceWorkerController(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerController with fn static_class_name() {
  Some(b"android/webkit/ServiceWorkerController")
}

///|
pub impl Eq for ServiceWorkerController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceWorkerController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceWorkerController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceWorkerController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceWorkerController with Eq::{equal, not_equal}

///|
pub extend ServiceWorkerController with Hash::{hash_combine, hash}

///|
pub extend ServiceWorkerController with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceWorkerController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceWorkerController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceWorkerController with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceWorkerController {
  fn as_service_worker_controller(Self) -> ServiceWorkerController
}

///|
pub impl IsServiceWorkerController for ServiceWorkerController with fn as_service_worker_controller(
  self,
) {
  self
}

///|
pub extend ServiceWorkerController with IsServiceWorkerController::{
  as_service_worker_controller,
}

///|
pub impl @JavaLang.IsObject for ServiceWorkerController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceWorkerController with @JavaLang.IsObject::{as_object}

///|
let m_service_worker_controller__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerController", b"getInstance", b"()Landroid/webkit/ServiceWorkerController;",
  true,
)

///|
/// Returns the default ServiceWorkerController instance.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerController#getInstance()>
pub fn ServiceWorkerController::instance() -> ServiceWorkerController {
  let value = m_service_worker_controller__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ServiceWorkerController::from_jobject(obj)
  }
}

///|
let m_service_worker_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerController", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerController#ServiceWorkerController()>
pub fn ServiceWorkerController::new() -> ServiceWorkerController {
  let made = m_service_worker_controller__new.invoke_new_0()
  match made {
    Some(obj) => ServiceWorkerController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_worker_controller__service_worker_web_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerController", b"getServiceWorkerWebSettings", b"()Landroid/webkit/ServiceWorkerWebSettings;",
  false,
)

///|
/// Gets the settings for all service workers.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerController#getServiceWorkerWebSettings()>
pub fn ServiceWorkerController::service_worker_web_settings(
  self : ServiceWorkerController,
) -> ServiceWorkerWebSettings {
  let value = m_service_worker_controller__service_worker_web_settings.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerWebSettings::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ServiceWorkerWebSettings::from_jobject(obj)
  }
}

///|
let m_service_worker_controller__set_service_worker_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerController", b"setServiceWorkerClient", b"(Landroid/webkit/ServiceWorkerClient;)V",
  false,
)

///|
/// Sets the client to capture service worker related callbacks.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerController#setServiceWorkerClient(android.webkit.ServiceWorkerClient)>
pub fn[T : IsServiceWorkerClient] ServiceWorkerController::set_service_worker_client(
  self : ServiceWorkerController,
  client : T?,
) -> Unit {
  let held0 = match client {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_service_worker_client().as_jobject()
  }
  m_service_worker_controller__set_service_worker_client.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceWorkerController::cast(
  obj : T,
) -> ServiceWorkerController? {
  @JniRuntime.cast(obj.as_jobject())
}
