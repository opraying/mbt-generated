///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig.Builder>
/// java: androidx.webkit.SpeculativeLoadingConfig$Builder
pub struct SpeculativeLoadingConfig_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingConfig_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingConfig_Builder with fn from_jobject(
  obj,
) {
  SpeculativeLoadingConfig_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingConfig_Builder with fn static_class_name() {
  Some(b"androidx/webkit/SpeculativeLoadingConfig$Builder")
}

///|
pub impl Eq for SpeculativeLoadingConfig_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpeculativeLoadingConfig_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpeculativeLoadingConfig_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpeculativeLoadingConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpeculativeLoadingConfig_Builder with Eq::{equal, not_equal}

///|
pub extend SpeculativeLoadingConfig_Builder with Hash::{hash_combine, hash}

///|
pub extend SpeculativeLoadingConfig_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SpeculativeLoadingConfig_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpeculativeLoadingConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpeculativeLoadingConfig_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpeculativeLoadingConfig_Builder {
  fn as_speculative_loading_config_builder(Self) -> SpeculativeLoadingConfig_Builder
}

///|
pub impl IsSpeculativeLoadingConfig_Builder for SpeculativeLoadingConfig_Builder with fn as_speculative_loading_config_builder(
  self,
) {
  self
}

///|
pub extend SpeculativeLoadingConfig_Builder with IsSpeculativeLoadingConfig_Builder::{
  as_speculative_loading_config_builder,
}

///|
pub impl @JavaLang.IsObject for SpeculativeLoadingConfig_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpeculativeLoadingConfig_Builder with @JavaLang.IsObject::{as_object}

///|
let m_speculative_loading_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig$Builder", b"build", b"()Landroidx/webkit/SpeculativeLoadingConfig;",
  false,
)

///|
/// Builds a new `SpeculativeLoadingConfig` instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig.Builder#build()>
pub fn SpeculativeLoadingConfig_Builder::build(
  self : SpeculativeLoadingConfig_Builder,
) -> SpeculativeLoadingConfig {
  let value = m_speculative_loading_config_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpeculativeLoadingConfig::from_jobject(obj)
  }
}

///|
let m_speculative_loading_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig.Builder#Builder()>
pub fn SpeculativeLoadingConfig_Builder::new() -> SpeculativeLoadingConfig_Builder {
  let made = m_speculative_loading_config_builder__new.invoke_new_0()
  match made {
    Some(obj) => SpeculativeLoadingConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_speculative_loading_config_builder__set_max_prefetches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig$Builder", b"setMaxPrefetches", b"(I)Landroidx/webkit/SpeculativeLoadingConfig$Builder;",
  false,
)

///|
/// Sets the maximum number of allowed prefetches.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig.Builder#setMaxPrefetches(int)>
pub fn SpeculativeLoadingConfig_Builder::set_max_prefetches(
  self : SpeculativeLoadingConfig_Builder,
  max : Int32,
) -> SpeculativeLoadingConfig_Builder {
  let value = m_speculative_loading_config_builder__set_max_prefetches.invoke_obj_i32(
    self.0,
    max,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpeculativeLoadingConfig_Builder::from_jobject(obj)
  }
}

///|
let m_speculative_loading_config_builder__set_max_prerenders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig$Builder", b"setMaxPrerenders", b"(I)Landroidx/webkit/SpeculativeLoadingConfig$Builder;",
  false,
)

///|
/// Sets the maximum number of allowed prerenders.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig.Builder#setMaxPrerenders(int)>
pub fn SpeculativeLoadingConfig_Builder::set_max_prerenders(
  self : SpeculativeLoadingConfig_Builder,
  max : Int32,
) -> SpeculativeLoadingConfig_Builder {
  let value = m_speculative_loading_config_builder__set_max_prerenders.invoke_obj_i32(
    self.0,
    max,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpeculativeLoadingConfig_Builder::from_jobject(obj)
  }
}

///|
let m_speculative_loading_config_builder__set_prefetch_ttl_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingConfig$Builder", b"setPrefetchTtlSeconds",
  b"(I)Landroidx/webkit/SpeculativeLoadingConfig$Builder;", false,
)

///|
/// Sets the Time-to-Live (TTL) in seconds for prefetched data.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingConfig.Builder#setPrefetchTtlSeconds(int)>
pub fn SpeculativeLoadingConfig_Builder::set_prefetch_ttl_seconds(
  self : SpeculativeLoadingConfig_Builder,
  ttl_seconds : Int32,
) -> SpeculativeLoadingConfig_Builder {
  let value = m_speculative_loading_config_builder__set_prefetch_ttl_seconds.invoke_obj_i32(
    self.0,
    ttl_seconds,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpeculativeLoadingConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpeculativeLoadingConfig_Builder::cast(
  obj : T,
) -> SpeculativeLoadingConfig_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
