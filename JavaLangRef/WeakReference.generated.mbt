/// java: java.lang.ref.WeakReference
/// shell: name only
pub struct WeakReference[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for WeakReference[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for WeakReference[T] with from_jobject(obj) {
  WeakReference(obj)
}

pub impl[T] @JniRuntime.JavaObject for WeakReference[T] with static_class_name() {
  Some(b"java/lang/ref/WeakReference")
}

pub impl[T] Eq for WeakReference[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for WeakReference[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for WeakReference[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WeakReference with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WeakReference with Eq::{equal, not_equal}

pub extend WeakReference with Hash::{hash_combine, hash}

pub extend WeakReference with Show::{output, to_string}

pub impl[T] @debug.Debug for WeakReference[T] with to_repr(self) {
  @debug.Repr::opaque_("WeakReference", @debug.Repr::literal(self.0.to_string()))
}

pub extend WeakReference with @debug.Debug::{to_repr}

pub(open) trait IsWeakReference {
  as_weak_reference(Self) -> WeakReference[@JniRuntime.JObject]
}

pub impl[T] IsWeakReference for WeakReference[T] with as_weak_reference(self) {
  WeakReference::from_jobject(self.0)
}

pub extend WeakReference with IsWeakReference::{as_weak_reference}

pub impl[T] IsReference for WeakReference[T] with as_reference(self) {
  Reference::from_jobject(self.0)
}

pub extend WeakReference with IsReference::{as_reference}

