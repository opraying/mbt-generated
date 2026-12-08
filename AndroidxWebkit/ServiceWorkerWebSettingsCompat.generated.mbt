///|
/// Manages settings state for all Service Workers.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat>
/// java: androidx.webkit.ServiceWorkerWebSettingsCompat
pub struct ServiceWorkerWebSettingsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettingsCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettingsCompat with fn from_jobject(
  obj,
) {
  ServiceWorkerWebSettingsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettingsCompat with fn static_class_name() {
  Some(b"androidx/webkit/ServiceWorkerWebSettingsCompat")
}

///|
pub impl Eq for ServiceWorkerWebSettingsCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceWorkerWebSettingsCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceWorkerWebSettingsCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceWorkerWebSettingsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceWorkerWebSettingsCompat with Eq::{equal, not_equal}

///|
pub extend ServiceWorkerWebSettingsCompat with Hash::{hash_combine, hash}

///|
pub extend ServiceWorkerWebSettingsCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceWorkerWebSettingsCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceWorkerWebSettingsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceWorkerWebSettingsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceWorkerWebSettingsCompat {
  fn as_service_worker_web_settings_compat(Self) -> ServiceWorkerWebSettingsCompat
}

///|
pub impl IsServiceWorkerWebSettingsCompat for ServiceWorkerWebSettingsCompat with fn as_service_worker_web_settings_compat(
  self,
) {
  self
}

///|
pub extend ServiceWorkerWebSettingsCompat with IsServiceWorkerWebSettingsCompat::{
  as_service_worker_web_settings_compat,
}

///|
pub impl @JavaLang.IsObject for ServiceWorkerWebSettingsCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceWorkerWebSettingsCompat with @JavaLang.IsObject::{as_object}

///|
let m_service_worker_web_settings_compat__allow_content_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"getAllowContentAccess", b"()Z",
  false,
)

///|
/// Gets whether Service Workers support content URL access.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#getAllowContentAccess()>
pub fn ServiceWorkerWebSettingsCompat::allow_content_access(
  self : ServiceWorkerWebSettingsCompat,
) -> Bool {
  let value = m_service_worker_web_settings_compat__allow_content_access.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings_compat__allow_file_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"getAllowFileAccess", b"()Z",
  false,
)

///|
/// Gets whether Service Workers support file access.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#getAllowFileAccess()>
pub fn ServiceWorkerWebSettingsCompat::allow_file_access(
  self : ServiceWorkerWebSettingsCompat,
) -> Bool {
  let value = m_service_worker_web_settings_compat__allow_file_access.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings_compat__block_network_loads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"getBlockNetworkLoads", b"()Z",
  false,
)

///|
/// Gets whether Service Workers are prohibited from loading any resources from the network.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#getBlockNetworkLoads()>
pub fn ServiceWorkerWebSettingsCompat::block_network_loads(
  self : ServiceWorkerWebSettingsCompat,
) -> Bool {
  let value = m_service_worker_web_settings_compat__block_network_loads.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings_compat__cache_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"getCacheMode", b"()I", false,
)

///|
/// Gets the current setting for overriding the cache mode.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#getCacheMode()>
pub fn ServiceWorkerWebSettingsCompat::cache_mode(
  self : ServiceWorkerWebSettingsCompat,
) -> Int32 {
  let value = m_service_worker_web_settings_compat__cache_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings_compat__is_include_cookies_on_should_intercept_request_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"isIncludeCookiesOnShouldInterceptRequestEnabled",
  b"()Z", false,
)

///|
/// Returns whether cookie access during request intercept is enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#isIncludeCookiesOnShouldInterceptRequestEnabled()>
pub fn ServiceWorkerWebSettingsCompat::is_include_cookies_on_should_intercept_request_enabled(
  self : ServiceWorkerWebSettingsCompat,
) -> Bool {
  let value = m_service_worker_web_settings_compat__is_include_cookies_on_should_intercept_request_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#ServiceWorkerWebSettingsCompat()>
pub fn ServiceWorkerWebSettingsCompat::new() -> ServiceWorkerWebSettingsCompat {
  let made = m_service_worker_web_settings_compat__new.invoke_new_0()
  match made {
    Some(obj) => ServiceWorkerWebSettingsCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerWebSettingsCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_worker_web_settings_compat__requested_with_header_origin_allow_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"getRequestedWithHeaderOriginAllowList",
  b"()Ljava/util/Set;", false,
)

///|
/// Get the currently configured allow-list of origins, which is guaranteed to receive the `X-Requested-With` HTTP header on requests from service workers.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#getRequestedWithHeaderOriginAllowList()>
pub fn ServiceWorkerWebSettingsCompat::requested_with_header_origin_allow_list(
  self : ServiceWorkerWebSettingsCompat,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_service_worker_web_settings_compat__requested_with_header_origin_allow_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_service_worker_web_settings_compat__set_allow_content_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"setAllowContentAccess", b"(Z)V",
  false,
)

///|
/// Enables or disables content URL access from Service Workers.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#setAllowContentAccess(boolean)>
pub fn ServiceWorkerWebSettingsCompat::set_allow_content_access(
  self : ServiceWorkerWebSettingsCompat,
  allow : Bool,
) -> Unit {
  m_service_worker_web_settings_compat__set_allow_content_access.invoke_void_bool(
    self.0,
    allow,
  )
}

///|
let m_service_worker_web_settings_compat__set_allow_file_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"setAllowFileAccess", b"(Z)V",
  false,
)

///|
/// Enables or disables file access within Service Workers.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#setAllowFileAccess(boolean)>
pub fn ServiceWorkerWebSettingsCompat::set_allow_file_access(
  self : ServiceWorkerWebSettingsCompat,
  allow : Bool,
) -> Unit {
  m_service_worker_web_settings_compat__set_allow_file_access.invoke_void_bool(
    self.0,
    allow,
  )
}

///|
let m_service_worker_web_settings_compat__set_block_network_loads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"setBlockNetworkLoads", b"(Z)V",
  false,
)

///|
/// Sets whether Service Workers should not load resources from the network.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#setBlockNetworkLoads(boolean)>
pub fn ServiceWorkerWebSettingsCompat::set_block_network_loads(
  self : ServiceWorkerWebSettingsCompat,
  flag : Bool,
) -> Unit {
  m_service_worker_web_settings_compat__set_block_network_loads.invoke_void_bool(
    self.0,
    flag,
  )
}

///|
let m_service_worker_web_settings_compat__set_cache_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"setCacheMode", b"(I)V", false,
)

///|
/// Overrides the way the cache is used.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#setCacheMode(int)>
pub fn ServiceWorkerWebSettingsCompat::set_cache_mode(
  self : ServiceWorkerWebSettingsCompat,
  mode : Int32,
) -> Unit {
  m_service_worker_web_settings_compat__set_cache_mode.invoke_void_i32(
    self.0,
    mode,
  )
}

///|
let m_service_worker_web_settings_compat__set_include_cookies_on_should_intercept_request_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"setIncludeCookiesOnShouldInterceptRequestEnabled",
  b"(Z)V", false,
)

///|
/// This method controls if the relevant `Cookie` header will be added to the `WebResourceRequest` object passed to `ServiceWorkerClient#shouldInterceptRequest(WebResourceRequest)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#setIncludeCookiesOnShouldInterceptRequestEnabled(boolean)>
pub fn ServiceWorkerWebSettingsCompat::set_include_cookies_on_should_intercept_request_enabled(
  self : ServiceWorkerWebSettingsCompat,
  enabled : Bool,
) -> Unit {
  m_service_worker_web_settings_compat__set_include_cookies_on_should_intercept_request_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_service_worker_web_settings_compat__set_requested_with_header_origin_allow_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ServiceWorkerWebSettingsCompat", b"setRequestedWithHeaderOriginAllowList",
  b"(Ljava/util/Set;)V", false,
)

///|
/// Set an allow-list of origins to receive the `X-Requested-With` HTTP header from service workers.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/ServiceWorkerWebSettingsCompat#setRequestedWithHeaderOriginAllowList(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] ServiceWorkerWebSettingsCompat::set_requested_with_header_origin_allow_list(
  self : ServiceWorkerWebSettingsCompat,
  allow_list : T,
) -> Unit {
  m_service_worker_web_settings_compat__set_requested_with_header_origin_allow_list.invoke_void_obj(
    self.0,
    allow_list.as_set().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceWorkerWebSettingsCompat::cast(
  obj : T,
) -> ServiceWorkerWebSettingsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
