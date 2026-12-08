///|
/// Manages Service Workers used by WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerControllerCompat>
/// java: androidx.webkit.ServiceWorkerControllerCompat
pub struct ServiceWorkerControllerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerControllerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerControllerCompat with fn from_jobject(
  obj,
) {
  ServiceWorkerControllerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerControllerCompat with fn static_class_name() {
  Some(b"androidx/webkit/ServiceWorkerControllerCompat")
}

///|
pub impl Eq for ServiceWorkerControllerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceWorkerControllerCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceWorkerControllerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceWorkerControllerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceWorkerControllerCompat with Eq::{equal, not_equal}

///|
pub extend ServiceWorkerControllerCompat with Hash::{hash_combine, hash}

///|
pub extend ServiceWorkerControllerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceWorkerControllerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceWorkerControllerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceWorkerControllerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceWorkerControllerCompat {
  fn as_service_worker_controller_compat(Self) -> ServiceWorkerControllerCompat
}

///|
pub impl IsServiceWorkerControllerCompat for ServiceWorkerControllerCompat with fn as_service_worker_controller_compat(
  self,
) {
  self
}

///|
pub extend ServiceWorkerControllerCompat with IsServiceWorkerControllerCompat::{
  as_service_worker_controller_compat,
}

///|
pub impl @JavaLang.IsObject for ServiceWorkerControllerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceWorkerControllerCompat with @JavaLang.IsObject::{as_object}

///|
let m_service_worker_controller_compat__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerControllerCompat", b"getInstance", b"()Landroidx/webkit/ServiceWorkerControllerCompat;",
  true,
)

///|
/// Returns the default ServiceWorkerController instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerControllerCompat#getInstance()>
pub fn ServiceWorkerControllerCompat::instance() -> ServiceWorkerControllerCompat {
  let value = m_service_worker_controller_compat__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerControllerCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ServiceWorkerControllerCompat::from_jobject(obj)
  }
}

///|
let m_service_worker_controller_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerControllerCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerControllerCompat#ServiceWorkerControllerCompat()>
pub fn ServiceWorkerControllerCompat::new() -> ServiceWorkerControllerCompat {
  let made = m_service_worker_controller_compat__new.invoke_new_0()
  match made {
    Some(obj) => ServiceWorkerControllerCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerControllerCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_worker_controller_compat__service_worker_web_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerControllerCompat", b"getServiceWorkerWebSettings",
  b"()Landroidx/webkit/ServiceWorkerWebSettingsCompat;", false,
)

///|
/// Gets the settings for all service workers.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerControllerCompat#getServiceWorkerWebSettings()>
pub fn ServiceWorkerControllerCompat::service_worker_web_settings(
  self : ServiceWorkerControllerCompat,
) -> ServiceWorkerWebSettingsCompat {
  let value = m_service_worker_controller_compat__service_worker_web_settings.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerWebSettingsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ServiceWorkerWebSettingsCompat::from_jobject(obj)
  }
}

///|
let m_service_worker_controller_compat__set_service_worker_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerControllerCompat", b"setServiceWorkerClient", b"(Landroidx/webkit/ServiceWorkerClientCompat;)V",
  false,
)

///|
/// Sets the client to capture service worker related callbacks.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerControllerCompat#setServiceWorkerClient(androidx.webkit.ServiceWorkerClientCompat)>
pub fn[T : IsServiceWorkerClientCompat] ServiceWorkerControllerCompat::set_service_worker_client(
  self : ServiceWorkerControllerCompat,
  client : T?,
) -> Unit {
  let held0 = match client {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_service_worker_client_compat().as_jobject()
  }
  m_service_worker_controller_compat__set_service_worker_client.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceWorkerControllerCompat::cast(
  obj : T,
) -> ServiceWorkerControllerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
