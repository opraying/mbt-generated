///|
/// java: java.text.Format$Field
/// shell: name only
pub struct Format_Field(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Format_Field with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Format_Field with fn from_jobject(obj) {
  Format_Field(obj)
}

///|
pub impl @JniRuntime.JavaObject for Format_Field with fn static_class_name() {
  Some(b"java/text/Format$Field")
}

///|
pub impl Eq for Format_Field with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Format_Field with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Format_Field with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Format_Field with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Format_Field with Eq::{equal, not_equal}

///|
pub extend Format_Field with Hash::{hash_combine, hash}

///|
pub extend Format_Field with Show::{output, to_string}

///|
pub impl @debug.Debug for Format_Field with fn to_repr(self) {
  @debug.Repr::opaque_("Format_Field", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Format_Field with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormat_Field {
  fn as_format_field(Self) -> Format_Field
}

///|
pub impl IsFormat_Field for Format_Field with fn as_format_field(self) {
  self
}

///|
pub extend Format_Field with IsFormat_Field::{as_format_field}

///|
pub impl IsAttributedCharacterIterator_Attribute for Format_Field with fn as_attributed_character_iterator_attribute(
  self,
) {
  AttributedCharacterIterator_Attribute::from_jobject(self.0)
}

///|
pub extend Format_Field with IsAttributedCharacterIterator_Attribute::{
  as_attributed_character_iterator_attribute,
}
