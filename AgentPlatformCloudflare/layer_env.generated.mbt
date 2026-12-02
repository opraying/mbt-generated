// Generated layer environments by scripts/gen-agent.mjs for AgentPlatformCloudflare. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@AgentStorageCloudflare.DoStorageConfig`, `@Agent.DurableAgentRuntime`, `DurableAlarmService`, `@Agent.MessageDeliveryStore`, `@Agent.RunStorage`, `@Agent.SettlementPublisher`, `@Sql.SqlClient`, `@Agent.StorageOwner`, `@Agent.SubmissionLedger`, `ThreadMaintenance`, `ThreadMutationGate`, `ThreadObjectPorts`, `@Agent.ThreadProjectionMaintenance`, `ThreadPublication`, `@Agent.ThreadReader`, `@Agent.ThreadStore`, `@Agent.WakeScheduler`.
#warnings("-struct_never_constructed")
pub struct ThreadObjectProvided {
  do_storage_config : @Effect.Provided[@AgentStorageCloudflare.DoStorageConfig]
  durable_agent_runtime : @Effect.Provided[@Agent.DurableAgentRuntime]
  durable_alarm_service : @Effect.Provided[DurableAlarmService]
  message_delivery_store : @Effect.Provided[@Agent.MessageDeliveryStore]
  run_storage : @Effect.Provided[@Agent.RunStorage]
  settlement_publisher : @Effect.Provided[@Agent.SettlementPublisher]
  sql_client : @Effect.Provided[@Sql.SqlClient]
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  submission_ledger : @Effect.Provided[@Agent.SubmissionLedger]
  thread_maintenance : @Effect.Provided[ThreadMaintenance]
  thread_mutation_gate : @Effect.Provided[ThreadMutationGate]
  thread_object_ports : @Effect.Provided[ThreadObjectPorts]
  thread_projection_maintenance : @Effect.Provided[
    @Agent.ThreadProjectionMaintenance,
  ]
  thread_publication : @Effect.Provided[ThreadPublication]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
  wake_scheduler : @Effect.Provided[@Agent.WakeScheduler]
}

///|
pub impl @AgentStorageCloudflare.HasDoStorageConfig for ThreadObjectProvided with fn do_storage_config_cap(
  self,
) {
  self.do_storage_config
}

///|
pub impl @Agent.HasDurableAgentRuntime for ThreadObjectProvided with fn durable_agent_runtime_cap(
  self,
) {
  self.durable_agent_runtime
}

///|
pub impl HasDurableAlarmService for ThreadObjectProvided with fn durable_alarm_service_cap(
  self,
) {
  self.durable_alarm_service
}

///|
pub impl @Agent.HasMessageDeliveryStore for ThreadObjectProvided with fn message_delivery_store_cap(
  self,
) {
  self.message_delivery_store
}

///|
pub impl @Agent.HasRunStorage for ThreadObjectProvided with fn run_storage_cap(
  self,
) {
  self.run_storage
}

///|
pub impl @Agent.HasSettlementPublisher for ThreadObjectProvided with fn settlement_publisher_cap(
  self,
) {
  self.settlement_publisher
}

///|
pub impl @Sql.HasSqlClient for ThreadObjectProvided with fn sql_client_cap(self) {
  self.sql_client
}

///|
pub impl @Agent.HasStorageOwner for ThreadObjectProvided with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasSubmissionLedger for ThreadObjectProvided with fn submission_ledger_cap(
  self,
) {
  self.submission_ledger
}

///|
pub impl HasThreadMaintenance for ThreadObjectProvided with fn thread_maintenance_cap(
  self,
) {
  self.thread_maintenance
}

///|
pub impl HasThreadMutationGate for ThreadObjectProvided with fn thread_mutation_gate_cap(
  self,
) {
  self.thread_mutation_gate
}

///|
pub impl HasThreadObjectPorts for ThreadObjectProvided with fn thread_object_ports_cap(
  self,
) {
  self.thread_object_ports
}

///|
pub impl @Agent.HasThreadProjectionMaintenance for ThreadObjectProvided with fn thread_projection_maintenance_cap(
  self,
) {
  self.thread_projection_maintenance
}

///|
pub impl HasThreadPublication for ThreadObjectProvided with fn thread_publication_cap(
  self,
) {
  self.thread_publication
}

///|
pub impl @Agent.HasThreadReader for ThreadObjectProvided with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for ThreadObjectProvided with fn thread_store_cap(
  self,
) {
  self.thread_store
}

///|
pub impl @Agent.HasWakeScheduler for ThreadObjectProvided with fn wake_scheduler_cap(
  self,
) {
  self.wake_scheduler
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `CloudflareDurableRuntimeConfig`, `ThreadObjectIdentity`, `ThreadObjectPlacement`, `@Agent.DurableRuntimeConfig`, `@Crypto.Digest`, `@Crypto.SecureRandom`, `@AgentStorageCloudflare.DoStorageFailpoint`, `@Agent.DurableRuntimeFailpoint`, `ThreadMaintenanceFailpoint`, `@Agent.RunContextPreparation`, `@Agent.RunToolAuthorization`, `@Agent.ToolReconciler`.
#warnings("-struct_never_constructed")
pub struct ThreadObjectProvided2 {
  cloudflare_durable_runtime_config : @Effect.Provided[
    CloudflareDurableRuntimeConfig,
  ]
  thread_object_identity : @Effect.Provided[ThreadObjectIdentity]
  thread_object_placement : @Effect.Provided[ThreadObjectPlacement]
  durable_runtime_config : @Effect.Provided[@Agent.DurableRuntimeConfig]
  digest : @Effect.Provided[@Crypto.Digest]
  secure_random : @Effect.Provided[@Crypto.SecureRandom]
  do_storage_failpoint : @Effect.Provided[
    @AgentStorageCloudflare.DoStorageFailpoint,
  ]
  durable_runtime_failpoint : @Effect.Provided[@Agent.DurableRuntimeFailpoint]
  thread_maintenance_failpoint : @Effect.Provided[ThreadMaintenanceFailpoint]
  run_context_preparation : @Effect.Provided[@Agent.RunContextPreparation]
  run_tool_authorization : @Effect.Provided[@Agent.RunToolAuthorization]
  tool_reconciler : @Effect.Provided[@Agent.ToolReconciler]
}

///|
pub impl HasCloudflareDurableRuntimeConfig for ThreadObjectProvided2 with fn cloudflare_durable_runtime_config_cap(
  self,
) {
  self.cloudflare_durable_runtime_config
}

///|
pub impl HasThreadObjectIdentity for ThreadObjectProvided2 with fn thread_object_identity_cap(
  self,
) {
  self.thread_object_identity
}

///|
pub impl HasThreadObjectPlacement for ThreadObjectProvided2 with fn thread_object_placement_cap(
  self,
) {
  self.thread_object_placement
}

///|
pub impl @Agent.HasDurableRuntimeConfig for ThreadObjectProvided2 with fn durable_runtime_config_cap(
  self,
) {
  self.durable_runtime_config
}

///|
pub impl @Crypto.HasDigest for ThreadObjectProvided2 with fn digest_cap(self) {
  self.digest
}

///|
pub impl @Crypto.HasSecureRandom for ThreadObjectProvided2 with fn secure_random_cap(
  self,
) {
  self.secure_random
}

///|
pub impl @AgentStorageCloudflare.HasDoStorageFailpoint for ThreadObjectProvided2 with fn do_storage_failpoint_cap(
  self,
) {
  self.do_storage_failpoint
}

///|
pub impl @Agent.HasDurableRuntimeFailpoint for ThreadObjectProvided2 with fn durable_runtime_failpoint_cap(
  self,
) {
  self.durable_runtime_failpoint
}

///|
pub impl HasThreadMaintenanceFailpoint for ThreadObjectProvided2 with fn thread_maintenance_failpoint_cap(
  self,
) {
  self.thread_maintenance_failpoint
}

///|
pub impl @Agent.HasRunContextPreparation for ThreadObjectProvided2 with fn run_context_preparation_cap(
  self,
) {
  self.run_context_preparation
}

///|
pub impl @Agent.HasRunToolAuthorization for ThreadObjectProvided2 with fn run_tool_authorization_cap(
  self,
) {
  self.run_tool_authorization
}

///|
pub impl @Agent.HasToolReconciler for ThreadObjectProvided2 with fn tool_reconciler_cap(
  self,
) {
  self.tool_reconciler
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `CloudflareDurableRuntimeConfig`, `@Crypto.Digest`, `@AgentStorageCloudflare.DoStorageFailpoint`, `@Agent.DurableRuntimeConfig`, `@Agent.DurableRuntimeFailpoint`, `@Agent.RunContextPreparation`, `@Agent.RunToolAuthorization`, `@Crypto.SecureRandom`, `ThreadMaintenanceFailpoint`, `ThreadObjectPlacement`, `@Agent.ToolReconciler`.
#warnings("-struct_never_constructed")
pub struct ThreadObjectProvided3 {
  cloudflare_durable_runtime_config : @Effect.Provided[
    CloudflareDurableRuntimeConfig,
  ]
  digest : @Effect.Provided[@Crypto.Digest]
  do_storage_failpoint : @Effect.Provided[
    @AgentStorageCloudflare.DoStorageFailpoint,
  ]
  durable_runtime_config : @Effect.Provided[@Agent.DurableRuntimeConfig]
  durable_runtime_failpoint : @Effect.Provided[@Agent.DurableRuntimeFailpoint]
  run_context_preparation : @Effect.Provided[@Agent.RunContextPreparation]
  run_tool_authorization : @Effect.Provided[@Agent.RunToolAuthorization]
  secure_random : @Effect.Provided[@Crypto.SecureRandom]
  thread_maintenance_failpoint : @Effect.Provided[ThreadMaintenanceFailpoint]
  thread_object_placement : @Effect.Provided[ThreadObjectPlacement]
  tool_reconciler : @Effect.Provided[@Agent.ToolReconciler]
}

///|
pub impl HasCloudflareDurableRuntimeConfig for ThreadObjectProvided3 with fn cloudflare_durable_runtime_config_cap(
  self,
) {
  self.cloudflare_durable_runtime_config
}

///|
pub impl @Crypto.HasDigest for ThreadObjectProvided3 with fn digest_cap(self) {
  self.digest
}

///|
pub impl @AgentStorageCloudflare.HasDoStorageFailpoint for ThreadObjectProvided3 with fn do_storage_failpoint_cap(
  self,
) {
  self.do_storage_failpoint
}

///|
pub impl @Agent.HasDurableRuntimeConfig for ThreadObjectProvided3 with fn durable_runtime_config_cap(
  self,
) {
  self.durable_runtime_config
}

///|
pub impl @Agent.HasDurableRuntimeFailpoint for ThreadObjectProvided3 with fn durable_runtime_failpoint_cap(
  self,
) {
  self.durable_runtime_failpoint
}

///|
pub impl @Agent.HasRunContextPreparation for ThreadObjectProvided3 with fn run_context_preparation_cap(
  self,
) {
  self.run_context_preparation
}

///|
pub impl @Agent.HasRunToolAuthorization for ThreadObjectProvided3 with fn run_tool_authorization_cap(
  self,
) {
  self.run_tool_authorization
}

///|
pub impl @Crypto.HasSecureRandom for ThreadObjectProvided3 with fn secure_random_cap(
  self,
) {
  self.secure_random
}

///|
pub impl HasThreadMaintenanceFailpoint for ThreadObjectProvided3 with fn thread_maintenance_failpoint_cap(
  self,
) {
  self.thread_maintenance_failpoint
}

///|
pub impl HasThreadObjectPlacement for ThreadObjectProvided3 with fn thread_object_placement_cap(
  self,
) {
  self.thread_object_placement
}

///|
pub impl @Agent.HasToolReconciler for ThreadObjectProvided3 with fn tool_reconciler_cap(
  self,
) {
  self.tool_reconciler
}
