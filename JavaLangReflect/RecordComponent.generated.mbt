///|
/// java: java.lang.reflect.RecordComponent
/// shell: name only
pub struct RecordComponent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecordComponent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecordComponent with fn from_jobject(obj) {
  RecordComponent(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecordComponent with fn static_class_name() {
  Some(b"java/lang/reflect/RecordComponent")
}

///|
pub impl Eq for RecordComponent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecordComponent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecordComponent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecordComponent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecordComponent with Eq::{equal, not_equal}

///|
pub extend RecordComponent with Hash::{hash_combine, hash}

///|
pub extend RecordComponent with Show::{output, to_string}

///|
pub impl @debug.Debug for RecordComponent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecordComponent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecordComponent with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecordComponent {
  fn as_record_component(Self) -> RecordComponent
}

///|
pub impl IsRecordComponent for RecordComponent with fn as_record_component(self) {
  self
}

///|
pub extend RecordComponent with IsRecordComponent::{as_record_component}

///|
pub impl IsAnnotatedElement for RecordComponent with fn as_annotated_element(
  self,
) {
  AnnotatedElement::from_jobject(self.0)
}

///|
pub extend RecordComponent with IsAnnotatedElement::{as_annotated_element}
