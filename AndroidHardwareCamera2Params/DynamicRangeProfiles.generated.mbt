///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles>
/// java: android.hardware.camera2.params.DynamicRangeProfiles
pub struct DynamicRangeProfiles(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicRangeProfiles with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicRangeProfiles with fn from_jobject(
  obj,
) {
  DynamicRangeProfiles(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicRangeProfiles with fn static_class_name() {
  Some(b"android/hardware/camera2/params/DynamicRangeProfiles")
}

///|
pub impl Eq for DynamicRangeProfiles with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicRangeProfiles with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicRangeProfiles with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicRangeProfiles with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicRangeProfiles with Eq::{equal, not_equal}

///|
pub extend DynamicRangeProfiles with Hash::{hash_combine, hash}

///|
pub extend DynamicRangeProfiles with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicRangeProfiles with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicRangeProfiles",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicRangeProfiles with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicRangeProfiles {
  fn as_dynamic_range_profiles(Self) -> DynamicRangeProfiles
}

///|
pub impl IsDynamicRangeProfiles for DynamicRangeProfiles with fn as_dynamic_range_profiles(
  self,
) {
  self
}

///|
pub extend DynamicRangeProfiles with IsDynamicRangeProfiles::{
  as_dynamic_range_profiles,
}

///|
pub impl @JavaLang.IsObject for DynamicRangeProfiles with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicRangeProfiles with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_10B_HDR_OEM>
pub const DynamicRangeProfiles_DOLBY_VISION_10B_HDR_OEM : Int64 = 64L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_10B_HDR_OEM_PO>
pub const DynamicRangeProfiles_DOLBY_VISION_10B_HDR_OEM_PO : Int64 = 128L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_10B_HDR_REF>
pub const DynamicRangeProfiles_DOLBY_VISION_10B_HDR_REF : Int64 = 16L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_10B_HDR_REF_PO>
pub const DynamicRangeProfiles_DOLBY_VISION_10B_HDR_REF_PO : Int64 = 32L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_8B_HDR_OEM>
pub const DynamicRangeProfiles_DOLBY_VISION_8B_HDR_OEM : Int64 = 1024L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_8B_HDR_OEM_PO>
pub const DynamicRangeProfiles_DOLBY_VISION_8B_HDR_OEM_PO : Int64 = 2048L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_8B_HDR_REF>
pub const DynamicRangeProfiles_DOLBY_VISION_8B_HDR_REF : Int64 = 256L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DOLBY_VISION_8B_HDR_REF_PO>
pub const DynamicRangeProfiles_DOLBY_VISION_8B_HDR_REF_PO : Int64 = 512L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#HDR10>
pub const DynamicRangeProfiles_HDR10 : Int64 = 4L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#HDR10_PLUS>
pub const DynamicRangeProfiles_HDR10_PLUS : Int64 = 8L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#HLG10>
pub const DynamicRangeProfiles_HLG10 : Int64 = 2L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#PUBLIC_MAX>
pub const DynamicRangeProfiles_PUBLIC_MAX : Int64 = 4096L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#STANDARD>
pub const DynamicRangeProfiles_STANDARD : Int64 = 1L

///|
let m_dynamic_range_profiles__get_profile_capture_request_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DynamicRangeProfiles", b"getProfileCaptureRequestConstraints",
  b"(J)Ljava/util/Set;", false,
)

///|
/// signature: (J)Ljava/util/Set<Ljava/lang/Long;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#getProfileCaptureRequestConstraints(long)>
pub fn DynamicRangeProfiles::get_profile_capture_request_constraints(
  self : DynamicRangeProfiles,
  profile : Int64,
) -> @JavaUtil.Set[@JavaLang.Long] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_dynamic_range_profiles__get_profile_capture_request_constraints.invoke_obj_i64(
    self.0,
    profile,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn DynamicRangeProfiles::get_profile_capture_request_constraints_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_dynamic_range_profiles__is_extra_latency_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DynamicRangeProfiles", b"isExtraLatencyPresent",
  b"(J)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#isExtraLatencyPresent(long)>
pub fn DynamicRangeProfiles::is_extra_latency_present(
  self : DynamicRangeProfiles,
  profile : Int64,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_dynamic_range_profiles__is_extra_latency_present.borrow_args(1)
  args.set_i64(0, profile)
  let value = m_dynamic_range_profiles__is_extra_latency_present.invoke_bool(
    self.0,
    args,
  )
  m_dynamic_range_profiles__is_extra_latency_present.release_args()
  value
}

///|
pub fn DynamicRangeProfiles::is_extra_latency_present_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_dynamic_range_profiles__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DynamicRangeProfiles", b"<init>", b"([J)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#DynamicRangeProfiles(long[])>
pub fn DynamicRangeProfiles::new(
  elements : @JniRuntime.JLongArray,
) -> DynamicRangeProfiles raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_dynamic_range_profiles__new.invoke_new_obj(elements.as_jobject())
  match made {
    Some(obj) => DynamicRangeProfiles::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicRangeProfiles::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DynamicRangeProfiles::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_dynamic_range_profiles__supported_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DynamicRangeProfiles", b"getSupportedProfiles",
  b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/Long;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DynamicRangeProfiles#getSupportedProfiles()>
pub fn DynamicRangeProfiles::supported_profiles(
  self : DynamicRangeProfiles,
) -> @JavaUtil.Set[@JavaLang.Long] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_dynamic_range_profiles__supported_profiles.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn DynamicRangeProfiles::supported_profiles_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicRangeProfiles::cast(
  obj : T,
) -> DynamicRangeProfiles? {
  @JniRuntime.cast(obj.as_jobject())
}
