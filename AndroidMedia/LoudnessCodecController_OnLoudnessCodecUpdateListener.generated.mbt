/// Listener used for receiving asynchronous loudness metadata updates.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController.OnLoudnessCodecUpdateListener>
/// java: android.media.LoudnessCodecController$OnLoudnessCodecUpdateListener
pub struct LoudnessCodecController_OnLoudnessCodecUpdateListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LoudnessCodecController_OnLoudnessCodecUpdateListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LoudnessCodecController_OnLoudnessCodecUpdateListener with from_jobject(obj) {
  LoudnessCodecController_OnLoudnessCodecUpdateListener(obj)
}

pub impl @JniRuntime.JavaObject for LoudnessCodecController_OnLoudnessCodecUpdateListener with static_class_name() {
  Some(b"android/media/LoudnessCodecController$OnLoudnessCodecUpdateListener")
}

pub impl Eq for LoudnessCodecController_OnLoudnessCodecUpdateListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LoudnessCodecController_OnLoudnessCodecUpdateListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LoudnessCodecController_OnLoudnessCodecUpdateListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LoudnessCodecController_OnLoudnessCodecUpdateListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LoudnessCodecController_OnLoudnessCodecUpdateListener with Eq::{equal, not_equal}

pub extend LoudnessCodecController_OnLoudnessCodecUpdateListener with Hash::{hash_combine, hash}

pub extend LoudnessCodecController_OnLoudnessCodecUpdateListener with Show::{output, to_string}

pub impl @debug.Debug for LoudnessCodecController_OnLoudnessCodecUpdateListener with to_repr(self) {
  @debug.Repr::opaque_("LoudnessCodecController_OnLoudnessCodecUpdateListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend LoudnessCodecController_OnLoudnessCodecUpdateListener with @debug.Debug::{to_repr}

pub(open) trait IsLoudnessCodecController_OnLoudnessCodecUpdateListener {
  as_loudness_codec_controller_on_loudness_codec_update_listener(Self) -> LoudnessCodecController_OnLoudnessCodecUpdateListener
}

pub impl IsLoudnessCodecController_OnLoudnessCodecUpdateListener for LoudnessCodecController_OnLoudnessCodecUpdateListener with as_loudness_codec_controller_on_loudness_codec_update_listener(self) {
  self
}

pub extend LoudnessCodecController_OnLoudnessCodecUpdateListener with IsLoudnessCodecController_OnLoudnessCodecUpdateListener::{as_loudness_codec_controller_on_loudness_codec_update_listener}

pub impl @JavaLang.IsObject for LoudnessCodecController_OnLoudnessCodecUpdateListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LoudnessCodecController_OnLoudnessCodecUpdateListener with @JavaLang.IsObject::{as_object}

let m_loudness_codec_controller_on_loudness_codec_update_listener__on_loudness_codec_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/LoudnessCodecController$OnLoudnessCodecUpdateListener", b"onLoudnessCodecUpdate", b"(Landroid/media/MediaCodec;Landroid/os/Bundle;)Landroid/os/Bundle;", false)
/// Contains the MediaCodec key/values that can be set directly to configure the loudness of the handle's corresponding decoder (see `MediaCodec#setParameters(Bundle)`).
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/LoudnessCodecController.OnLoudnessCodecUpdateListener#onLoudnessCodecUpdate(android.media.MediaCodec,%20android.os.Bundle)>
pub fn[T0 : IsMediaCodec, T1 : @AndroidOs.IsBundle] LoudnessCodecController_OnLoudnessCodecUpdateListener::on_loudness_codec_update(self : LoudnessCodecController_OnLoudnessCodecUpdateListener, media_codec : T0, codec_values : T1) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_loudness_codec_controller_on_loudness_codec_update_listener__on_loudness_codec_update.borrow_args(2)
  let held0 = media_codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  let held1 = codec_values.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_loudness_codec_controller_on_loudness_codec_update_listener__on_loudness_codec_update.invoke_obj(self.0, args)
  m_loudness_codec_controller_on_loudness_codec_update_listener__on_loudness_codec_update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}
pub fn LoudnessCodecController_OnLoudnessCodecUpdateListener::on_loudness_codec_update_available() -> Bool {
  @JniRuntime.api_available(35)
}

pub fn[T : @JniRuntime.JavaObject] LoudnessCodecController_OnLoudnessCodecUpdateListener::cast(obj : T) -> LoudnessCodecController_OnLoudnessCodecUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

