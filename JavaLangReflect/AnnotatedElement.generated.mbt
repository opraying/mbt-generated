/// java: java.lang.reflect.AnnotatedElement
/// shell: name only
pub struct AnnotatedElement(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AnnotatedElement with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AnnotatedElement with from_jobject(obj) {
  AnnotatedElement(obj)
}

pub impl @JniRuntime.JavaObject for AnnotatedElement with static_class_name() {
  Some(b"java/lang/reflect/AnnotatedElement")
}

pub impl Eq for AnnotatedElement with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AnnotatedElement with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AnnotatedElement with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AnnotatedElement with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AnnotatedElement with Eq::{equal, not_equal}

pub extend AnnotatedElement with Hash::{hash_combine, hash}

pub extend AnnotatedElement with Show::{output, to_string}

pub impl @debug.Debug for AnnotatedElement with to_repr(self) {
  @debug.Repr::opaque_("AnnotatedElement", @debug.Repr::literal(self.0.to_string()))
}

pub extend AnnotatedElement with @debug.Debug::{to_repr}

pub(open) trait IsAnnotatedElement {
  as_annotated_element(Self) -> AnnotatedElement
}

pub impl IsAnnotatedElement for AnnotatedElement with as_annotated_element(self) {
  self
}

pub extend AnnotatedElement with IsAnnotatedElement::{as_annotated_element}

