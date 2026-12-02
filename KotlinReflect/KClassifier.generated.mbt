/// java: kotlin.reflect.KClassifier
/// shell: name only
pub struct KClassifier(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KClassifier with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KClassifier with from_jobject(obj) {
  KClassifier(obj)
}

pub impl @JniRuntime.JavaObject for KClassifier with static_class_name() {
  Some(b"kotlin/reflect/KClassifier")
}

pub impl Eq for KClassifier with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KClassifier with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KClassifier with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KClassifier with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KClassifier with Eq::{equal, not_equal}

pub extend KClassifier with Hash::{hash_combine, hash}

pub extend KClassifier with Show::{output, to_string}

pub impl @debug.Debug for KClassifier with to_repr(self) {
  @debug.Repr::opaque_("KClassifier", @debug.Repr::literal(self.0.to_string()))
}

pub extend KClassifier with @debug.Debug::{to_repr}

pub(open) trait IsKClassifier {
  as_k_classifier(Self) -> KClassifier
}

pub impl IsKClassifier for KClassifier with as_k_classifier(self) {
  self
}

pub extend KClassifier with IsKClassifier::{as_k_classifier}

