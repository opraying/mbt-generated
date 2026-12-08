///|
/// java: androidx.wear.protolayout.expression.pipeline.PlatformDataProvider
/// shell: name only
pub struct PlatformDataProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformDataProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformDataProvider with fn from_jobject(
  obj,
) {
  PlatformDataProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformDataProvider with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/pipeline/PlatformDataProvider")
}

///|
pub impl Eq for PlatformDataProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformDataProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformDataProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformDataProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformDataProvider with Eq::{equal, not_equal}

///|
pub extend PlatformDataProvider with Hash::{hash_combine, hash}

///|
pub extend PlatformDataProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for PlatformDataProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformDataProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformDataProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformDataProvider {
  fn as_platform_data_provider(Self) -> PlatformDataProvider
}

///|
pub impl IsPlatformDataProvider for PlatformDataProvider with fn as_platform_data_provider(
  self,
) {
  self
}

///|
pub extend PlatformDataProvider with IsPlatformDataProvider::{
  as_platform_data_provider,
}
