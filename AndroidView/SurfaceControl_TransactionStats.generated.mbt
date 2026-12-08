///|
/// Transaction stats given to the listener registered in `SurfaceControl.Transaction#addTransactionCompletedListener`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.TransactionStats>
/// java: android.view.SurfaceControl$TransactionStats
pub struct SurfaceControl_TransactionStats(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TransactionStats with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TransactionStats with fn from_jobject(
  obj,
) {
  SurfaceControl_TransactionStats(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TransactionStats with fn static_class_name() {
  Some(b"android/view/SurfaceControl$TransactionStats")
}

///|
pub impl Eq for SurfaceControl_TransactionStats with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControl_TransactionStats with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControl_TransactionStats with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControl_TransactionStats with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControl_TransactionStats with Eq::{equal, not_equal}

///|
pub extend SurfaceControl_TransactionStats with Hash::{hash_combine, hash}

///|
pub extend SurfaceControl_TransactionStats with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceControl_TransactionStats with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceControl_TransactionStats",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControl_TransactionStats with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceControl_TransactionStats {
  fn as_surface_control_transaction_stats(Self) -> SurfaceControl_TransactionStats
}

///|
pub impl IsSurfaceControl_TransactionStats for SurfaceControl_TransactionStats with fn as_surface_control_transaction_stats(
  self,
) {
  self
}

///|
pub extend SurfaceControl_TransactionStats with IsSurfaceControl_TransactionStats::{
  as_surface_control_transaction_stats,
}

///|
pub impl @JavaLang.IsObject for SurfaceControl_TransactionStats with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControl_TransactionStats with @JavaLang.IsObject::{as_object}

///|
let m_surface_control_transaction_stats__latch_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$TransactionStats", b"getLatchTimeNanos", b"()J",
  false,
)

///|
/// Returns the timestamp (in CLOCK_MONOTONIC) of when the frame was latched by the framework and queued for presentation.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.TransactionStats#getLatchTimeNanos()>
pub fn SurfaceControl_TransactionStats::latch_time_nanos(
  self : SurfaceControl_TransactionStats,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_surface_control_transaction_stats__latch_time_nanos.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn SurfaceControl_TransactionStats::latch_time_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_surface_control_transaction_stats__present_fence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$TransactionStats", b"getPresentFence", b"()Landroid/hardware/SyncFence;",
  false,
)

///|
/// Returns a new SyncFence that signals when the transaction has been presented.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.TransactionStats#getPresentFence()>
pub fn SurfaceControl_TransactionStats::present_fence(
  self : SurfaceControl_TransactionStats,
) -> @AndroidHardware.SyncFence raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_surface_control_transaction_stats__present_fence.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardware.SyncFence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidHardware.SyncFence::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_TransactionStats::present_fence_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControl_TransactionStats::cast(
  obj : T,
) -> SurfaceControl_TransactionStats? {
  @JniRuntime.cast(obj.as_jobject())
}
