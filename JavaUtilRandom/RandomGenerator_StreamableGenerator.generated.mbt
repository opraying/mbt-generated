///|
/// java: java.util.random.RandomGenerator$StreamableGenerator
/// shell: name only
pub struct RandomGenerator_StreamableGenerator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RandomGenerator_StreamableGenerator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RandomGenerator_StreamableGenerator with fn from_jobject(
  obj,
) {
  RandomGenerator_StreamableGenerator(obj)
}

///|
pub impl @JniRuntime.JavaObject for RandomGenerator_StreamableGenerator with fn static_class_name() {
  Some(b"java/util/random/RandomGenerator$StreamableGenerator")
}

///|
pub impl Eq for RandomGenerator_StreamableGenerator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RandomGenerator_StreamableGenerator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RandomGenerator_StreamableGenerator with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RandomGenerator_StreamableGenerator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RandomGenerator_StreamableGenerator with Eq::{equal, not_equal}

///|
pub extend RandomGenerator_StreamableGenerator with Hash::{hash_combine, hash}

///|
pub extend RandomGenerator_StreamableGenerator with Show::{output, to_string}

///|
pub impl @debug.Debug for RandomGenerator_StreamableGenerator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RandomGenerator_StreamableGenerator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RandomGenerator_StreamableGenerator with @debug.Debug::{to_repr}

///|
pub(open) trait IsRandomGenerator_StreamableGenerator {
  fn as_random_generator_streamable_generator(Self) -> RandomGenerator_StreamableGenerator
}

///|
pub impl IsRandomGenerator_StreamableGenerator for RandomGenerator_StreamableGenerator with fn as_random_generator_streamable_generator(
  self,
) {
  self
}

///|
pub extend RandomGenerator_StreamableGenerator with IsRandomGenerator_StreamableGenerator::{
  as_random_generator_streamable_generator,
}

///|
pub impl IsRandomGenerator for RandomGenerator_StreamableGenerator with fn as_random_generator(
  self,
) {
  RandomGenerator::from_jobject(self.0)
}

///|
pub extend RandomGenerator_StreamableGenerator with IsRandomGenerator::{
  as_random_generator,
}
