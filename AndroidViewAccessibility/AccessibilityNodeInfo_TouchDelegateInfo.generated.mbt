///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo>
/// java: android.view.accessibility.AccessibilityNodeInfo$TouchDelegateInfo
pub struct AccessibilityNodeInfo_TouchDelegateInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_TouchDelegateInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_TouchDelegateInfo with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_TouchDelegateInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_TouchDelegateInfo with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo")
}

///|
pub impl Eq for AccessibilityNodeInfo_TouchDelegateInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_TouchDelegateInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_TouchDelegateInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_TouchDelegateInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_TouchDelegateInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeInfo_TouchDelegateInfo {
  fn as_accessibility_node_info_touch_delegate_info(Self) -> AccessibilityNodeInfo_TouchDelegateInfo
}

///|
pub impl IsAccessibilityNodeInfo_TouchDelegateInfo for AccessibilityNodeInfo_TouchDelegateInfo with fn as_accessibility_node_info_touch_delegate_info(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with IsAccessibilityNodeInfo_TouchDelegateInfo::{
  as_accessibility_node_info_touch_delegate_info,
}

///|
pub impl @AndroidOs.IsParcelable for AccessibilityNodeInfo_TouchDelegateInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_TouchDelegateInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_TouchDelegateInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_accessibility_node_info_touch_delegate_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo", b"CREATOR",
  b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo#CREATOR>
pub fn AccessibilityNodeInfo_TouchDelegateInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_accessibility_node_info_touch_delegate_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_TouchDelegateInfo::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info_touch_delegate_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo#describeContents()>
pub fn AccessibilityNodeInfo_TouchDelegateInfo::describe_contents(
  self : AccessibilityNodeInfo_TouchDelegateInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_accessibility_node_info_touch_delegate_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_TouchDelegateInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info_touch_delegate_info__get_region_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo", b"getRegionAt",
  b"(I)Landroid/graphics/Region;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo#getRegionAt(int)>
pub fn AccessibilityNodeInfo_TouchDelegateInfo::get_region_at(
  self : AccessibilityNodeInfo_TouchDelegateInfo,
  index : Int32,
) -> @AndroidGraphics.Region raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_accessibility_node_info_touch_delegate_info__get_region_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Region::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Region::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_TouchDelegateInfo::get_region_at_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info_touch_delegate_info__get_target_for_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo", b"getTargetForRegion",
  b"(Landroid/graphics/Region;)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo#getTargetForRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] AccessibilityNodeInfo_TouchDelegateInfo::get_target_for_region(
  self : AccessibilityNodeInfo_TouchDelegateInfo,
  region : T,
) -> AccessibilityNodeInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_accessibility_node_info_touch_delegate_info__get_target_for_region.invoke_obj_obj(
    self.0,
    region.as_region().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_TouchDelegateInfo::get_target_for_region_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info_touch_delegate_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo", b"<init>",
  b"(Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/util/Map<Landroid/graphics/Region;Landroid/view/View;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo#TouchDelegateInfo(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] AccessibilityNodeInfo_TouchDelegateInfo::new(
  target_map : T,
) -> AccessibilityNodeInfo_TouchDelegateInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_accessibility_node_info_touch_delegate_info__new.invoke_new_obj(
    target_map.as_map().as_jobject(),
  )
  match made {
    Some(obj) => AccessibilityNodeInfo_TouchDelegateInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_TouchDelegateInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AccessibilityNodeInfo_TouchDelegateInfo::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info_touch_delegate_info__region_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo", b"getRegionCount",
  b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo#getRegionCount()>
pub fn AccessibilityNodeInfo_TouchDelegateInfo::region_count(
  self : AccessibilityNodeInfo_TouchDelegateInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_accessibility_node_info_touch_delegate_info__region_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_TouchDelegateInfo::region_count_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info_touch_delegate_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.TouchDelegateInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AccessibilityNodeInfo_TouchDelegateInfo::write_to_parcel(
  self : AccessibilityNodeInfo_TouchDelegateInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_accessibility_node_info_touch_delegate_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AccessibilityNodeInfo_TouchDelegateInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_TouchDelegateInfo::cast(
  obj : T,
) -> AccessibilityNodeInfo_TouchDelegateInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
