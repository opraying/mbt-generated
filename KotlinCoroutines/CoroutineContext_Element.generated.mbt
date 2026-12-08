///|
/// java: kotlin.coroutines.CoroutineContext$Element
/// shell: name only
pub struct CoroutineContext_Element(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoroutineContext_Element with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoroutineContext_Element with fn from_jobject(
  obj,
) {
  CoroutineContext_Element(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoroutineContext_Element with fn static_class_name() {
  Some(b"kotlin/coroutines/CoroutineContext$Element")
}

///|
pub impl Eq for CoroutineContext_Element with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoroutineContext_Element with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoroutineContext_Element with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoroutineContext_Element with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoroutineContext_Element with Eq::{equal, not_equal}

///|
pub extend CoroutineContext_Element with Hash::{hash_combine, hash}

///|
pub extend CoroutineContext_Element with Show::{output, to_string}

///|
pub impl @debug.Debug for CoroutineContext_Element with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoroutineContext_Element",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoroutineContext_Element with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoroutineContext_Element {
  fn as_coroutine_context_element(Self) -> CoroutineContext_Element
}

///|
pub impl IsCoroutineContext_Element for CoroutineContext_Element with fn as_coroutine_context_element(
  self,
) {
  self
}

///|
pub extend CoroutineContext_Element with IsCoroutineContext_Element::{
  as_coroutine_context_element,
}

///|
pub impl IsCoroutineContext for CoroutineContext_Element with fn as_coroutine_context(
  self,
) {
  CoroutineContext::from_jobject(self.0)
}

///|
pub extend CoroutineContext_Element with IsCoroutineContext::{
  as_coroutine_context,
}
