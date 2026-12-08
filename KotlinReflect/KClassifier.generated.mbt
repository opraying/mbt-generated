///|
/// java: kotlin.reflect.KClassifier
/// shell: name only
pub struct KClassifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KClassifier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KClassifier with fn from_jobject(obj) {
  KClassifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for KClassifier with fn static_class_name() {
  Some(b"kotlin/reflect/KClassifier")
}

///|
pub impl Eq for KClassifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KClassifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KClassifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KClassifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KClassifier with Eq::{equal, not_equal}

///|
pub extend KClassifier with Hash::{hash_combine, hash}

///|
pub extend KClassifier with Show::{output, to_string}

///|
pub impl @debug.Debug for KClassifier with fn to_repr(self) {
  @debug.Repr::opaque_("KClassifier", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KClassifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsKClassifier {
  fn as_k_classifier(Self) -> KClassifier
}

///|
pub impl IsKClassifier for KClassifier with fn as_k_classifier(self) {
  self
}

///|
pub extend KClassifier with IsKClassifier::{as_k_classifier}
