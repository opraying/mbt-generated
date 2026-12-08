///|
/// java: java.util.random.RandomGenerator$SplittableGenerator
/// shell: name only
pub struct RandomGenerator_SplittableGenerator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RandomGenerator_SplittableGenerator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RandomGenerator_SplittableGenerator with fn from_jobject(
  obj,
) {
  RandomGenerator_SplittableGenerator(obj)
}

///|
pub impl @JniRuntime.JavaObject for RandomGenerator_SplittableGenerator with fn static_class_name() {
  Some(b"java/util/random/RandomGenerator$SplittableGenerator")
}

///|
pub impl Eq for RandomGenerator_SplittableGenerator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RandomGenerator_SplittableGenerator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RandomGenerator_SplittableGenerator with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RandomGenerator_SplittableGenerator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RandomGenerator_SplittableGenerator with Eq::{equal, not_equal}

///|
pub extend RandomGenerator_SplittableGenerator with Hash::{hash_combine, hash}

///|
pub extend RandomGenerator_SplittableGenerator with Show::{output, to_string}

///|
pub impl @debug.Debug for RandomGenerator_SplittableGenerator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RandomGenerator_SplittableGenerator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RandomGenerator_SplittableGenerator with @debug.Debug::{to_repr}

///|
pub(open) trait IsRandomGenerator_SplittableGenerator {
  fn as_random_generator_splittable_generator(Self) -> RandomGenerator_SplittableGenerator
}

///|
pub impl IsRandomGenerator_SplittableGenerator for RandomGenerator_SplittableGenerator with fn as_random_generator_splittable_generator(
  self,
) {
  self
}

///|
pub extend RandomGenerator_SplittableGenerator with IsRandomGenerator_SplittableGenerator::{
  as_random_generator_splittable_generator,
}

///|
pub impl IsRandomGenerator for RandomGenerator_SplittableGenerator with fn as_random_generator(
  self,
) {
  RandomGenerator::from_jobject(self.0)
}

///|
pub extend RandomGenerator_SplittableGenerator with IsRandomGenerator::{
  as_random_generator,
}

///|
pub impl IsRandomGenerator_StreamableGenerator for RandomGenerator_SplittableGenerator with fn as_random_generator_streamable_generator(
  self,
) {
  RandomGenerator_StreamableGenerator::from_jobject(self.0)
}

///|
pub extend RandomGenerator_SplittableGenerator with IsRandomGenerator_StreamableGenerator::{
  as_random_generator_streamable_generator,
}
