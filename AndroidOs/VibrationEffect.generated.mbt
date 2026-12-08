///|
/// A VibrationEffect describes a haptic effect to be performed by a `Vibrator`.
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect>
/// java: android.os.VibrationEffect
pub struct VibrationEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VibrationEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VibrationEffect with fn from_jobject(obj) {
  VibrationEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for VibrationEffect with fn static_class_name() {
  Some(b"android/os/VibrationEffect")
}

///|
pub impl Eq for VibrationEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VibrationEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VibrationEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VibrationEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VibrationEffect with Eq::{equal, not_equal}

///|
pub extend VibrationEffect with Hash::{hash_combine, hash}

///|
pub extend VibrationEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for VibrationEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VibrationEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VibrationEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsVibrationEffect {
  fn as_vibration_effect(Self) -> VibrationEffect
}

///|
pub impl IsVibrationEffect for VibrationEffect with fn as_vibration_effect(self) {
  self
}

///|
pub extend VibrationEffect with IsVibrationEffect::{as_vibration_effect}

///|
pub impl IsParcelable for VibrationEffect with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend VibrationEffect with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for VibrationEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VibrationEffect with @JavaLang.IsObject::{as_object}

///|
let f_vibration_effect__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/VibrationEffect", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/VibrationEffect;>;
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#CREATOR>
pub fn VibrationEffect::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_vibration_effect__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#DEFAULT_AMPLITUDE>
pub const VibrationEffect_DEFAULT_AMPLITUDE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#EFFECT_CLICK>
pub const VibrationEffect_EFFECT_CLICK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#EFFECT_DOUBLE_CLICK>
pub const VibrationEffect_EFFECT_DOUBLE_CLICK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#EFFECT_HEAVY_CLICK>
pub const VibrationEffect_EFFECT_HEAVY_CLICK : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#EFFECT_TICK>
pub const VibrationEffect_EFFECT_TICK : Int32 = 2

///|
let m_vibration_effect__create_one_shot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect", b"createOneShot", b"(JI)Landroid/os/VibrationEffect;",
  true,
)

///|
/// Create a one shot vibration.
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#createOneShot(long,%20int)>
pub fn VibrationEffect::create_one_shot(
  milliseconds : Int64,
  amplitude : Int32,
) -> VibrationEffect? {
  let args = m_vibration_effect__create_one_shot.borrow_args(2)
  args.set_i64(0, milliseconds)
  args.set_i32(1, amplitude)
  let value = m_vibration_effect__create_one_shot.invoke_static_obj(args)
  m_vibration_effect__create_one_shot.release_args()
  match value {
    None => None
    Some(obj) => Some(VibrationEffect::from_jobject(obj))
  }
}

///|
let m_vibration_effect__create_predefined : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect", b"createPredefined", b"(I)Landroid/os/VibrationEffect;",
  true,
)

///|
/// Create a predefined vibration effect.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#createPredefined(int)>
pub fn VibrationEffect::create_predefined(
  effect_id : Int32,
) -> VibrationEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_vibration_effect__create_predefined.invoke_static_obj_i32(
    effect_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationEffect::from_jobject(obj)
  }
}

///|
pub fn VibrationEffect::create_predefined_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_vibration_effect__create_waveform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect", b"createWaveform", b"([JI)Landroid/os/VibrationEffect;",
  true,
)

///|
/// Create a waveform vibration, using only off/on transitions at the provided time intervals, and potentially repeating.
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#createWaveform(long[],%20int)>
pub fn VibrationEffect::create_waveform(
  timings : @JniRuntime.JLongArray,
  repeat : Int32,
) -> VibrationEffect? {
  let args = m_vibration_effect__create_waveform.borrow_args(2)
  let held0 = timings.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, repeat)
  let value = m_vibration_effect__create_waveform.invoke_static_obj(args)
  m_vibration_effect__create_waveform.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(VibrationEffect::from_jobject(obj))
  }
}

///|
let m_vibration_effect__create_waveform_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect", b"createWaveform", b"([J[II)Landroid/os/VibrationEffect;",
  true,
)

///|
/// Create a waveform vibration.
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#createWaveform(long[],%20int[],%20int)>
pub fn VibrationEffect::create_waveform_array_int_int(
  timings : @JniRuntime.JLongArray,
  amplitudes : @JniRuntime.JIntArray,
  repeat : Int32,
) -> VibrationEffect? {
  let args = m_vibration_effect__create_waveform_array_int_int.borrow_args(3)
  let held0 = timings.as_jobject()
  args.set_obj(0, held0)
  let held1 = amplitudes.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, repeat)
  let value = m_vibration_effect__create_waveform_array_int_int.invoke_static_obj(
    args,
  )
  m_vibration_effect__create_waveform_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(VibrationEffect::from_jobject(obj))
  }
}

///|
let m_vibration_effect__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#describeContents()>
pub fn VibrationEffect::describe_contents(self : VibrationEffect) -> Int32 {
  let value = m_vibration_effect__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_vibration_effect__start_composition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect", b"startComposition", b"()Landroid/os/VibrationEffect$Composition;",
  true,
)

///|
/// Start composing a haptic effect.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect#startComposition()>
pub fn VibrationEffect::start_composition() -> VibrationEffect_Composition raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_effect__start_composition.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationEffect_Composition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationEffect_Composition::from_jobject(obj)
  }
}

///|
pub fn VibrationEffect::start_composition_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VibrationEffect::cast(
  obj : T,
) -> VibrationEffect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Flatten this object in to a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] VibrationEffect::write_to_parcel(
  self : VibrationEffect,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_parcelable().write_to_parcel(dest, flags)
}
