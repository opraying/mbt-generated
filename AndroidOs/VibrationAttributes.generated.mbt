///|
/// Encapsulates a collection of attributes describing information about a vibration.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes>
/// java: android.os.VibrationAttributes
pub struct VibrationAttributes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VibrationAttributes with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VibrationAttributes with fn from_jobject(
  obj,
) {
  VibrationAttributes(obj)
}

///|
pub impl @JniRuntime.JavaObject for VibrationAttributes with fn static_class_name() {
  Some(b"android/os/VibrationAttributes")
}

///|
pub impl Eq for VibrationAttributes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VibrationAttributes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VibrationAttributes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VibrationAttributes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VibrationAttributes with Eq::{equal, not_equal}

///|
pub extend VibrationAttributes with Hash::{hash_combine, hash}

///|
pub extend VibrationAttributes with Show::{output, to_string}

///|
pub impl @debug.Debug for VibrationAttributes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VibrationAttributes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VibrationAttributes with @debug.Debug::{to_repr}

///|
pub(open) trait IsVibrationAttributes {
  fn as_vibration_attributes(Self) -> VibrationAttributes
}

///|
pub impl IsVibrationAttributes for VibrationAttributes with fn as_vibration_attributes(
  self,
) {
  self
}

///|
pub extend VibrationAttributes with IsVibrationAttributes::{
  as_vibration_attributes,
}

///|
pub impl IsParcelable for VibrationAttributes with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend VibrationAttributes with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for VibrationAttributes with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VibrationAttributes with @JavaLang.IsObject::{as_object}

///|
let f_vibration_attributes__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/VibrationAttributes", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/VibrationAttributes;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#CREATOR>
pub fn VibrationAttributes::get_creator() -> Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_vibration_attributes__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn VibrationAttributes::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#FLAG_BYPASS_INTERRUPTION_POLICY>
pub const VibrationAttributes_FLAG_BYPASS_INTERRUPTION_POLICY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_ACCESSIBILITY>
pub const VibrationAttributes_USAGE_ACCESSIBILITY : Int32 = 66

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_ALARM>
pub const VibrationAttributes_USAGE_ALARM : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_CLASS_ALARM>
pub const VibrationAttributes_USAGE_CLASS_ALARM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_CLASS_FEEDBACK>
pub const VibrationAttributes_USAGE_CLASS_FEEDBACK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_CLASS_MASK>
pub const VibrationAttributes_USAGE_CLASS_MASK : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_CLASS_MEDIA>
pub const VibrationAttributes_USAGE_CLASS_MEDIA : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_CLASS_UNKNOWN>
pub const VibrationAttributes_USAGE_CLASS_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_COMMUNICATION_REQUEST>
pub const VibrationAttributes_USAGE_COMMUNICATION_REQUEST : Int32 = 65

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_HARDWARE_FEEDBACK>
pub const VibrationAttributes_USAGE_HARDWARE_FEEDBACK : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_MEDIA>
pub const VibrationAttributes_USAGE_MEDIA : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_NOTIFICATION>
pub const VibrationAttributes_USAGE_NOTIFICATION : Int32 = 49

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_PHYSICAL_EMULATION>
pub const VibrationAttributes_USAGE_PHYSICAL_EMULATION : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_RINGTONE>
pub const VibrationAttributes_USAGE_RINGTONE : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_TOUCH>
pub const VibrationAttributes_USAGE_TOUCH : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#USAGE_UNKNOWN>
pub const VibrationAttributes_USAGE_UNKNOWN : Int32 = 0

///|
let m_vibration_attributes__create_for_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"createForUsage", b"(I)Landroid/os/VibrationAttributes;",
  true,
)

///|
/// Creates a new `VibrationAttributes` instance with given usage.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#createForUsage(int)>
pub fn VibrationAttributes::create_for_usage(
  usage : Int32,
) -> VibrationAttributes raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vibration_attributes__create_for_usage.invoke_static_obj_i32(
    usage,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationAttributes::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationAttributes::from_jobject(obj)
  }
}

///|
pub fn VibrationAttributes::create_for_usage_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vibration_attributes__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#describeContents()>
pub fn VibrationAttributes::describe_contents(
  self : VibrationAttributes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn VibrationAttributes::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VibrationAttributes::equals(
  self : VibrationAttributes,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vibration_attributes__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn VibrationAttributes::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"getFlags", b"()I", false,
)

///|
/// Return the flags.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#getFlags()>
pub fn VibrationAttributes::flags(
  self : VibrationAttributes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes__flags.invoke_i32_0(self.0)
  value
}

///|
pub fn VibrationAttributes::flags_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#hashCode()>
pub fn VibrationAttributes::hash_code(
  self : VibrationAttributes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn VibrationAttributes::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__is_flag_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"isFlagSet", b"(I)Z", false,
)

///|
/// Check whether a flag is set
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#isFlagSet(int)>
pub fn VibrationAttributes::is_flag_set(
  self : VibrationAttributes,
  flag : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes__is_flag_set.invoke_bool_i32(self.0, flag)
  value
}

///|
pub fn VibrationAttributes::is_flag_set_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#toString()>
pub fn VibrationAttributes::to_string_(
  self : VibrationAttributes,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn VibrationAttributes::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"getUsage", b"()I", false,
)

///|
/// Return the vibration usage.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#getUsage()>
pub fn VibrationAttributes::usage(
  self : VibrationAttributes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes__usage.invoke_i32_0(self.0)
  value
}

///|
pub fn VibrationAttributes::usage_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__usage_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"getUsageClass", b"()I", false,
)

///|
/// Return the vibration usage class.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#getUsageClass()>
pub fn VibrationAttributes::usage_class(
  self : VibrationAttributes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_attributes__usage_class.invoke_i32_0(self.0)
  value
}

///|
pub fn VibrationAttributes::usage_class_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_attributes__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationAttributes", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationAttributes#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] VibrationAttributes::write_to_parcel(
  self : VibrationAttributes,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_vibration_attributes__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn VibrationAttributes::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VibrationAttributes::cast(
  obj : T,
) -> VibrationAttributes? {
  @JniRuntime.cast(obj.as_jobject())
}
