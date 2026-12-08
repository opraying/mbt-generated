///|
/// java: kotlin.jvm.internal.DefaultConstructorMarker
/// shell: name only
pub struct DefaultConstructorMarker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultConstructorMarker with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultConstructorMarker with fn from_jobject(
  obj,
) {
  DefaultConstructorMarker(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultConstructorMarker with fn static_class_name() {
  Some(b"kotlin/jvm/internal/DefaultConstructorMarker")
}

///|
pub impl Eq for DefaultConstructorMarker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultConstructorMarker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultConstructorMarker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultConstructorMarker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultConstructorMarker with Eq::{equal, not_equal}

///|
pub extend DefaultConstructorMarker with Hash::{hash_combine, hash}

///|
pub extend DefaultConstructorMarker with Show::{output, to_string}

///|
pub impl @debug.Debug for DefaultConstructorMarker with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DefaultConstructorMarker",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultConstructorMarker with @debug.Debug::{to_repr}

///|
pub(open) trait IsDefaultConstructorMarker {
  fn as_default_constructor_marker(Self) -> DefaultConstructorMarker
}

///|
pub impl IsDefaultConstructorMarker for DefaultConstructorMarker with fn as_default_constructor_marker(
  self,
) {
  self
}

///|
pub extend DefaultConstructorMarker with IsDefaultConstructorMarker::{
  as_default_constructor_marker,
}
