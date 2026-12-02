/// java: java.lang.reflect.Field
/// shell: name only
pub struct Field(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Field with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Field with from_jobject(obj) {
  Field(obj)
}

pub impl @JniRuntime.JavaObject for Field with static_class_name() {
  Some(b"java/lang/reflect/Field")
}

pub impl Eq for Field with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Field with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Field with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Field with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Field with Eq::{equal, not_equal}

pub extend Field with Hash::{hash_combine, hash}

pub extend Field with Show::{output, to_string}

pub impl @debug.Debug for Field with to_repr(self) {
  @debug.Repr::opaque_("Field", @debug.Repr::literal(self.0.to_string()))
}

pub extend Field with @debug.Debug::{to_repr}

pub(open) trait IsField {
  as_field(Self) -> Field
}

pub impl IsField for Field with as_field(self) {
  self
}

pub extend Field with IsField::{as_field}

pub impl IsAccessibleObject for Field with as_accessible_object(self) {
  AccessibleObject::from_jobject(self.0)
}

pub extend Field with IsAccessibleObject::{as_accessible_object}

pub impl IsAnnotatedElement for Field with as_annotated_element(self) {
  AnnotatedElement::from_jobject(self.0)
}

pub extend Field with IsAnnotatedElement::{as_annotated_element}

pub impl IsMember for Field with as_member(self) {
  Member::from_jobject(self.0)
}

pub extend Field with IsMember::{as_member}

