///|
/// A class for developers to configure the back-forward cache on a `WebView`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/BackForwardCacheSettings>
/// java: androidx.webkit.BackForwardCacheSettings
pub struct BackForwardCacheSettings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackForwardCacheSettings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackForwardCacheSettings with fn from_jobject(
  obj,
) {
  BackForwardCacheSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackForwardCacheSettings with fn static_class_name() {
  Some(b"androidx/webkit/BackForwardCacheSettings")
}

///|
pub impl Eq for BackForwardCacheSettings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackForwardCacheSettings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackForwardCacheSettings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackForwardCacheSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackForwardCacheSettings with Eq::{equal, not_equal}

///|
pub extend BackForwardCacheSettings with Hash::{hash_combine, hash}

///|
pub extend BackForwardCacheSettings with Show::{output, to_string}

///|
pub impl @debug.Debug for BackForwardCacheSettings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BackForwardCacheSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackForwardCacheSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackForwardCacheSettings {
  fn as_back_forward_cache_settings(Self) -> BackForwardCacheSettings
}

///|
pub impl IsBackForwardCacheSettings for BackForwardCacheSettings with fn as_back_forward_cache_settings(
  self,
) {
  self
}

///|
pub extend BackForwardCacheSettings with IsBackForwardCacheSettings::{
  as_back_forward_cache_settings,
}

///|
pub impl @JavaLang.IsObject for BackForwardCacheSettings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackForwardCacheSettings with @JavaLang.IsObject::{as_object}

///|
let m_back_forward_cache_settings__is_keep_forward_entries_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/BackForwardCacheSettings", b"isKeepForwardEntriesEnabled", b"()Z",
  false,
)

///|
/// Returns whether to keep forward cache entries when the back-forward cache is enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/BackForwardCacheSettings#isKeepForwardEntriesEnabled()>
pub fn BackForwardCacheSettings::is_keep_forward_entries_enabled(
  self : BackForwardCacheSettings,
) -> Bool {
  let value = m_back_forward_cache_settings__is_keep_forward_entries_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_back_forward_cache_settings__max_pages_in_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/BackForwardCacheSettings", b"getMaxPagesInCache", b"()I", false,
)

///|
/// Returns the maximum number of pages that can be stored in the back-forward cache.
/// Docs: <https://developer.android.com/reference/androidx/webkit/BackForwardCacheSettings#getMaxPagesInCache()>
pub fn BackForwardCacheSettings::max_pages_in_cache(
  self : BackForwardCacheSettings,
) -> Int32 {
  let value = m_back_forward_cache_settings__max_pages_in_cache.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_back_forward_cache_settings__set_keep_forward_entries_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/BackForwardCacheSettings", b"setKeepForwardEntriesEnabled", b"(Z)V",
  false,
)

///|
/// Sets whether to keep forward cache entries when the back-forward cache is enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/BackForwardCacheSettings#setKeepForwardEntriesEnabled(boolean)>
pub fn BackForwardCacheSettings::set_keep_forward_entries_enabled(
  self : BackForwardCacheSettings,
  keep_forward_entries : Bool,
) -> Unit {
  m_back_forward_cache_settings__set_keep_forward_entries_enabled.invoke_void_bool(
    self.0,
    keep_forward_entries,
  )
}

///|
let m_back_forward_cache_settings__set_max_pages_in_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/BackForwardCacheSettings", b"setMaxPagesInCache", b"(I)V", false,
)

///|
/// Sets the maximum number of pages that can be stored in the back-forward cache.
/// Docs: <https://developer.android.com/reference/androidx/webkit/BackForwardCacheSettings#setMaxPagesInCache(int)>
pub fn BackForwardCacheSettings::set_max_pages_in_cache(
  self : BackForwardCacheSettings,
  max_pages_in_cache : Int32,
) -> Unit {
  m_back_forward_cache_settings__set_max_pages_in_cache.invoke_void_i32(
    self.0,
    max_pages_in_cache,
  )
}

///|
let m_back_forward_cache_settings__set_timeout_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/BackForwardCacheSettings", b"setTimeoutSeconds", b"(J)V", false,
)

///|
/// Sets the timeout for pages in the back-forward cache.
/// Docs: <https://developer.android.com/reference/androidx/webkit/BackForwardCacheSettings#setTimeoutSeconds(long)>
pub fn BackForwardCacheSettings::set_timeout_seconds(
  self : BackForwardCacheSettings,
  timeout_seconds : Int64,
) -> Unit {
  m_back_forward_cache_settings__set_timeout_seconds.invoke_void_i64(
    self.0,
    timeout_seconds,
  )
}

///|
let m_back_forward_cache_settings__timeout_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/BackForwardCacheSettings", b"getTimeoutSeconds", b"()J", false,
)

///|
/// Returns the timeout for pages in the back-forward cache, in seconds.
/// Docs: <https://developer.android.com/reference/androidx/webkit/BackForwardCacheSettings#getTimeoutSeconds()>
pub fn BackForwardCacheSettings::timeout_seconds(
  self : BackForwardCacheSettings,
) -> Int64 {
  let value = m_back_forward_cache_settings__timeout_seconds.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BackForwardCacheSettings::cast(
  obj : T,
) -> BackForwardCacheSettings? {
  @JniRuntime.cast(obj.as_jobject())
}
