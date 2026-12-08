///|
/// java: java.text.CharacterIterator
/// shell: name only
pub struct CharacterIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharacterIterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharacterIterator with fn from_jobject(obj) {
  CharacterIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharacterIterator with fn static_class_name() {
  Some(b"java/text/CharacterIterator")
}

///|
pub impl Eq for CharacterIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharacterIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharacterIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharacterIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharacterIterator with Eq::{equal, not_equal}

///|
pub extend CharacterIterator with Hash::{hash_combine, hash}

///|
pub extend CharacterIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for CharacterIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharacterIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharacterIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacterIterator {
  fn as_character_iterator(Self) -> CharacterIterator
}

///|
pub impl IsCharacterIterator for CharacterIterator with fn as_character_iterator(
  self,
) {
  self
}

///|
pub extend CharacterIterator with IsCharacterIterator::{as_character_iterator}
