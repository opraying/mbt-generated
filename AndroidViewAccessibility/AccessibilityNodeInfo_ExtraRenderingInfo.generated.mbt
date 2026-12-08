///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.ExtraRenderingInfo>
/// java: android.view.accessibility.AccessibilityNodeInfo$ExtraRenderingInfo
pub struct AccessibilityNodeInfo_ExtraRenderingInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_ExtraRenderingInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_ExtraRenderingInfo with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_ExtraRenderingInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_ExtraRenderingInfo with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo")
}

///|
pub impl Eq for AccessibilityNodeInfo_ExtraRenderingInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_ExtraRenderingInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_ExtraRenderingInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_ExtraRenderingInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_ExtraRenderingInfo with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfo_ExtraRenderingInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityNodeInfo_ExtraRenderingInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_ExtraRenderingInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_ExtraRenderingInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_ExtraRenderingInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeInfo_ExtraRenderingInfo {
  fn as_accessibility_node_info_extra_rendering_info(Self) -> AccessibilityNodeInfo_ExtraRenderingInfo
}

///|
pub impl IsAccessibilityNodeInfo_ExtraRenderingInfo for AccessibilityNodeInfo_ExtraRenderingInfo with fn as_accessibility_node_info_extra_rendering_info(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_ExtraRenderingInfo with IsAccessibilityNodeInfo_ExtraRenderingInfo::{
  as_accessibility_node_info_extra_rendering_info,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_ExtraRenderingInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_ExtraRenderingInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_node_info_extra_rendering_info__layout_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo", b"getLayoutSize",
  b"()Landroid/util/Size;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.ExtraRenderingInfo#getLayoutSize()>
pub fn AccessibilityNodeInfo_ExtraRenderingInfo::layout_size(
  self : AccessibilityNodeInfo_ExtraRenderingInfo,
) -> @AndroidUtil.Size? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_accessibility_node_info_extra_rendering_info__layout_size.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Size::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_ExtraRenderingInfo::layout_size_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_extra_rendering_info__text_size_in_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo", b"getTextSizeInPx",
  b"()F", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.ExtraRenderingInfo#getTextSizeInPx()>
pub fn AccessibilityNodeInfo_ExtraRenderingInfo::text_size_in_px(
  self : AccessibilityNodeInfo_ExtraRenderingInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_accessibility_node_info_extra_rendering_info__text_size_in_px.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_ExtraRenderingInfo::text_size_in_px_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_extra_rendering_info__text_size_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo", b"getTextSizeUnit",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.ExtraRenderingInfo#getTextSizeUnit()>
pub fn AccessibilityNodeInfo_ExtraRenderingInfo::text_size_unit(
  self : AccessibilityNodeInfo_ExtraRenderingInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_accessibility_node_info_extra_rendering_info__text_size_unit.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_ExtraRenderingInfo::text_size_unit_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_ExtraRenderingInfo::cast(
  obj : T,
) -> AccessibilityNodeInfo_ExtraRenderingInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
