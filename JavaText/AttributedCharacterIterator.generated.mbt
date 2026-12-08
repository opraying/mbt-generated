///|
/// java: java.text.AttributedCharacterIterator
/// shell: name only
pub struct AttributedCharacterIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AttributedCharacterIterator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AttributedCharacterIterator with fn from_jobject(
  obj,
) {
  AttributedCharacterIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for AttributedCharacterIterator with fn static_class_name() {
  Some(b"java/text/AttributedCharacterIterator")
}

///|
pub impl Eq for AttributedCharacterIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AttributedCharacterIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AttributedCharacterIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AttributedCharacterIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AttributedCharacterIterator with Eq::{equal, not_equal}

///|
pub extend AttributedCharacterIterator with Hash::{hash_combine, hash}

///|
pub extend AttributedCharacterIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for AttributedCharacterIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AttributedCharacterIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AttributedCharacterIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAttributedCharacterIterator {
  fn as_attributed_character_iterator(Self) -> AttributedCharacterIterator
}

///|
pub impl IsAttributedCharacterIterator for AttributedCharacterIterator with fn as_attributed_character_iterator(
  self,
) {
  self
}

///|
pub extend AttributedCharacterIterator with IsAttributedCharacterIterator::{
  as_attributed_character_iterator,
}

///|
pub impl IsCharacterIterator for AttributedCharacterIterator with fn as_character_iterator(
  self,
) {
  CharacterIterator::from_jobject(self.0)
}

///|
pub extend AttributedCharacterIterator with IsCharacterIterator::{
  as_character_iterator,
}
