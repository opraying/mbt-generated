///|
/// java: androidx.concurrent.futures.CallbackToFutureAdapter$Completer
/// shell: name only
pub struct CallbackToFutureAdapter_Completer[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for CallbackToFutureAdapter_Completer[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for CallbackToFutureAdapter_Completer[T] with fn from_jobject(
  obj,
) {
  CallbackToFutureAdapter_Completer(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for CallbackToFutureAdapter_Completer[T] with fn static_class_name() {
  Some(b"androidx/concurrent/futures/CallbackToFutureAdapter$Completer")
}

///|
pub impl[T] Eq for CallbackToFutureAdapter_Completer[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for CallbackToFutureAdapter_Completer[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for CallbackToFutureAdapter_Completer[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CallbackToFutureAdapter_Completer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CallbackToFutureAdapter_Completer with Eq::{equal, not_equal}

///|
pub extend CallbackToFutureAdapter_Completer with Hash::{hash_combine, hash}

///|
pub extend CallbackToFutureAdapter_Completer with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for CallbackToFutureAdapter_Completer[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CallbackToFutureAdapter_Completer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CallbackToFutureAdapter_Completer with @debug.Debug::{to_repr}

///|
pub(open) trait IsCallbackToFutureAdapter_Completer {
  fn as_callback_to_future_adapter_completer(Self) -> CallbackToFutureAdapter_Completer[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsCallbackToFutureAdapter_Completer for CallbackToFutureAdapter_Completer[
  T,
] with fn as_callback_to_future_adapter_completer(self) {
  CallbackToFutureAdapter_Completer::from_jobject(self.0)
}

///|
pub extend CallbackToFutureAdapter_Completer with IsCallbackToFutureAdapter_Completer::{
  as_callback_to_future_adapter_completer,
}
