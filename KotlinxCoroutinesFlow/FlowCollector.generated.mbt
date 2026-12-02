/// java: kotlinx.coroutines.flow.FlowCollector
/// shell: name only
pub struct FlowCollector[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for FlowCollector[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for FlowCollector[T] with from_jobject(obj) {
  FlowCollector(obj)
}

pub impl[T] @JniRuntime.JavaObject for FlowCollector[T] with static_class_name() {
  Some(b"kotlinx/coroutines/flow/FlowCollector")
}

pub impl[T] Eq for FlowCollector[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for FlowCollector[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for FlowCollector[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FlowCollector with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FlowCollector with Eq::{equal, not_equal}

pub extend FlowCollector with Hash::{hash_combine, hash}

pub extend FlowCollector with Show::{output, to_string}

pub impl[T] @debug.Debug for FlowCollector[T] with to_repr(self) {
  @debug.Repr::opaque_("FlowCollector", @debug.Repr::literal(self.0.to_string()))
}

pub extend FlowCollector with @debug.Debug::{to_repr}

pub(open) trait IsFlowCollector {
  as_flow_collector(Self) -> FlowCollector[@JniRuntime.JObject]
}

pub impl[T] IsFlowCollector for FlowCollector[T] with as_flow_collector(self) {
  FlowCollector::from_jobject(self.0)
}

pub extend FlowCollector with IsFlowCollector::{as_flow_collector}

