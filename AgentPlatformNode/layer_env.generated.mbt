// Generated layer environments by scripts/gen-agent.mjs for AgentPlatformNode. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.DurableAgentRuntime`, `@Agent.MessageDeliveryStore`, `NodeDurableAgentRuntimeConfig`, `NodeDurableHost`, `@Agent.ThreadReader`.
#warnings("-struct_never_constructed")
pub struct NodeDurableHostProvided {
  durable_agent_runtime : @Effect.Provided[@Agent.DurableAgentRuntime]
  message_delivery_store : @Effect.Provided[@Agent.MessageDeliveryStore]
  node_durable_agent_runtime_config : @Effect.Provided[
    NodeDurableAgentRuntimeConfig,
  ]
  node_durable_host : @Effect.Provided[NodeDurableHost]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
}

///|
pub impl @Agent.HasDurableAgentRuntime for NodeDurableHostProvided with fn durable_agent_runtime_cap(
  self,
) {
  self.durable_agent_runtime
}

///|
pub impl @Agent.HasMessageDeliveryStore for NodeDurableHostProvided with fn message_delivery_store_cap(
  self,
) {
  self.message_delivery_store
}

///|
pub impl HasNodeDurableAgentRuntimeConfig for NodeDurableHostProvided with fn node_durable_agent_runtime_config_cap(
  self,
) {
  self.node_durable_agent_runtime_config
}

///|
pub impl HasNodeDurableHost for NodeDurableHostProvided with fn node_durable_host_cap(
  self,
) {
  self.node_durable_host
}

///|
pub impl @Agent.HasThreadReader for NodeDurableHostProvided with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}
