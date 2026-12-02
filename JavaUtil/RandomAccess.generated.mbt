/// Marker interface used by `List` implementations to indicate that they support fast (generally constant time) random access.
/// Docs: <https://developer.android.com/reference/java/util/RandomAccess>
/// java: java.util.RandomAccess
pub struct RandomAccess(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RandomAccess with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RandomAccess with from_jobject(obj) {
  RandomAccess(obj)
}

pub impl @JniRuntime.JavaObject for RandomAccess with static_class_name() {
  Some(b"java/util/RandomAccess")
}

pub impl Eq for RandomAccess with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RandomAccess with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RandomAccess with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RandomAccess with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RandomAccess with Eq::{equal, not_equal}

pub extend RandomAccess with Hash::{hash_combine, hash}

pub extend RandomAccess with Show::{output, to_string}

pub impl @debug.Debug for RandomAccess with to_repr(self) {
  @debug.Repr::opaque_("RandomAccess", @debug.Repr::literal(self.0.to_string()))
}

pub extend RandomAccess with @debug.Debug::{to_repr}

pub(open) trait IsRandomAccess {
  as_random_access(Self) -> RandomAccess
}

pub impl IsRandomAccess for RandomAccess with as_random_access(self) {
  self
}

pub extend RandomAccess with IsRandomAccess::{as_random_access}

pub impl @JavaLang.IsObject for RandomAccess with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RandomAccess with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] RandomAccess::cast(obj : T) -> RandomAccess? {
  @JniRuntime.cast(obj.as_jobject())
}

