/// java: java.text.AttributedCharacterIterator$Attribute
/// shell: name only
pub struct AttributedCharacterIterator_Attribute(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AttributedCharacterIterator_Attribute with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AttributedCharacterIterator_Attribute with from_jobject(obj) {
  AttributedCharacterIterator_Attribute(obj)
}

pub impl @JniRuntime.JavaObject for AttributedCharacterIterator_Attribute with static_class_name() {
  Some(b"java/text/AttributedCharacterIterator$Attribute")
}

pub impl Eq for AttributedCharacterIterator_Attribute with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AttributedCharacterIterator_Attribute with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AttributedCharacterIterator_Attribute with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AttributedCharacterIterator_Attribute with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AttributedCharacterIterator_Attribute with Eq::{equal, not_equal}

pub extend AttributedCharacterIterator_Attribute with Hash::{hash_combine, hash}

pub extend AttributedCharacterIterator_Attribute with Show::{output, to_string}

pub impl @debug.Debug for AttributedCharacterIterator_Attribute with to_repr(self) {
  @debug.Repr::opaque_("AttributedCharacterIterator_Attribute", @debug.Repr::literal(self.0.to_string()))
}

pub extend AttributedCharacterIterator_Attribute with @debug.Debug::{to_repr}

pub(open) trait IsAttributedCharacterIterator_Attribute {
  as_attributed_character_iterator_attribute(Self) -> AttributedCharacterIterator_Attribute
}

pub impl IsAttributedCharacterIterator_Attribute for AttributedCharacterIterator_Attribute with as_attributed_character_iterator_attribute(self) {
  self
}

pub extend AttributedCharacterIterator_Attribute with IsAttributedCharacterIterator_Attribute::{as_attributed_character_iterator_attribute}

