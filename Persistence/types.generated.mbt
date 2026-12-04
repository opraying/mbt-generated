// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Persistence. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type AdaptiveConsumeResult

///|
/// Read the `delay` field of `AdaptiveConsumeResult`.
///
/// - **Upstream**: `effect/persistence/RateLimiter.AdaptiveConsumeResult.delay`
/// - **TS Signature**: `delay: Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#AdaptiveConsumeResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L518
pub fn AdaptiveConsumeResult::delay(
  self : AdaptiveConsumeResult,
) -> @Effect.Duration {
  ffi_get_adaptive_consume_result_delay(self).cast()
}

///|
/// Read the `epoch` field of `AdaptiveConsumeResult`.
///
/// - **Upstream**: `effect/persistence/RateLimiter.AdaptiveConsumeResult.epoch`
/// - **TS Signature**: `epoch: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#AdaptiveConsumeResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L595
pub fn AdaptiveConsumeResult::epoch(self : AdaptiveConsumeResult) -> Double {
  ffi_get_adaptive_consume_result_epoch(self)
}

///|
/// Read the `phase` field of `AdaptiveConsumeResult`.
///
/// - **Upstream**: `effect/persistence/RateLimiter.AdaptiveConsumeResult.phase`
/// - **TS Signature**: `phase: AdaptivePhase`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/persistence/RateLimiter#AdaptiveConsumeResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/persistence/RateLimiter.ts#L600
pub fn AdaptiveConsumeResult::phase(
  self : AdaptiveConsumeResult,
) -> AdaptivePhase {
  AdaptivePhase::from_string(ffi_get_adaptive_consume_result_phase(self).cast()).unwrap_or(
    AdaptivePhase::Cooldown,
  )
}

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type CircuitBreakerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type MakeStringOptions

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type Outcome

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueMakeStorageSqlResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueMakeStoreRedisResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueMakeStoreSqlResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistedQueueStoreTakeResult

///|
/// Read the `id` field of `PersistedQueueStoreTakeResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/persistence/PersistedQueue.PersistedQueueStore.take` (`id: string`).
pub fn PersistedQueueStoreTakeResult::id(
  self : PersistedQueueStoreTakeResult,
) -> String {
  ffi_get_persisted_queue_store_take_result_id(self)
}

///|
/// Read the `attempts` field of `PersistedQueueStoreTakeResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/persistence/PersistedQueue.PersistedQueueStore.take` (`attempts: number`).
pub fn PersistedQueueStoreTakeResult::attempts(
  self : PersistedQueueStoreTakeResult,
) -> Double {
  ffi_get_persisted_queue_store_take_result_attempts(self)
}

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type PersistencePersistedQueue

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RateLimiterMakeStoreRedisResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RateLimiterOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RedisEvalOut

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RedisMakeResult

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type RedisOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type Script

///|
/// - **Extension**: Generated opaque handle for `Persistence`.
#external
pub type Storage

///|
/// String-literal union `AdaptivePhase` from `effect/persistence/RateLimiter`.
///
/// - **Extension**: Generated named string-union enum for `Persistence`.
#derive(Eq, @debug.Debug)
pub(all) enum AdaptivePhase {
  Cooldown
  Inactive
  Learned
  Learning
}

///|
pub extend AdaptivePhase with Eq::{equal, not_equal}

///|
pub extend AdaptivePhase with @debug.Debug::{to_repr}

///|
pub impl Show for AdaptivePhase with fn output(self, logger) {
  let s = match self {
    Cooldown => "cooldown"
    Inactive => "inactive"
    Learned => "learned"
    Learning => "learning"
  }
  logger.write_string(s)
}

///|
pub extend AdaptivePhase with Show::{to_string, output}

///|
/// Parse an upstream string literal into `AdaptivePhase`.
///
/// - **Extension**: Generated enum string parser.
pub fn AdaptivePhase::from_string(s : String) -> AdaptivePhase? {
  match s {
    "cooldown" => Some(Cooldown)
    "inactive" => Some(Inactive)
    "learned" => Some(Learned)
    "learning" => Some(Learning)
    _ => None
  }
}
