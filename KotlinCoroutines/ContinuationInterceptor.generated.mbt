/// java: kotlin.coroutines.ContinuationInterceptor
/// shell: name only
pub struct ContinuationInterceptor(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ContinuationInterceptor with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ContinuationInterceptor with from_jobject(obj) {
  ContinuationInterceptor(obj)
}

pub impl @JniRuntime.JavaObject for ContinuationInterceptor with static_class_name() {
  Some(b"kotlin/coroutines/ContinuationInterceptor")
}

pub impl Eq for ContinuationInterceptor with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ContinuationInterceptor with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ContinuationInterceptor with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ContinuationInterceptor with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ContinuationInterceptor with Eq::{equal, not_equal}

pub extend ContinuationInterceptor with Hash::{hash_combine, hash}

pub extend ContinuationInterceptor with Show::{output, to_string}

pub impl @debug.Debug for ContinuationInterceptor with to_repr(self) {
  @debug.Repr::opaque_("ContinuationInterceptor", @debug.Repr::literal(self.0.to_string()))
}

pub extend ContinuationInterceptor with @debug.Debug::{to_repr}

pub(open) trait IsContinuationInterceptor {
  as_continuation_interceptor(Self) -> ContinuationInterceptor
}

pub impl IsContinuationInterceptor for ContinuationInterceptor with as_continuation_interceptor(self) {
  self
}

pub extend ContinuationInterceptor with IsContinuationInterceptor::{as_continuation_interceptor}

pub impl IsCoroutineContext for ContinuationInterceptor with as_coroutine_context(self) {
  CoroutineContext::from_jobject(self.0)
}

pub extend ContinuationInterceptor with IsCoroutineContext::{as_coroutine_context}

pub impl IsCoroutineContext_Element for ContinuationInterceptor with as_coroutine_context_element(self) {
  CoroutineContext_Element::from_jobject(self.0)
}

pub extend ContinuationInterceptor with IsCoroutineContext_Element::{as_coroutine_context_element}

