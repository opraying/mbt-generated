///|
/// java: java.lang.annotation.Annotation
/// shell: name only
pub struct Annotation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Annotation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Annotation with fn from_jobject(obj) {
  Annotation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Annotation with fn static_class_name() {
  Some(b"java/lang/annotation/Annotation")
}

///|
pub impl Eq for Annotation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Annotation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Annotation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Annotation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Annotation with Eq::{equal, not_equal}

///|
pub extend Annotation with Hash::{hash_combine, hash}

///|
pub extend Annotation with Show::{output, to_string}

///|
pub impl @debug.Debug for Annotation with fn to_repr(self) {
  @debug.Repr::opaque_("Annotation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Annotation with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnnotation {
  fn as_annotation(Self) -> Annotation
}

///|
pub impl IsAnnotation for Annotation with fn as_annotation(self) {
  self
}

///|
pub extend Annotation with IsAnnotation::{as_annotation}
