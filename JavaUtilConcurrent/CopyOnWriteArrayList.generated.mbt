///|
/// java: java.util.concurrent.CopyOnWriteArrayList
/// shell: name only
pub struct CopyOnWriteArrayList[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for CopyOnWriteArrayList[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for CopyOnWriteArrayList[E] with fn from_jobject(
  obj,
) {
  CopyOnWriteArrayList(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for CopyOnWriteArrayList[E] with fn static_class_name() {
  Some(b"java/util/concurrent/CopyOnWriteArrayList")
}

///|
pub impl[E] Eq for CopyOnWriteArrayList[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for CopyOnWriteArrayList[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for CopyOnWriteArrayList[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CopyOnWriteArrayList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CopyOnWriteArrayList with Eq::{equal, not_equal}

///|
pub extend CopyOnWriteArrayList with Hash::{hash_combine, hash}

///|
pub extend CopyOnWriteArrayList with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for CopyOnWriteArrayList[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CopyOnWriteArrayList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CopyOnWriteArrayList with @debug.Debug::{to_repr}

///|
pub(open) trait IsCopyOnWriteArrayList {
  fn as_copy_on_write_array_list(Self) -> CopyOnWriteArrayList[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[E] IsCopyOnWriteArrayList for CopyOnWriteArrayList[E] with fn as_copy_on_write_array_list(
  self,
) {
  CopyOnWriteArrayList::from_jobject(self.0)
}

///|
pub extend CopyOnWriteArrayList with IsCopyOnWriteArrayList::{
  as_copy_on_write_array_list,
}
