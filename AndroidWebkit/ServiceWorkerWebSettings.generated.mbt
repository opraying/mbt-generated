///|
/// Manages settings state for all Service Workers.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings>
/// java: android.webkit.ServiceWorkerWebSettings
pub struct ServiceWorkerWebSettings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettings with fn from_jobject(
  obj,
) {
  ServiceWorkerWebSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceWorkerWebSettings with fn static_class_name() {
  Some(b"android/webkit/ServiceWorkerWebSettings")
}

///|
pub impl Eq for ServiceWorkerWebSettings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceWorkerWebSettings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceWorkerWebSettings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceWorkerWebSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceWorkerWebSettings with Eq::{equal, not_equal}

///|
pub extend ServiceWorkerWebSettings with Hash::{hash_combine, hash}

///|
pub extend ServiceWorkerWebSettings with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceWorkerWebSettings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceWorkerWebSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceWorkerWebSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceWorkerWebSettings {
  fn as_service_worker_web_settings(Self) -> ServiceWorkerWebSettings
}

///|
pub impl IsServiceWorkerWebSettings for ServiceWorkerWebSettings with fn as_service_worker_web_settings(
  self,
) {
  self
}

///|
pub extend ServiceWorkerWebSettings with IsServiceWorkerWebSettings::{
  as_service_worker_web_settings,
}

///|
pub impl @JavaLang.IsObject for ServiceWorkerWebSettings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceWorkerWebSettings with @JavaLang.IsObject::{as_object}

///|
let m_service_worker_web_settings__allow_content_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"getAllowContentAccess", b"()Z", false,
)

///|
/// Gets whether Service Workers support content URL access.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#getAllowContentAccess()>
pub fn ServiceWorkerWebSettings::allow_content_access(
  self : ServiceWorkerWebSettings,
) -> Bool {
  let value = m_service_worker_web_settings__allow_content_access.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings__allow_file_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"getAllowFileAccess", b"()Z", false,
)

///|
/// Gets whether Service Workers support file access.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#getAllowFileAccess()>
pub fn ServiceWorkerWebSettings::allow_file_access(
  self : ServiceWorkerWebSettings,
) -> Bool {
  let value = m_service_worker_web_settings__allow_file_access.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings__block_network_loads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"getBlockNetworkLoads", b"()Z", false,
)

///|
/// Gets whether Service Workers are prohibited from loading any resources from the network.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#getBlockNetworkLoads()>
pub fn ServiceWorkerWebSettings::block_network_loads(
  self : ServiceWorkerWebSettings,
) -> Bool {
  let value = m_service_worker_web_settings__block_network_loads.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_service_worker_web_settings__cache_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"getCacheMode", b"()I", false,
)

///|
/// Gets the current setting for overriding the cache mode.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#getCacheMode()>
pub fn ServiceWorkerWebSettings::cache_mode(
  self : ServiceWorkerWebSettings,
) -> Int32 {
  let value = m_service_worker_web_settings__cache_mode.invoke_i32_0(self.0)
  value
}

///|
let m_service_worker_web_settings__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#ServiceWorkerWebSettings()>
pub fn ServiceWorkerWebSettings::new() -> ServiceWorkerWebSettings {
  let made = m_service_worker_web_settings__new.invoke_new_0()
  match made {
    Some(obj) => ServiceWorkerWebSettings::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceWorkerWebSettings::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_worker_web_settings__set_allow_content_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"setAllowContentAccess", b"(Z)V",
  false,
)

///|
/// Enables or disables content URL access from Service Workers, see `WebSettings#setAllowContentAccess`.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#setAllowContentAccess(boolean)>
pub fn ServiceWorkerWebSettings::set_allow_content_access(
  self : ServiceWorkerWebSettings,
  allow : Bool,
) -> Unit {
  m_service_worker_web_settings__set_allow_content_access.invoke_void_bool(
    self.0,
    allow,
  )
}

///|
let m_service_worker_web_settings__set_allow_file_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"setAllowFileAccess", b"(Z)V", false,
)

///|
/// Enables or disables file access within Service Workers, see `WebSettings#setAllowFileAccess`.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#setAllowFileAccess(boolean)>
pub fn ServiceWorkerWebSettings::set_allow_file_access(
  self : ServiceWorkerWebSettings,
  allow : Bool,
) -> Unit {
  m_service_worker_web_settings__set_allow_file_access.invoke_void_bool(
    self.0,
    allow,
  )
}

///|
let m_service_worker_web_settings__set_block_network_loads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"setBlockNetworkLoads", b"(Z)V", false,
)

///|
/// Sets whether Service Workers should not load resources from the network, see `WebSettings#setBlockNetworkLoads`.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#setBlockNetworkLoads(boolean)>
pub fn ServiceWorkerWebSettings::set_block_network_loads(
  self : ServiceWorkerWebSettings,
  flag : Bool,
) -> Unit {
  m_service_worker_web_settings__set_block_network_loads.invoke_void_bool(
    self.0,
    flag,
  )
}

///|
let m_service_worker_web_settings__set_cache_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ServiceWorkerWebSettings", b"setCacheMode", b"(I)V", false,
)

///|
/// Overrides the way the cache is used, see `WebSettings#setCacheMode`.
/// Docs: <https://developer.android.com/reference/android/webkit/ServiceWorkerWebSettings#setCacheMode(int)>
pub fn ServiceWorkerWebSettings::set_cache_mode(
  self : ServiceWorkerWebSettings,
  mode : Int32,
) -> Unit {
  m_service_worker_web_settings__set_cache_mode.invoke_void_i32(self.0, mode)
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceWorkerWebSettings::cast(
  obj : T,
) -> ServiceWorkerWebSettings? {
  @JniRuntime.cast(obj.as_jobject())
}
