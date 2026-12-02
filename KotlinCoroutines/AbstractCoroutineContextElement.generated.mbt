/// java: kotlin.coroutines.AbstractCoroutineContextElement
/// shell: name only
pub struct AbstractCoroutineContextElement(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AbstractCoroutineContextElement with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AbstractCoroutineContextElement with from_jobject(obj) {
  AbstractCoroutineContextElement(obj)
}

pub impl @JniRuntime.JavaObject for AbstractCoroutineContextElement with static_class_name() {
  Some(b"kotlin/coroutines/AbstractCoroutineContextElement")
}

pub impl Eq for AbstractCoroutineContextElement with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AbstractCoroutineContextElement with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AbstractCoroutineContextElement with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AbstractCoroutineContextElement with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AbstractCoroutineContextElement with Eq::{equal, not_equal}

pub extend AbstractCoroutineContextElement with Hash::{hash_combine, hash}

pub extend AbstractCoroutineContextElement with Show::{output, to_string}

pub impl @debug.Debug for AbstractCoroutineContextElement with to_repr(self) {
  @debug.Repr::opaque_("AbstractCoroutineContextElement", @debug.Repr::literal(self.0.to_string()))
}

pub extend AbstractCoroutineContextElement with @debug.Debug::{to_repr}

pub(open) trait IsAbstractCoroutineContextElement {
  as_abstract_coroutine_context_element(Self) -> AbstractCoroutineContextElement
}

pub impl IsAbstractCoroutineContextElement for AbstractCoroutineContextElement with as_abstract_coroutine_context_element(self) {
  self
}

pub extend AbstractCoroutineContextElement with IsAbstractCoroutineContextElement::{as_abstract_coroutine_context_element}

pub impl IsCoroutineContext for AbstractCoroutineContextElement with as_coroutine_context(self) {
  CoroutineContext::from_jobject(self.0)
}

pub extend AbstractCoroutineContextElement with IsCoroutineContext::{as_coroutine_context}

pub impl IsCoroutineContext_Element for AbstractCoroutineContextElement with as_coroutine_context_element(self) {
  CoroutineContext_Element::from_jobject(self.0)
}

pub extend AbstractCoroutineContextElement with IsCoroutineContext_Element::{as_coroutine_context_element}

