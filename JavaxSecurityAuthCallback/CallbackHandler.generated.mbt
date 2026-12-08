///|
/// java: javax.security.auth.callback.CallbackHandler
/// shell: name only
pub struct CallbackHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CallbackHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CallbackHandler with fn from_jobject(obj) {
  CallbackHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for CallbackHandler with fn static_class_name() {
  Some(b"javax/security/auth/callback/CallbackHandler")
}

///|
pub impl Eq for CallbackHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CallbackHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CallbackHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CallbackHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CallbackHandler with Eq::{equal, not_equal}

///|
pub extend CallbackHandler with Hash::{hash_combine, hash}

///|
pub extend CallbackHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for CallbackHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CallbackHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CallbackHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsCallbackHandler {
  fn as_callback_handler(Self) -> CallbackHandler
}

///|
pub impl IsCallbackHandler for CallbackHandler with fn as_callback_handler(self) {
  self
}

///|
pub extend CallbackHandler with IsCallbackHandler::{as_callback_handler}
