///|
/// java: java.lang.reflect.InvocationHandler
/// shell: name only
pub struct InvocationHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvocationHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvocationHandler with fn from_jobject(obj) {
  InvocationHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvocationHandler with fn static_class_name() {
  Some(b"java/lang/reflect/InvocationHandler")
}

///|
pub impl Eq for InvocationHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvocationHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvocationHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvocationHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvocationHandler with Eq::{equal, not_equal}

///|
pub extend InvocationHandler with Hash::{hash_combine, hash}

///|
pub extend InvocationHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for InvocationHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvocationHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvocationHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvocationHandler {
  fn as_invocation_handler(Self) -> InvocationHandler
}

///|
pub impl IsInvocationHandler for InvocationHandler with fn as_invocation_handler(
  self,
) {
  self
}

///|
pub extend InvocationHandler with IsInvocationHandler::{as_invocation_handler}
