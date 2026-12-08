///|
/// Builder class for `VibrationAttributes` objects.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes.Builder>
/// java: android.os.VibrationAttributes$Builder
pub struct VibrationAttributes_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VibrationAttributes_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VibrationAttributes_Builder with fn from_jobject(
  obj,
) {
  VibrationAttributes_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for VibrationAttributes_Builder with fn static_class_name() {
  Some(b"android/os/VibrationAttributes$Builder")
}

///|
pub impl Eq for VibrationAttributes_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VibrationAttributes_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VibrationAttributes_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VibrationAttributes_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VibrationAttributes_Builder with Eq::{equal, not_equal}

///|
pub extend VibrationAttributes_Builder with Hash::{hash_combine, hash}

///|
pub extend VibrationAttributes_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for VibrationAttributes_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VibrationAttributes_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VibrationAttributes_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsVibrationAttributes_Builder {
  fn as_vibration_attributes_builder(Self) -> VibrationAttributes_Builder
}

///|
pub impl IsVibrationAttributes_Builder for VibrationAttributes_Builder with fn as_vibration_attributes_builder(
  self,
) {
  self
}

///|
pub extend VibrationAttributes_Builder with IsVibrationAttributes_Builder::{
  as_vibration_attributes_builder,
}

///|
pub impl @JavaLang.IsObject for VibrationAttributes_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VibrationAttributes_Builder with @JavaLang.IsObject::{as_object}

///|
let m_vibration_attributes_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes$Builder", b"build", b"()Landroid/os/VibrationAttributes;",
  false,
)

///|
/// Combines all of the attributes that have been set and returns a new `VibrationAttributes` object.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes.Builder#build()>
pub fn VibrationAttributes_Builder::build(
  self : VibrationAttributes_Builder,
) -> VibrationAttributes raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationAttributes::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationAttributes::from_jobject(obj)
  }
}

///|
pub fn VibrationAttributes_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder with the defaults.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes.Builder#Builder()>
pub fn VibrationAttributes_Builder::new() -> VibrationAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_vibration_attributes_builder__new.invoke_new_0()
  match made {
    Some(obj) => VibrationAttributes_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VibrationAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn VibrationAttributes_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes_builder__new_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes$Builder", b"<init>", b"(Landroid/media/AudioAttributes;)V",
  false,
)

///|
/// Constructs a new Builder from AudioAttributes.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes.Builder#Builder(android.media.AudioAttributes)>
pub fn VibrationAttributes_Builder::new_audio_attributes(
  audio : @JniRuntime.JObject,
) -> VibrationAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_vibration_attributes_builder__new_audio_attributes.invoke_new_obj(
    audio.as_jobject(),
  )
  match made {
    Some(obj) => VibrationAttributes_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VibrationAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn VibrationAttributes_Builder::new_audio_attributes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vibration_attributes_builder__new_vibration_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes$Builder", b"<init>", b"(Landroid/os/VibrationAttributes;)V",
  false,
)

///|
/// Constructs a new Builder from a given VibrationAttributes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes.Builder#Builder(android.os.VibrationAttributes)>
pub fn[T : IsVibrationAttributes] VibrationAttributes_Builder::new_vibration_attributes(
  vib : T?,
) -> VibrationAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match vib {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_vibration_attributes().as_jobject()
  }
  let made = m_vibration_attributes_builder__new_vibration_attributes.invoke_new_obj(
    held0,
  )
  match made {
    Some(obj) => VibrationAttributes_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VibrationAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn VibrationAttributes_Builder::new_vibration_attributes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes_builder__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes$Builder", b"setFlags", b"(II)Landroid/os/VibrationAttributes$Builder;",
  false,
)

///|
/// Sets only the flags specified in the bitmask, leaving the other supported flag values unchanged in the builder.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes.Builder#setFlags(int,%20int)>
pub fn VibrationAttributes_Builder::set_flags(
  self : VibrationAttributes_Builder,
  flags : Int32,
  mask : Int32,
) -> VibrationAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes_builder__set_flags.invoke_obj_i32_i32(
    self.0,
    flags,
    mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn VibrationAttributes_Builder::set_flags_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes_builder__set_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes$Builder", b"setUsage", b"(I)Landroid/os/VibrationAttributes$Builder;",
  false,
)

///|
/// Sets the attribute describing the type of the corresponding vibration.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes.Builder#setUsage(int)>
pub fn VibrationAttributes_Builder::set_usage(
  self : VibrationAttributes_Builder,
  usage : Int32,
) -> VibrationAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes_builder__set_usage.invoke_obj_i32(
    self.0,
    usage,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn VibrationAttributes_Builder::set_usage_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VibrationAttributes_Builder::cast(
  obj : T,
) -> VibrationAttributes_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
