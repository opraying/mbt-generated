///|
/// Base class for clients to capture Service Worker related callbacks, see `ServiceWorkerController` for usage example.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerClient>
/// java: android.webkit.ServiceWorkerClient
pub struct ServiceWorkerClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerClient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerClient with fn from_jobject(
  obj,
) {
  ServiceWorkerClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerClient with fn static_class_name() {
  Some(b"android/webkit/ServiceWorkerClient")
}

///|
pub impl Eq for ServiceWorkerClient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceWorkerClient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceWorkerClient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceWorkerClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceWorkerClient with Eq::{equal, not_equal}

///|
pub extend ServiceWorkerClient with Hash::{hash_combine, hash}

///|
pub extend ServiceWorkerClient with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceWorkerClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceWorkerClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceWorkerClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceWorkerClient {
  fn as_service_worker_client(Self) -> ServiceWorkerClient
}

///|
pub impl IsServiceWorkerClient for ServiceWorkerClient with fn as_service_worker_client(
  self,
) {
  self
}

///|
pub extend ServiceWorkerClient with IsServiceWorkerClient::{
  as_service_worker_client,
}

///|
pub impl @JavaLang.IsObject for ServiceWorkerClient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceWorkerClient with @JavaLang.IsObject::{as_object}

///|
let m_service_worker_client__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerClient", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerClient#ServiceWorkerClient()>
pub fn ServiceWorkerClient::new() -> ServiceWorkerClient {
  let made = m_service_worker_client__new.invoke_new_0()
  match made {
    Some(obj) => ServiceWorkerClient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerClient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_worker_client__should_intercept_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerClient", b"shouldInterceptRequest", b"(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Notify the host application of a resource request and allow the application to return the data.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerClient#shouldInterceptRequest(android.webkit.WebResourceRequest)>
pub fn[T : IsWebResourceRequest] ServiceWorkerClient::should_intercept_request(
  self : ServiceWorkerClient,
  request : T,
) -> WebResourceResponse? {
  let value = m_service_worker_client__should_intercept_request.invoke_obj_obj(
    self.0,
    request.as_web_resource_request().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WebResourceResponse::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceWorkerClient::cast(
  obj : T,
) -> ServiceWorkerClient? {
  @JniRuntime.cast(obj.as_jobject())
}
