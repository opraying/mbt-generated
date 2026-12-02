/// java: kotlin.reflect.KAnnotatedElement
/// shell: name only
pub struct KAnnotatedElement(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KAnnotatedElement with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KAnnotatedElement with from_jobject(obj) {
  KAnnotatedElement(obj)
}

pub impl @JniRuntime.JavaObject for KAnnotatedElement with static_class_name() {
  Some(b"kotlin/reflect/KAnnotatedElement")
}

pub impl Eq for KAnnotatedElement with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KAnnotatedElement with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KAnnotatedElement with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KAnnotatedElement with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KAnnotatedElement with Eq::{equal, not_equal}

pub extend KAnnotatedElement with Hash::{hash_combine, hash}

pub extend KAnnotatedElement with Show::{output, to_string}

pub impl @debug.Debug for KAnnotatedElement with to_repr(self) {
  @debug.Repr::opaque_("KAnnotatedElement", @debug.Repr::literal(self.0.to_string()))
}

pub extend KAnnotatedElement with @debug.Debug::{to_repr}

pub(open) trait IsKAnnotatedElement {
  as_k_annotated_element(Self) -> KAnnotatedElement
}

pub impl IsKAnnotatedElement for KAnnotatedElement with as_k_annotated_element(self) {
  self
}

pub extend KAnnotatedElement with IsKAnnotatedElement::{as_k_annotated_element}

