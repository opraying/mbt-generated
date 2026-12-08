///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo>
/// java: android.view.accessibility.AccessibilityNodeInfo$CollectionInfo
pub struct AccessibilityNodeInfo_CollectionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionInfo with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_CollectionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionInfo with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo")
}

///|
pub impl Eq for AccessibilityNodeInfo_CollectionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_CollectionInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_CollectionInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfo_CollectionInfo with Hash::{hash_combine, hash}

///|
pub extend AccessibilityNodeInfo_CollectionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_CollectionInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_CollectionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeInfo_CollectionInfo {
  fn as_accessibility_node_info_collection_info(Self) -> AccessibilityNodeInfo_CollectionInfo
}

///|
pub impl IsAccessibilityNodeInfo_CollectionInfo for AccessibilityNodeInfo_CollectionInfo with fn as_accessibility_node_info_collection_info(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo with IsAccessibilityNodeInfo_CollectionInfo::{
  as_accessibility_node_info_collection_info,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_CollectionInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#SELECTION_MODE_MULTIPLE>
pub const AccessibilityNodeInfo_CollectionInfo_SELECTION_MODE_MULTIPLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#SELECTION_MODE_NONE>
pub const AccessibilityNodeInfo_CollectionInfo_SELECTION_MODE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#SELECTION_MODE_SINGLE>
pub const AccessibilityNodeInfo_CollectionInfo_SELECTION_MODE_SINGLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#UNDEFINED>
pub const AccessibilityNodeInfo_CollectionInfo_UNDEFINED : Int32 = -1

///|
let m_accessibility_node_info_collection_info__column_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"getColumnCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#getColumnCount()>
pub fn AccessibilityNodeInfo_CollectionInfo::column_count(
  self : AccessibilityNodeInfo_CollectionInfo,
) -> Int32 {
  let value = m_accessibility_node_info_collection_info__column_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_info__important_for_accessibility_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"getImportantForAccessibilityItemCount",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#getImportantForAccessibilityItemCount()>
pub fn AccessibilityNodeInfo_CollectionInfo::important_for_accessibility_item_count(
  self : AccessibilityNodeInfo_CollectionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info__important_for_accessibility_item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo::important_for_accessibility_item_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info__is_hierarchical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"isHierarchical",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#isHierarchical()>
pub fn AccessibilityNodeInfo_CollectionInfo::is_hierarchical(
  self : AccessibilityNodeInfo_CollectionInfo,
) -> Bool {
  let value = m_accessibility_node_info_collection_info__is_hierarchical.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_info__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"getItemCount",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#getItemCount()>
pub fn AccessibilityNodeInfo_CollectionInfo::item_count(
  self : AccessibilityNodeInfo_CollectionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info__item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo::item_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"<init>",
  b"(IIZ)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#CollectionInfo(int,%20int,%20boolean)>
pub fn AccessibilityNodeInfo_CollectionInfo::new(
  row_count : Int32,
  column_count : Int32,
  hierarchical : Bool,
) -> AccessibilityNodeInfo_CollectionInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_accessibility_node_info_collection_info__new.borrow_args(3)
  args.set_i32(0, row_count)
  args.set_i32(1, column_count)
  args.set_bool(2, hierarchical)
  let made = m_accessibility_node_info_collection_info__new.invoke_new(args)
  m_accessibility_node_info_collection_info__new.release_args()
  match made {
    Some(obj) => AccessibilityNodeInfo_CollectionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_collection_info__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"<init>",
  b"(IIZI)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#CollectionInfo(int,%20int,%20boolean,%20int)>
pub fn AccessibilityNodeInfo_CollectionInfo::new_int(
  row_count : Int32,
  column_count : Int32,
  hierarchical : Bool,
  selection_mode : Int32,
) -> AccessibilityNodeInfo_CollectionInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_accessibility_node_info_collection_info__new_int.borrow_args(4)
  args.set_i32(0, row_count)
  args.set_i32(1, column_count)
  args.set_bool(2, hierarchical)
  args.set_i32(3, selection_mode)
  let made = m_accessibility_node_info_collection_info__new_int.invoke_new(args)
  m_accessibility_node_info_collection_info__new_int.release_args()
  match made {
    Some(obj) => AccessibilityNodeInfo_CollectionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo::new_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_collection_info__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"obtain",
  b"(IIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#obtain(int,%20int,%20boolean)>
pub fn AccessibilityNodeInfo_CollectionInfo::obtain(
  row_count : Int32,
  column_count : Int32,
  hierarchical : Bool,
) -> AccessibilityNodeInfo_CollectionInfo? {
  let args = m_accessibility_node_info_collection_info__obtain.borrow_args(3)
  args.set_i32(0, row_count)
  args.set_i32(1, column_count)
  args.set_bool(2, hierarchical)
  let value = m_accessibility_node_info_collection_info__obtain.invoke_static_obj(
    args,
  )
  m_accessibility_node_info_collection_info__obtain.release_args()
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo_CollectionInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info_collection_info__obtain_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"obtain",
  b"(IIZI)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#obtain(int,%20int,%20boolean,%20int)>
pub fn AccessibilityNodeInfo_CollectionInfo::obtain_int(
  row_count : Int32,
  column_count : Int32,
  hierarchical : Bool,
  selection_mode : Int32,
) -> AccessibilityNodeInfo_CollectionInfo? {
  let args = m_accessibility_node_info_collection_info__obtain_int.borrow_args(
    4,
  )
  args.set_i32(0, row_count)
  args.set_i32(1, column_count)
  args.set_bool(2, hierarchical)
  args.set_i32(3, selection_mode)
  let value = m_accessibility_node_info_collection_info__obtain_int.invoke_static_obj(
    args,
  )
  m_accessibility_node_info_collection_info__obtain_int.release_args()
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo_CollectionInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info_collection_info__row_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"getRowCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#getRowCount()>
pub fn AccessibilityNodeInfo_CollectionInfo::row_count(
  self : AccessibilityNodeInfo_CollectionInfo,
) -> Int32 {
  let value = m_accessibility_node_info_collection_info__row_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_info__selection_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo", b"getSelectionMode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo#getSelectionMode()>
pub fn AccessibilityNodeInfo_CollectionInfo::selection_mode(
  self : AccessibilityNodeInfo_CollectionInfo,
) -> Int32 {
  let value = m_accessibility_node_info_collection_info__selection_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_CollectionInfo::cast(
  obj : T,
) -> AccessibilityNodeInfo_CollectionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
