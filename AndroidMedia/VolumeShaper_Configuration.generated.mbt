///|
/// The `VolumeShaper.Configuration` class contains curve and duration information.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration>
/// java: android.media.VolumeShaper$Configuration
pub struct VolumeShaper_Configuration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Configuration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Configuration with fn from_jobject(
  obj,
) {
  VolumeShaper_Configuration(obj)
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Configuration with fn static_class_name() {
  Some(b"android/media/VolumeShaper$Configuration")
}

///|
pub impl Eq for VolumeShaper_Configuration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VolumeShaper_Configuration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VolumeShaper_Configuration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VolumeShaper_Configuration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VolumeShaper_Configuration with Eq::{equal, not_equal}

///|
pub extend VolumeShaper_Configuration with Hash::{hash_combine, hash}

///|
pub extend VolumeShaper_Configuration with Show::{output, to_string}

///|
pub impl @debug.Debug for VolumeShaper_Configuration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VolumeShaper_Configuration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VolumeShaper_Configuration with @debug.Debug::{to_repr}

///|
pub(open) trait IsVolumeShaper_Configuration {
  fn as_volume_shaper_configuration(Self) -> VolumeShaper_Configuration
}

///|
pub impl IsVolumeShaper_Configuration for VolumeShaper_Configuration with fn as_volume_shaper_configuration(
  self,
) {
  self
}

///|
pub extend VolumeShaper_Configuration with IsVolumeShaper_Configuration::{
  as_volume_shaper_configuration,
}

///|
pub impl @AndroidOs.IsParcelable for VolumeShaper_Configuration with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VolumeShaper_Configuration with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for VolumeShaper_Configuration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VolumeShaper_Configuration with @JavaLang.IsObject::{as_object}

///|
let f_volume_shaper_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Configuration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/VolumeShaper$Configuration;>;
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#CREATOR>
pub fn VolumeShaper_Configuration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_volume_shaper_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_volume_shaper_configuration__cubic_ramp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Configuration", b"CUBIC_RAMP", b"Landroid/media/VolumeShaper$Configuration;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#CUBIC_RAMP>
pub fn VolumeShaper_Configuration::get_cubic_ramp() -> VolumeShaper_Configuration? {
  match f_volume_shaper_configuration__cubic_ramp.get_static_obj() {
    None => None
    Some(obj) => Some(VolumeShaper_Configuration::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#INTERPOLATOR_TYPE_CUBIC>
pub const VolumeShaper_Configuration_INTERPOLATOR_TYPE_CUBIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#INTERPOLATOR_TYPE_CUBIC_MONOTONIC>
pub const VolumeShaper_Configuration_INTERPOLATOR_TYPE_CUBIC_MONOTONIC : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#INTERPOLATOR_TYPE_LINEAR>
pub const VolumeShaper_Configuration_INTERPOLATOR_TYPE_LINEAR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#INTERPOLATOR_TYPE_STEP>
pub const VolumeShaper_Configuration_INTERPOLATOR_TYPE_STEP : Int32 = 0

///|
let f_volume_shaper_configuration__linear_ramp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Configuration", b"LINEAR_RAMP", b"Landroid/media/VolumeShaper$Configuration;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#LINEAR_RAMP>
pub fn VolumeShaper_Configuration::get_linear_ramp() -> VolumeShaper_Configuration? {
  match f_volume_shaper_configuration__linear_ramp.get_static_obj() {
    None => None
    Some(obj) => Some(VolumeShaper_Configuration::from_jobject(obj))
  }
}

///|
let f_volume_shaper_configuration__scurve_ramp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Configuration", b"SCURVE_RAMP", b"Landroid/media/VolumeShaper$Configuration;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#SCURVE_RAMP>
pub fn VolumeShaper_Configuration::get_scurve_ramp() -> VolumeShaper_Configuration? {
  match f_volume_shaper_configuration__scurve_ramp.get_static_obj() {
    None => None
    Some(obj) => Some(VolumeShaper_Configuration::from_jobject(obj))
  }
}

///|
let f_volume_shaper_configuration__sine_ramp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Configuration", b"SINE_RAMP", b"Landroid/media/VolumeShaper$Configuration;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#SINE_RAMP>
pub fn VolumeShaper_Configuration::get_sine_ramp() -> VolumeShaper_Configuration? {
  match f_volume_shaper_configuration__sine_ramp.get_static_obj() {
    None => None
    Some(obj) => Some(VolumeShaper_Configuration::from_jobject(obj))
  }
}

///|
let m_volume_shaper_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#describeContents()>
pub fn VolumeShaper_Configuration::describe_contents(
  self : VolumeShaper_Configuration,
) -> Int32 {
  let value = m_volume_shaper_configuration__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_volume_shaper_configuration__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"getDuration", b"()J", false,
)

///|
/// Returns the duration of the volume shape in milliseconds.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#getDuration()>
pub fn VolumeShaper_Configuration::duration(
  self : VolumeShaper_Configuration,
) -> Int64 {
  let value = m_volume_shaper_configuration__duration.invoke_i64_0(self.0)
  value
}

///|
let m_volume_shaper_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VolumeShaper_Configuration::equals(
  self : VolumeShaper_Configuration,
  o : T,
) -> Bool {
  let value = m_volume_shaper_configuration__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_volume_shaper_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#hashCode()>
pub fn VolumeShaper_Configuration::hash_code(
  self : VolumeShaper_Configuration,
) -> Int32 {
  let value = m_volume_shaper_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_volume_shaper_configuration__interpolator_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"getInterpolatorType", b"()I", false,
)

///|
/// Returns the interpolator type.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#getInterpolatorType()>
pub fn VolumeShaper_Configuration::interpolator_type(
  self : VolumeShaper_Configuration,
) -> Int32 {
  let value = m_volume_shaper_configuration__interpolator_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_volume_shaper_configuration__maximum_curve_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"getMaximumCurvePoints", b"()I",
  true,
)

///|
/// Returns the maximum number of curve points allowed for `VolumeShaper.Builder#setCurve(float[], float[])`.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#getMaximumCurvePoints()>
pub fn VolumeShaper_Configuration::maximum_curve_points() -> Int32 {
  let value = m_volume_shaper_configuration__maximum_curve_points.invoke_static_i32_0()
  value
}

///|
let m_volume_shaper_configuration__times : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"getTimes", b"()[F", false,
)

///|
/// Returns the times (x) coordinate array of the volume curve points.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#getTimes()>
pub fn VolumeShaper_Configuration::times(
  self : VolumeShaper_Configuration,
) -> @JniRuntime.JFloatArray? {
  let value = m_volume_shaper_configuration__times.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_volume_shaper_configuration__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#toString()>
pub fn VolumeShaper_Configuration::to_string_(
  self : VolumeShaper_Configuration,
) -> String? {
  let value = m_volume_shaper_configuration__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_volume_shaper_configuration__volumes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"getVolumes", b"()[F", false,
)

///|
/// Returns the volumes (y) coordinate array of the volume curve points.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#getVolumes()>
pub fn VolumeShaper_Configuration::volumes(
  self : VolumeShaper_Configuration,
) -> @JniRuntime.JFloatArray? {
  let value = m_volume_shaper_configuration__volumes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_volume_shaper_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VolumeShaper_Configuration::write_to_parcel(
  self : VolumeShaper_Configuration,
  dest : T,
  flags : Int32,
) -> Unit {
  m_volume_shaper_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VolumeShaper_Configuration::cast(
  obj : T,
) -> VolumeShaper_Configuration? {
  @JniRuntime.cast(obj.as_jobject())
}
