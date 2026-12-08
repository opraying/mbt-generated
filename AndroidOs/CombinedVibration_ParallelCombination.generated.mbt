///|
/// A combination of haptic effects that should be played in multiple vibrators in parallel.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration.ParallelCombination>
/// java: android.os.CombinedVibration$ParallelCombination
pub struct CombinedVibration_ParallelCombination(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CombinedVibration_ParallelCombination with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CombinedVibration_ParallelCombination with fn from_jobject(
  obj,
) {
  CombinedVibration_ParallelCombination(obj)
}

///|
pub impl @JniRuntime.JavaObject for CombinedVibration_ParallelCombination with fn static_class_name() {
  Some(b"android/os/CombinedVibration$ParallelCombination")
}

///|
pub impl Eq for CombinedVibration_ParallelCombination with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CombinedVibration_ParallelCombination with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CombinedVibration_ParallelCombination with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CombinedVibration_ParallelCombination with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CombinedVibration_ParallelCombination with Eq::{equal, not_equal}

///|
pub extend CombinedVibration_ParallelCombination with Hash::{hash_combine, hash}

///|
pub extend CombinedVibration_ParallelCombination with Show::{output, to_string}

///|
pub impl @debug.Debug for CombinedVibration_ParallelCombination with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CombinedVibration_ParallelCombination",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CombinedVibration_ParallelCombination with @debug.Debug::{to_repr}

///|
pub(open) trait IsCombinedVibration_ParallelCombination {
  fn as_combined_vibration_parallel_combination(Self) -> CombinedVibration_ParallelCombination
}

///|
pub impl IsCombinedVibration_ParallelCombination for CombinedVibration_ParallelCombination with fn as_combined_vibration_parallel_combination(
  self,
) {
  self
}

///|
pub extend CombinedVibration_ParallelCombination with IsCombinedVibration_ParallelCombination::{
  as_combined_vibration_parallel_combination,
}

///|
pub impl @JavaLang.IsObject for CombinedVibration_ParallelCombination with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CombinedVibration_ParallelCombination with @JavaLang.IsObject::{
  as_object,
}

///|
let m_combined_vibration_parallel_combination__add_vibrator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CombinedVibration$ParallelCombination", b"addVibrator", b"(ILandroid/os/VibrationEffect;)Landroid/os/CombinedVibration$ParallelCombination;",
  false,
)

///|
/// Add or replace a one shot vibration effect to be performed by the specified vibrator.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration.ParallelCombination#addVibrator(int,%20android.os.VibrationEffect)>
pub fn[T : IsVibrationEffect] CombinedVibration_ParallelCombination::add_vibrator(
  self : CombinedVibration_ParallelCombination,
  vibrator_id : Int32,
  effect : T,
) -> CombinedVibration_ParallelCombination raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_combined_vibration_parallel_combination__add_vibrator.invoke_obj_i32_obj(
    self.0,
    vibrator_id,
    effect.as_vibration_effect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CombinedVibration_ParallelCombination::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => CombinedVibration_ParallelCombination::from_jobject(obj)
  }
}

///|
pub fn CombinedVibration_ParallelCombination::add_vibrator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_combined_vibration_parallel_combination__combine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CombinedVibration$ParallelCombination", b"combine", b"()Landroid/os/CombinedVibration;",
  false,
)

///|
/// Combine all of the added effects into a `CombinedVibration`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration.ParallelCombination#combine()>
pub fn CombinedVibration_ParallelCombination::combine(
  self : CombinedVibration_ParallelCombination,
) -> CombinedVibration raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_combined_vibration_parallel_combination__combine.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CombinedVibration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CombinedVibration::from_jobject(obj)
  }
}

///|
pub fn CombinedVibration_ParallelCombination::combine_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] CombinedVibration_ParallelCombination::cast(
  obj : T,
) -> CombinedVibration_ParallelCombination? {
  @JniRuntime.cast(obj.as_jobject())
}
