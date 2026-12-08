///|
/// A CombinedVibration describes a combination of haptic effects to be performed by one or more `Vibrator Vibrators`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration>
/// java: android.os.CombinedVibration
pub struct CombinedVibration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CombinedVibration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CombinedVibration with fn from_jobject(obj) {
  CombinedVibration(obj)
}

///|
pub impl @JniRuntime.JavaObject for CombinedVibration with fn static_class_name() {
  Some(b"android/os/CombinedVibration")
}

///|
pub impl Eq for CombinedVibration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CombinedVibration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CombinedVibration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CombinedVibration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CombinedVibration with Eq::{equal, not_equal}

///|
pub extend CombinedVibration with Hash::{hash_combine, hash}

///|
pub extend CombinedVibration with Show::{output, to_string}

///|
pub impl @debug.Debug for CombinedVibration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CombinedVibration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CombinedVibration with @debug.Debug::{to_repr}

///|
pub(open) trait IsCombinedVibration {
  fn as_combined_vibration(Self) -> CombinedVibration
}

///|
pub impl IsCombinedVibration for CombinedVibration with fn as_combined_vibration(
  self,
) {
  self
}

///|
pub extend CombinedVibration with IsCombinedVibration::{as_combined_vibration}

///|
pub impl IsParcelable for CombinedVibration with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend CombinedVibration with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CombinedVibration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CombinedVibration with @JavaLang.IsObject::{as_object}

///|
let f_combined_vibration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/CombinedVibration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/CombinedVibration;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration#CREATOR>
pub fn CombinedVibration::get_creator() -> Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_combined_vibration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn CombinedVibration::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_combined_vibration__create_parallel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CombinedVibration", b"createParallel", b"(Landroid/os/VibrationEffect;)Landroid/os/CombinedVibration;",
  true,
)

///|
/// Create a vibration that plays a single effect in parallel on all vibrators.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration#createParallel(android.os.VibrationEffect)>
pub fn[T : IsVibrationEffect] CombinedVibration::create_parallel(
  effect : T,
) -> CombinedVibration raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_combined_vibration__create_parallel.invoke_static_obj_obj(
    effect.as_vibration_effect().as_jobject(),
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
pub fn CombinedVibration::create_parallel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_combined_vibration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CombinedVibration", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration#describeContents()>
pub fn CombinedVibration::describe_contents(
  self : CombinedVibration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_combined_vibration__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn CombinedVibration::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_combined_vibration__start_parallel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CombinedVibration", b"startParallel", b"()Landroid/os/CombinedVibration$ParallelCombination;",
  true,
)

///|
/// Start creating a vibration that plays effects in parallel on one or more vibrators.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/CombinedVibration#startParallel()>
pub fn CombinedVibration::start_parallel() -> CombinedVibration_ParallelCombination raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_combined_vibration__start_parallel.invoke_static_obj_0()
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
pub fn CombinedVibration::start_parallel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] CombinedVibration::cast(
  obj : T,
) -> CombinedVibration? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Flatten this object in to a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] CombinedVibration::write_to_parcel(
  self : CombinedVibration,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_parcelable().write_to_parcel(dest, flags)
}
