///|
/// java: java.util.random.RandomGenerator
/// shell: name only
pub struct RandomGenerator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RandomGenerator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RandomGenerator with fn from_jobject(obj) {
  RandomGenerator(obj)
}

///|
pub impl @JniRuntime.JavaObject for RandomGenerator with fn static_class_name() {
  Some(b"java/util/random/RandomGenerator")
}

///|
pub impl Eq for RandomGenerator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RandomGenerator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RandomGenerator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RandomGenerator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RandomGenerator with Eq::{equal, not_equal}

///|
pub extend RandomGenerator with Hash::{hash_combine, hash}

///|
pub extend RandomGenerator with Show::{output, to_string}

///|
pub impl @debug.Debug for RandomGenerator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RandomGenerator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RandomGenerator with @debug.Debug::{to_repr}

///|
pub(open) trait IsRandomGenerator {
  fn as_random_generator(Self) -> RandomGenerator
}

///|
pub impl IsRandomGenerator for RandomGenerator with fn as_random_generator(self) {
  self
}

///|
pub extend RandomGenerator with IsRandomGenerator::{as_random_generator}
