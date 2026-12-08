///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo>
/// java: android.view.accessibility.AccessibilityNodeInfo$RangeInfo
pub struct AccessibilityNodeInfo_RangeInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_RangeInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_RangeInfo with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_RangeInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_RangeInfo with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeInfo$RangeInfo")
}

///|
pub impl Eq for AccessibilityNodeInfo_RangeInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_RangeInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_RangeInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_RangeInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_RangeInfo with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfo_RangeInfo with Hash::{hash_combine, hash}

///|
pub extend AccessibilityNodeInfo_RangeInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_RangeInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_RangeInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_RangeInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeInfo_RangeInfo {
  fn as_accessibility_node_info_range_info(Self) -> AccessibilityNodeInfo_RangeInfo
}

///|
pub impl IsAccessibilityNodeInfo_RangeInfo for AccessibilityNodeInfo_RangeInfo with fn as_accessibility_node_info_range_info(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_RangeInfo with IsAccessibilityNodeInfo_RangeInfo::{
  as_accessibility_node_info_range_info,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_RangeInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_RangeInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#RANGE_TYPE_FLOAT>
pub const AccessibilityNodeInfo_RangeInfo_RANGE_TYPE_FLOAT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#RANGE_TYPE_INT>
pub const AccessibilityNodeInfo_RangeInfo_RANGE_TYPE_INT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#RANGE_TYPE_PERCENT>
pub const AccessibilityNodeInfo_RangeInfo_RANGE_TYPE_PERCENT : Int32 = 2

///|
let m_accessibility_node_info_range_info__current : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$RangeInfo", b"getCurrent", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#getCurrent()>
pub fn AccessibilityNodeInfo_RangeInfo::current(
  self : AccessibilityNodeInfo_RangeInfo,
) -> Float {
  let value = m_accessibility_node_info_range_info__current.invoke_f32_0(self.0)
  value
}

///|
let m_accessibility_node_info_range_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$RangeInfo", b"getType", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#getType()>
pub fn AccessibilityNodeInfo_RangeInfo::get_type(
  self : AccessibilityNodeInfo_RangeInfo,
) -> Int32 {
  let value = m_accessibility_node_info_range_info__get_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_range_info__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$RangeInfo", b"getMax", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#getMax()>
pub fn AccessibilityNodeInfo_RangeInfo::max(
  self : AccessibilityNodeInfo_RangeInfo,
) -> Float {
  let value = m_accessibility_node_info_range_info__max.invoke_f32_0(self.0)
  value
}

///|
let m_accessibility_node_info_range_info__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$RangeInfo", b"getMin", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#getMin()>
pub fn AccessibilityNodeInfo_RangeInfo::min(
  self : AccessibilityNodeInfo_RangeInfo,
) -> Float {
  let value = m_accessibility_node_info_range_info__min.invoke_f32_0(self.0)
  value
}

///|
let m_accessibility_node_info_range_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$RangeInfo", b"<init>", b"(IFFF)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#RangeInfo(int,%20float,%20float,%20float)>
pub fn AccessibilityNodeInfo_RangeInfo::new(
  type_ : Int32,
  min : Float,
  max : Float,
  current : Float,
) -> AccessibilityNodeInfo_RangeInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_accessibility_node_info_range_info__new.borrow_args(4)
  args.set_i32(0, type_)
  args.set_f32(1, min)
  args.set_f32(2, max)
  args.set_f32(3, current)
  let made = m_accessibility_node_info_range_info__new.invoke_new(args)
  m_accessibility_node_info_range_info__new.release_args()
  match made {
    Some(obj) => AccessibilityNodeInfo_RangeInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_RangeInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityNodeInfo_RangeInfo::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_range_info__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$RangeInfo", b"obtain", b"(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.RangeInfo#obtain(int,%20float,%20float,%20float)>
pub fn AccessibilityNodeInfo_RangeInfo::obtain(
  type_ : Int32,
  min : Float,
  max : Float,
  current : Float,
) -> AccessibilityNodeInfo_RangeInfo? {
  let args = m_accessibility_node_info_range_info__obtain.borrow_args(4)
  args.set_i32(0, type_)
  args.set_f32(1, min)
  args.set_f32(2, max)
  args.set_f32(3, current)
  let value = m_accessibility_node_info_range_info__obtain.invoke_static_obj(
    args,
  )
  m_accessibility_node_info_range_info__obtain.release_args()
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo_RangeInfo::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_RangeInfo::cast(
  obj : T,
) -> AccessibilityNodeInfo_RangeInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
