///|
/// java: com.google.android.material.internal.StaticLayoutBuilderConfigurer
/// shell: name only
pub struct StaticLayoutBuilderConfigurer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaticLayoutBuilderConfigurer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaticLayoutBuilderConfigurer with fn from_jobject(
  obj,
) {
  StaticLayoutBuilderConfigurer(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaticLayoutBuilderConfigurer with fn static_class_name() {
  Some(b"com/google/android/material/internal/StaticLayoutBuilderConfigurer")
}

///|
pub impl Eq for StaticLayoutBuilderConfigurer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaticLayoutBuilderConfigurer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaticLayoutBuilderConfigurer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaticLayoutBuilderConfigurer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaticLayoutBuilderConfigurer with Eq::{equal, not_equal}

///|
pub extend StaticLayoutBuilderConfigurer with Hash::{hash_combine, hash}

///|
pub extend StaticLayoutBuilderConfigurer with Show::{output, to_string}

///|
pub impl @debug.Debug for StaticLayoutBuilderConfigurer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StaticLayoutBuilderConfigurer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaticLayoutBuilderConfigurer with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaticLayoutBuilderConfigurer {
  fn as_static_layout_builder_configurer(Self) -> StaticLayoutBuilderConfigurer
}

///|
pub impl IsStaticLayoutBuilderConfigurer for StaticLayoutBuilderConfigurer with fn as_static_layout_builder_configurer(
  self,
) {
  self
}

///|
pub extend StaticLayoutBuilderConfigurer with IsStaticLayoutBuilderConfigurer::{
  as_static_layout_builder_configurer,
}
