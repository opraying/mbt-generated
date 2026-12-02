/// Spatializer provides access to querying capabilities and behavior of sound spatialization on the device.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer>
/// java: android.media.Spatializer
pub struct Spatializer(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Spatializer with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Spatializer with from_jobject(obj) {
  Spatializer(obj)
}

pub impl @JniRuntime.JavaObject for Spatializer with static_class_name() {
  Some(b"android/media/Spatializer")
}

pub impl Eq for Spatializer with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Spatializer with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Spatializer with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Spatializer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Spatializer with Eq::{equal, not_equal}

pub extend Spatializer with Hash::{hash_combine, hash}

pub extend Spatializer with Show::{output, to_string}

pub impl @debug.Debug for Spatializer with to_repr(self) {
  @debug.Repr::opaque_("Spatializer", @debug.Repr::literal(self.0.to_string()))
}

pub extend Spatializer with @debug.Debug::{to_repr}

pub(open) trait IsSpatializer {
  as_spatializer(Self) -> Spatializer
}

pub impl IsSpatializer for Spatializer with as_spatializer(self) {
  self
}

pub extend Spatializer with IsSpatializer::{as_spatializer}

pub impl @JavaLang.IsObject for Spatializer with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Spatializer with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/media/Spatializer#SPATIALIZER_IMMERSIVE_LEVEL_MULTICHANNEL>
pub const Spatializer_SPATIALIZER_IMMERSIVE_LEVEL_MULTICHANNEL : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/Spatializer#SPATIALIZER_IMMERSIVE_LEVEL_NONE>
pub const Spatializer_SPATIALIZER_IMMERSIVE_LEVEL_NONE : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/Spatializer#SPATIALIZER_IMMERSIVE_LEVEL_OTHER>
pub const Spatializer_SPATIALIZER_IMMERSIVE_LEVEL_OTHER : Int = -1

let m_spatializer__add_on_head_tracker_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"addOnHeadTrackerAvailableListener", b"(Ljava/util/concurrent/Executor;Landroid/media/Spatializer$OnHeadTrackerAvailableListener;)V", false)
/// Adds a listener to be notified of changes to the availability of a head tracker.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#addOnHeadTrackerAvailableListener(java.util.concurrent.Executor,%20android.media.Spatializer.OnHeadTrackerAvailableListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsSpatializer_OnHeadTrackerAvailableListener] Spatializer::add_on_head_tracker_available_listener(self : Spatializer, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_spatializer__add_on_head_tracker_available_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_spatializer_on_head_tracker_available_listener().as_jobject()
  args.set_obj(1, held1)
  m_spatializer__add_on_head_tracker_available_listener.invoke_void(self.0, args)
  m_spatializer__add_on_head_tracker_available_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn Spatializer::add_on_head_tracker_available_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_spatializer__add_on_spatializer_state_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"addOnSpatializerStateChangedListener", b"(Ljava/util/concurrent/Executor;Landroid/media/Spatializer$OnSpatializerStateChangedListener;)V", false)
/// Adds a listener to be notified of changes to the enabled state of the `Spatializer`.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#addOnSpatializerStateChangedListener(java.util.concurrent.Executor,%20android.media.Spatializer.OnSpatializerStateChangedListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsSpatializer_OnSpatializerStateChangedListener] Spatializer::add_on_spatializer_state_changed_listener(self : Spatializer, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let args = m_spatializer__add_on_spatializer_state_changed_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_spatializer_on_spatializer_state_changed_listener().as_jobject()
  args.set_obj(1, held1)
  m_spatializer__add_on_spatializer_state_changed_listener.invoke_void(self.0, args)
  m_spatializer__add_on_spatializer_state_changed_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn Spatializer::add_on_spatializer_state_changed_listener_available() -> Bool {
  @JniRuntime.api_available(32)
}

let m_spatializer__can_be_spatialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"canBeSpatialized", b"(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;)Z", false)
/// Returns whether audio of the given `AudioFormat`, played with the given `AudioAttributes` can be spatialized.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#canBeSpatialized(android.media.AudioAttributes,%20android.media.AudioFormat)>
pub fn[T0 : IsAudioAttributes, T1 : IsAudioFormat] Spatializer::can_be_spatialized(self : Spatializer, attributes : T0, format : T1) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let args = m_spatializer__can_be_spatialized.borrow_args(2)
  let held0 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(0, held0)
  let held1 = format.as_audio_format().as_jobject()
  args.set_obj(1, held1)
  let value = m_spatializer__can_be_spatialized.invoke_bool(self.0, args)
  m_spatializer__can_be_spatialized.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}
pub fn Spatializer::can_be_spatialized_available() -> Bool {
  @JniRuntime.api_available(32)
}

let m_spatializer__immersive_audio_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"getImmersiveAudioLevel", b"()I", false)
/// Return the level of support for the spatialization feature on this device.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#getImmersiveAudioLevel()>
pub fn Spatializer::immersive_audio_level(self : Spatializer) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_spatializer__immersive_audio_level.invoke_i32_0(self.0)
  value
}
pub fn Spatializer::immersive_audio_level_available() -> Bool {
  @JniRuntime.api_available(32)
}

let m_spatializer__is_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"isAvailable", b"()Z", false)
/// Returns whether spatialization is available.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#isAvailable()>
pub fn Spatializer::is_available(self : Spatializer) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_spatializer__is_available.invoke_bool_0(self.0)
  value
}
pub fn Spatializer::is_available_available() -> Bool {
  @JniRuntime.api_available(32)
}

let m_spatializer__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"isEnabled", b"()Z", false)
/// Returns whether spatialization is enabled or not.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#isEnabled()>
pub fn Spatializer::is_enabled(self : Spatializer) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_spatializer__is_enabled.invoke_bool_0(self.0)
  value
}
pub fn Spatializer::is_enabled_available() -> Bool {
  @JniRuntime.api_available(32)
}

let m_spatializer__is_head_tracker_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"isHeadTrackerAvailable", b"()Z", false)
/// Returns whether a head tracker is currently available for the audio device used by the spatializer effect.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#isHeadTrackerAvailable()>
pub fn Spatializer::is_head_tracker_available(self : Spatializer) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_spatializer__is_head_tracker_available.invoke_bool_0(self.0)
  value
}
pub fn Spatializer::is_head_tracker_available_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_spatializer__remove_on_head_tracker_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"removeOnHeadTrackerAvailableListener", b"(Landroid/media/Spatializer$OnHeadTrackerAvailableListener;)V", false)
/// Removes a previously registered listener for the availability of a head tracker.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#removeOnHeadTrackerAvailableListener(android.media.Spatializer.OnHeadTrackerAvailableListener)>
pub fn[T : IsSpatializer_OnHeadTrackerAvailableListener] Spatializer::remove_on_head_tracker_available_listener(self : Spatializer, listener : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_spatializer__remove_on_head_tracker_available_listener.invoke_void_obj(self.0, listener.as_spatializer_on_head_tracker_available_listener().as_jobject())
}
pub fn Spatializer::remove_on_head_tracker_available_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_spatializer__remove_on_spatializer_state_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/Spatializer", b"removeOnSpatializerStateChangedListener", b"(Landroid/media/Spatializer$OnSpatializerStateChangedListener;)V", false)
/// Removes a previously added listener for changes to the enabled state of the `Spatializer`.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Spatializer#removeOnSpatializerStateChangedListener(android.media.Spatializer.OnSpatializerStateChangedListener)>
pub fn[T : IsSpatializer_OnSpatializerStateChangedListener] Spatializer::remove_on_spatializer_state_changed_listener(self : Spatializer, listener : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  m_spatializer__remove_on_spatializer_state_changed_listener.invoke_void_obj(self.0, listener.as_spatializer_on_spatializer_state_changed_listener().as_jobject())
}
pub fn Spatializer::remove_on_spatializer_state_changed_listener_available() -> Bool {
  @JniRuntime.api_available(32)
}

pub fn[T : @JniRuntime.JavaObject] Spatializer::cast(obj : T) -> Spatializer? {
  @JniRuntime.cast(obj.as_jobject())
}

