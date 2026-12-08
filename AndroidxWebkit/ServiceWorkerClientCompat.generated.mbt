///|
/// Base class for clients to capture Service Worker related callbacks, see `ServiceWorkerControllerCompat` for usage example.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerClientCompat>
/// java: androidx.webkit.ServiceWorkerClientCompat
pub struct ServiceWorkerClientCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerClientCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerClientCompat with fn from_jobject(
  obj,
) {
  ServiceWorkerClientCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerClientCompat with fn static_class_name() {
  Some(b"androidx/webkit/ServiceWorkerClientCompat")
}

///|
pub impl Eq for ServiceWorkerClientCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceWorkerClientCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceWorkerClientCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceWorkerClientCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceWorkerClientCompat with Eq::{equal, not_equal}

///|
pub extend ServiceWorkerClientCompat with Hash::{hash_combine, hash}

///|
pub extend ServiceWorkerClientCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceWorkerClientCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceWorkerClientCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceWorkerClientCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceWorkerClientCompat {
  fn as_service_worker_client_compat(Self) -> ServiceWorkerClientCompat
}

///|
pub impl IsServiceWorkerClientCompat for ServiceWorkerClientCompat with fn as_service_worker_client_compat(
  self,
) {
  self
}

///|
pub extend ServiceWorkerClientCompat with IsServiceWorkerClientCompat::{
  as_service_worker_client_compat,
}

///|
pub impl @JavaLang.IsObject for ServiceWorkerClientCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceWorkerClientCompat with @JavaLang.IsObject::{as_object}

///|
let m_service_worker_client_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerClientCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerClientCompat#ServiceWorkerClientCompat()>
pub fn ServiceWorkerClientCompat::new() -> ServiceWorkerClientCompat {
  let made = m_service_worker_client_compat__new.invoke_new_0()
  match made {
    Some(obj) => ServiceWorkerClientCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerClientCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_worker_client_compat__should_intercept_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerClientCompat", b"shouldInterceptRequest", b"(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Notify the host application of a resource request and allow the application to return the data.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerClientCompat#shouldInterceptRequest(android.webkit.WebResourceRequest)>
pub fn[T : @AndroidWebkit.IsWebResourceRequest] ServiceWorkerClientCompat::should_intercept_request(
  self : ServiceWorkerClientCompat,
  request : T,
) -> @AndroidWebkit.WebResourceResponse? {
  let value = m_service_worker_client_compat__should_intercept_request.invoke_obj_obj(
    self.0,
    request.as_web_resource_request().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWebkit.WebResourceResponse::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceWorkerClientCompat::cast(
  obj : T,
) -> ServiceWorkerClientCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
