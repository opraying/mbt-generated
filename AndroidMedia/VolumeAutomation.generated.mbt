///|
/// `VolumeAutomation` defines an interface for automatic volume control of `AudioTrack` and `MediaPlayer` objects.
/// Docs: <https://developer.android.com/reference/android/media/VolumeAutomation>
/// java: android.media.VolumeAutomation
pub struct VolumeAutomation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VolumeAutomation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VolumeAutomation with fn from_jobject(obj) {
  VolumeAutomation(obj)
}

///|
pub impl @JniRuntime.JavaObject for VolumeAutomation with fn static_class_name() {
  Some(b"android/media/VolumeAutomation")
}

///|
pub impl Eq for VolumeAutomation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VolumeAutomation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VolumeAutomation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VolumeAutomation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VolumeAutomation with Eq::{equal, not_equal}

///|
pub extend VolumeAutomation with Hash::{hash_combine, hash}

///|
pub extend VolumeAutomation with Show::{output, to_string}

///|
pub impl @debug.Debug for VolumeAutomation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VolumeAutomation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VolumeAutomation with @debug.Debug::{to_repr}

///|
pub(open) trait IsVolumeAutomation {
  fn as_volume_automation(Self) -> VolumeAutomation
}

///|
pub impl IsVolumeAutomation for VolumeAutomation with fn as_volume_automation(
  self,
) {
  self
}

///|
pub extend VolumeAutomation with IsVolumeAutomation::{as_volume_automation}

///|
pub impl @JavaLang.IsObject for VolumeAutomation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VolumeAutomation with @JavaLang.IsObject::{as_object}

///|
let m_volume_automation__create_volume_shaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeAutomation", b"createVolumeShaper", b"(Landroid/media/VolumeShaper$Configuration;)Landroid/media/VolumeShaper;",
  false,
)

///|
/// Returns a `VolumeShaper` object that can be used modify the volume envelope of the player or track.
/// Docs: <https://developer.android.com/reference/android/media/VolumeAutomation#createVolumeShaper(android.media.VolumeShaper.Configuration)>
pub fn[T : IsVolumeShaper_Configuration] VolumeAutomation::create_volume_shaper(
  self : VolumeAutomation,
  configuration : T,
) -> VolumeShaper {
  let value = m_volume_automation__create_volume_shaper.invoke_obj_obj(
    self.0,
    configuration.as_volume_shaper_configuration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VolumeShaper::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VolumeAutomation::cast(
  obj : T,
) -> VolumeAutomation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.VolumeAutomation.createVolumeShaper`.
pub fn VolumeAutomation::implement(
  create_volume_shaper : (VolumeShaper_Configuration) -> VolumeShaper raise?,
) -> VolumeAutomation raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/media/VolumeAutomation"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "createVolumeShaper(Landroid/media/VolumeShaper$Configuration;)Landroid/media/VolumeShaper;" &&
      __args.length() >= 1 {
      let __a0 : VolumeShaper_Configuration = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          VolumeShaper_Configuration::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => VolumeShaper_Configuration::from_jobject(obj)
      }
      Some(create_volume_shaper(__a0).as_jobject())
    } else {
      None
    }
  })
  VolumeAutomation::from_jobject(__proxy)
}
