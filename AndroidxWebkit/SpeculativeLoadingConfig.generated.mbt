///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig>
/// java: androidx.webkit.SpeculativeLoadingConfig
pub struct SpeculativeLoadingConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingConfig with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingConfig with fn from_jobject(
  obj,
) {
  SpeculativeLoadingConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingConfig with fn static_class_name() {
  Some(b"androidx/webkit/SpeculativeLoadingConfig")
}

///|
pub impl Eq for SpeculativeLoadingConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpeculativeLoadingConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpeculativeLoadingConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpeculativeLoadingConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpeculativeLoadingConfig with Eq::{equal, not_equal}

///|
pub extend SpeculativeLoadingConfig with Hash::{hash_combine, hash}

///|
pub extend SpeculativeLoadingConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for SpeculativeLoadingConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpeculativeLoadingConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpeculativeLoadingConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpeculativeLoadingConfig {
  fn as_speculative_loading_config(Self) -> SpeculativeLoadingConfig
}

///|
pub impl IsSpeculativeLoadingConfig for SpeculativeLoadingConfig with fn as_speculative_loading_config(
  self,
) {
  self
}

///|
pub extend SpeculativeLoadingConfig with IsSpeculativeLoadingConfig::{
  as_speculative_loading_config,
}

///|
pub impl @JavaLang.IsObject for SpeculativeLoadingConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpeculativeLoadingConfig with @JavaLang.IsObject::{as_object}

///|
let m_speculative_loading_config__max_prefetches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig", b"getMaxPrefetches", b"()I", false,
)

///|
/// The max amount of prefetches that can live in the cache.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig#getMaxPrefetches()>
pub fn SpeculativeLoadingConfig::max_prefetches(
  self : SpeculativeLoadingConfig,
) -> Int32 {
  let value = m_speculative_loading_config__max_prefetches.invoke_i32_0(self.0)
  value
}

///|
let m_speculative_loading_config__max_prerenders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig", b"getMaxPrerenders", b"()I", false,
)

///|
/// The max amount of prerenders that can live in the cache of any WebView associated with this `Profile`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig#getMaxPrerenders()>
pub fn SpeculativeLoadingConfig::max_prerenders(
  self : SpeculativeLoadingConfig,
) -> Int32 {
  let value = m_speculative_loading_config__max_prerenders.invoke_i32_0(self.0)
  value
}

///|
let m_speculative_loading_config__prefetch_ttl_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig", b"getPrefetchTtlSeconds", b"()I",
  false,
)

///|
/// The "time to live" for a prefetch inside of the prefetch cache.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig#getPrefetchTtlSeconds()>
pub fn SpeculativeLoadingConfig::prefetch_ttl_seconds(
  self : SpeculativeLoadingConfig,
) -> Int32 {
  let value = m_speculative_loading_config__prefetch_ttl_seconds.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SpeculativeLoadingConfig::cast(
  obj : T,
) -> SpeculativeLoadingConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
