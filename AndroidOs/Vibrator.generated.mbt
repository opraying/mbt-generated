/// Class that operates the vibrator on the device.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator>
/// java: android.os.Vibrator
pub struct Vibrator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Vibrator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Vibrator with from_jobject(obj) {
  Vibrator(obj)
}

pub impl @JniRuntime.JavaObject for Vibrator with static_class_name() {
  Some(b"android/os/Vibrator")
}

pub impl Eq for Vibrator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Vibrator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Vibrator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Vibrator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Vibrator with Eq::{equal, not_equal}

pub extend Vibrator with Hash::{hash_combine, hash}

pub extend Vibrator with Show::{output, to_string}

pub impl @debug.Debug for Vibrator with to_repr(self) {
  @debug.Repr::opaque_("Vibrator", @debug.Repr::literal(self.0.to_string()))
}

pub extend Vibrator with @debug.Debug::{to_repr}

pub(open) trait IsVibrator {
  as_vibrator(Self) -> Vibrator
}

pub impl IsVibrator for Vibrator with as_vibrator(self) {
  self
}

pub extend Vibrator with IsVibrator::{as_vibrator}

pub impl @JavaLang.IsObject for Vibrator with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Vibrator with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/os/Vibrator#VIBRATION_EFFECT_SUPPORT_NO>
pub const Vibrator_VIBRATION_EFFECT_SUPPORT_NO : Int = 2

/// Docs: <https://developer.android.com/reference/android/os/Vibrator#VIBRATION_EFFECT_SUPPORT_UNKNOWN>
pub const Vibrator_VIBRATION_EFFECT_SUPPORT_UNKNOWN : Int = 0

/// Docs: <https://developer.android.com/reference/android/os/Vibrator#VIBRATION_EFFECT_SUPPORT_YES>
pub const Vibrator_VIBRATION_EFFECT_SUPPORT_YES : Int = 1

let m_vibrator__are_all_effects_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"areAllEffectsSupported", b"([I)I", false)
/// Query whether the vibrator supports all the given effects.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#areAllEffectsSupported(int[])>
pub fn Vibrator::are_all_effects_supported(self : Vibrator, effect_ids : @JniRuntime.JIntArray) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibrator__are_all_effects_supported.invoke_i32_obj(self.0, effect_ids.as_jobject())
  value
}
pub fn Vibrator::are_all_effects_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_vibrator__are_all_primitives_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"areAllPrimitivesSupported", b"([I)Z", false)
/// Query whether the vibrator supports all of the given primitives.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#areAllPrimitivesSupported(int[])>
pub fn Vibrator::are_all_primitives_supported(self : Vibrator, primitive_ids : @JniRuntime.JIntArray) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibrator__are_all_primitives_supported.invoke_bool_obj(self.0, primitive_ids.as_jobject())
  value
}
pub fn Vibrator::are_all_primitives_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_vibrator__are_effects_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"areEffectsSupported", b"([I)[I", false)
/// Query whether the vibrator natively supports the given effects.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#areEffectsSupported(int[])>
pub fn Vibrator::are_effects_supported(self : Vibrator, effect_ids : @JniRuntime.JIntArray) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibrator__are_effects_supported.invoke_obj_obj(self.0, effect_ids.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}
pub fn Vibrator::are_effects_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_vibrator__are_primitives_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"arePrimitivesSupported", b"([I)[Z", false)
/// Query whether the vibrator supports the given primitives.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#arePrimitivesSupported(int[])>
pub fn Vibrator::are_primitives_supported(self : Vibrator, primitive_ids : @JniRuntime.JIntArray) -> @JniRuntime.JBooleanArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibrator__are_primitives_supported.invoke_obj_obj(self.0, primitive_ids.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JBooleanArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JBooleanArray::from_jobject(obj)
  }
}
pub fn Vibrator::are_primitives_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_vibrator__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"cancel", b"()V", false)
/// Turn the vibrator off.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#cancel()>
pub fn Vibrator::cancel(self : Vibrator) -> Unit {
  m_vibrator__cancel.invoke_void_0(self.0)
}

let m_vibrator__get_primitive_durations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"getPrimitiveDurations", b"([I)[I", false)
/// Query the estimated durations of the given primitives.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#getPrimitiveDurations(int[])>
pub fn Vibrator::get_primitive_durations(self : Vibrator, primitive_ids : @JniRuntime.JIntArray) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_vibrator__get_primitive_durations.invoke_obj_obj(self.0, primitive_ids.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}
pub fn Vibrator::get_primitive_durations_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_vibrator__has_amplitude_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"hasAmplitudeControl", b"()Z", false)
/// Check whether the vibrator has amplitude control.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#hasAmplitudeControl()>
pub fn Vibrator::has_amplitude_control(self : Vibrator) -> Bool {
  let value = m_vibrator__has_amplitude_control.invoke_bool_0(self.0)
  value
}

let m_vibrator__has_vibrator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"hasVibrator", b"()Z", false)
/// Check whether the hardware has a vibrator.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#hasVibrator()>
pub fn Vibrator::has_vibrator(self : Vibrator) -> Bool {
  let value = m_vibrator__has_vibrator.invoke_bool_0(self.0)
  value
}

let m_vibrator__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"getId", b"()I", false)
/// Return the ID of this vibrator.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#getId()>
pub fn Vibrator::id(self : Vibrator) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_vibrator__id.invoke_i32_0(self.0)
  value
}
pub fn Vibrator::id_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_vibrator__q_factor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"getQFactor", b"()F", false)
/// Gets the Q factor of the vibrator.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#getQFactor()>
pub fn Vibrator::q_factor(self : Vibrator) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_vibrator__q_factor.invoke_f32_0(self.0)
  value
}
pub fn Vibrator::q_factor_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_vibrator__resonant_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"getResonantFrequency", b"()F", false)
/// Gets the resonant frequency of the vibrator, if applicable.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#getResonantFrequency()>
pub fn Vibrator::resonant_frequency(self : Vibrator) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_vibrator__resonant_frequency.invoke_f32_0(self.0)
  value
}
pub fn Vibrator::resonant_frequency_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_vibrator__vibrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"vibrate", b"(J)V", false)
/// Vibrate constantly for the specified period of time.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#vibrate(long)>
pub fn Vibrator::vibrate(self : Vibrator, milliseconds : Int64) -> Unit {
  m_vibrator__vibrate.invoke_void_i64(self.0, milliseconds)
}

let m_vibrator__vibrate_array_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"vibrate", b"([JI)V", false)
/// Vibrate with a given pattern.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#vibrate(long[],%20int)>
pub fn Vibrator::vibrate_array_long_int(self : Vibrator, pattern : @JniRuntime.JLongArray, repeat : Int) -> Unit {
  let args = m_vibrator__vibrate_array_long_int.borrow_args(2)
  let held0 = pattern.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, repeat)
  m_vibrator__vibrate_array_long_int.invoke_void(self.0, args)
  m_vibrator__vibrate_array_long_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_vibrator__vibrate_array_long_int_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"vibrate", b"([JILandroid/media/AudioAttributes;)V", false)
/// Vibrate with a given pattern.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#vibrate(long[],%20int,%20android.media.AudioAttributes)>
pub fn Vibrator::vibrate_array_long_int_audio_attributes(self : Vibrator, pattern : @JniRuntime.JLongArray, repeat : Int, attributes : @JniRuntime.JObject) -> Unit {
  let args = m_vibrator__vibrate_array_long_int_audio_attributes.borrow_args(3)
  let held0 = pattern.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, repeat)
  let held2 = attributes.as_jobject()
  args.set_obj(2, held2)
  m_vibrator__vibrate_array_long_int_audio_attributes.invoke_void(self.0, args)
  m_vibrator__vibrate_array_long_int_audio_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

let m_vibrator__vibrate_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"vibrate", b"(JLandroid/media/AudioAttributes;)V", false)
/// Vibrate constantly for the specified period of time.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#vibrate(long,%20android.media.AudioAttributes)>
pub fn Vibrator::vibrate_audio_attributes(self : Vibrator, milliseconds : Int64, attributes : @JniRuntime.JObject) -> Unit {
  let args = m_vibrator__vibrate_audio_attributes.borrow_args(2)
  args.set_i64(0, milliseconds)
  let held1 = attributes.as_jobject()
  args.set_obj(1, held1)
  m_vibrator__vibrate_audio_attributes.invoke_void(self.0, args)
  m_vibrator__vibrate_audio_attributes.release_args()
  @JniRuntime.keepalive(held1)
}

let m_vibrator__vibrate_vibration_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"vibrate", b"(Landroid/os/VibrationEffect;)V", false)
/// Vibrate with a given effect.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#vibrate(android.os.VibrationEffect)>
pub fn[T : IsVibrationEffect] Vibrator::vibrate_vibration_effect(self : Vibrator, vibe : T) -> Unit {
  m_vibrator__vibrate_vibration_effect.invoke_void_obj(self.0, vibe.as_vibration_effect().as_jobject())
}

let m_vibrator__vibrate_vibration_effect_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"vibrate", b"(Landroid/os/VibrationEffect;Landroid/media/AudioAttributes;)V", false)
/// Vibrate with a given effect.
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#vibrate(android.os.VibrationEffect,%20android.media.AudioAttributes)>
pub fn[T : IsVibrationEffect] Vibrator::vibrate_vibration_effect_audio_attributes(self : Vibrator, vibe : T, attributes : @JniRuntime.JObject) -> Unit {
  let args = m_vibrator__vibrate_vibration_effect_audio_attributes.borrow_args(2)
  let held0 = vibe.as_vibration_effect().as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_jobject()
  args.set_obj(1, held1)
  m_vibrator__vibrate_vibration_effect_audio_attributes.invoke_void(self.0, args)
  m_vibrator__vibrate_vibration_effect_audio_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_vibrator__vibrate_vibration_effect_vibration_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Vibrator", b"vibrate", b"(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V", false)
/// Vibrate with a given effect.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Vibrator#vibrate(android.os.VibrationEffect,%20android.os.VibrationAttributes)>
pub fn[T0 : IsVibrationEffect, T1 : IsVibrationAttributes] Vibrator::vibrate_vibration_effect_vibration_attributes(self : Vibrator, vibe : T0, attributes : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_vibrator__vibrate_vibration_effect_vibration_attributes.borrow_args(2)
  let held0 = vibe.as_vibration_effect().as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_vibration_attributes().as_jobject()
  args.set_obj(1, held1)
  m_vibrator__vibrate_vibration_effect_vibration_attributes.invoke_void(self.0, args)
  m_vibrator__vibrate_vibration_effect_vibration_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn Vibrator::vibrate_vibration_effect_vibration_attributes_available() -> Bool {
  @JniRuntime.api_available(33)
}

pub fn[T : @JniRuntime.JavaObject] Vibrator::cast(obj : T) -> Vibrator? {
  @JniRuntime.cast(obj.as_jobject())
}

