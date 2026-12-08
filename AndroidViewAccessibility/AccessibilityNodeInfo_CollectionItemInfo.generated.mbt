///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo>
/// java: android.view.accessibility.AccessibilityNodeInfo$CollectionItemInfo
pub struct AccessibilityNodeInfo_CollectionItemInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionItemInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionItemInfo with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_CollectionItemInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionItemInfo with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo")
}

///|
pub impl Eq for AccessibilityNodeInfo_CollectionItemInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_CollectionItemInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_CollectionItemInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_CollectionItemInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_CollectionItemInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeInfo_CollectionItemInfo {
  fn as_accessibility_node_info_collection_item_info(Self) -> AccessibilityNodeInfo_CollectionItemInfo
}

///|
pub impl IsAccessibilityNodeInfo_CollectionItemInfo for AccessibilityNodeInfo_CollectionItemInfo with fn as_accessibility_node_info_collection_item_info(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo with IsAccessibilityNodeInfo_CollectionItemInfo::{
  as_accessibility_node_info_collection_item_info,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_CollectionItemInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_node_info_collection_item_info__column_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"getColumnIndex",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#getColumnIndex()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::column_index(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> Int32 {
  let value = m_accessibility_node_info_collection_item_info__column_index.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_item_info__column_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"getColumnSpan",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#getColumnSpan()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::column_span(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> Int32 {
  let value = m_accessibility_node_info_collection_item_info__column_span.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_item_info__column_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"getColumnTitle",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#getColumnTitle()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::column_title(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info_collection_item_info__column_title.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo::column_title_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info__is_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"isHeading",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#isHeading()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::is_heading(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> Bool {
  let value = m_accessibility_node_info_collection_item_info__is_heading.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_item_info__is_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"isSelected",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#isSelected()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::is_selected(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> Bool {
  let value = m_accessibility_node_info_collection_item_info__is_selected.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_item_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"<init>",
  b"(IIIIZ)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#CollectionItemInfo(int,%20int,%20int,%20int,%20boolean)>
pub fn AccessibilityNodeInfo_CollectionItemInfo::new(
  row_index : Int32,
  row_span : Int32,
  column_index : Int32,
  column_span : Int32,
  heading : Bool,
) -> AccessibilityNodeInfo_CollectionItemInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_accessibility_node_info_collection_item_info__new.borrow_args(5)
  args.set_i32(0, row_index)
  args.set_i32(1, row_span)
  args.set_i32(2, column_index)
  args.set_i32(3, column_span)
  args.set_bool(4, heading)
  let made = m_accessibility_node_info_collection_item_info__new.invoke_new(
    args,
  )
  m_accessibility_node_info_collection_item_info__new.release_args()
  match made {
    Some(obj) => AccessibilityNodeInfo_CollectionItemInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_collection_item_info__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"<init>",
  b"(IIIIZZ)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#CollectionItemInfo(int,%20int,%20int,%20int,%20boolean,%20boolean)>
pub fn AccessibilityNodeInfo_CollectionItemInfo::new_bool(
  row_index : Int32,
  row_span : Int32,
  column_index : Int32,
  column_span : Int32,
  heading : Bool,
  selected : Bool,
) -> AccessibilityNodeInfo_CollectionItemInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_accessibility_node_info_collection_item_info__new_bool.borrow_args(
    6,
  )
  args.set_i32(0, row_index)
  args.set_i32(1, row_span)
  args.set_i32(2, column_index)
  args.set_i32(3, column_span)
  args.set_bool(4, heading)
  args.set_bool(5, selected)
  let made = m_accessibility_node_info_collection_item_info__new_bool.invoke_new(
    args,
  )
  m_accessibility_node_info_collection_item_info__new_bool.release_args()
  match made {
    Some(obj) => AccessibilityNodeInfo_CollectionItemInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo::new_bool_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_collection_item_info__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"obtain",
  b"(IIIIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#obtain(int,%20int,%20int,%20int,%20boolean)>
pub fn AccessibilityNodeInfo_CollectionItemInfo::obtain(
  row_index : Int32,
  row_span : Int32,
  column_index : Int32,
  column_span : Int32,
  heading : Bool,
) -> AccessibilityNodeInfo_CollectionItemInfo? {
  let args = m_accessibility_node_info_collection_item_info__obtain.borrow_args(
    5,
  )
  args.set_i32(0, row_index)
  args.set_i32(1, row_span)
  args.set_i32(2, column_index)
  args.set_i32(3, column_span)
  args.set_bool(4, heading)
  let value = m_accessibility_node_info_collection_item_info__obtain.invoke_static_obj(
    args,
  )
  m_accessibility_node_info_collection_item_info__obtain.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_CollectionItemInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info_collection_item_info__obtain_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"obtain",
  b"(IIIIZZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#obtain(int,%20int,%20int,%20int,%20boolean,%20boolean)>
pub fn AccessibilityNodeInfo_CollectionItemInfo::obtain_bool(
  row_index : Int32,
  row_span : Int32,
  column_index : Int32,
  column_span : Int32,
  heading : Bool,
  selected : Bool,
) -> AccessibilityNodeInfo_CollectionItemInfo? {
  let args = m_accessibility_node_info_collection_item_info__obtain_bool.borrow_args(
    6,
  )
  args.set_i32(0, row_index)
  args.set_i32(1, row_span)
  args.set_i32(2, column_index)
  args.set_i32(3, column_span)
  args.set_bool(4, heading)
  args.set_bool(5, selected)
  let value = m_accessibility_node_info_collection_item_info__obtain_bool.invoke_static_obj(
    args,
  )
  m_accessibility_node_info_collection_item_info__obtain_bool.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_CollectionItemInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info_collection_item_info__row_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"getRowIndex",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#getRowIndex()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::row_index(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> Int32 {
  let value = m_accessibility_node_info_collection_item_info__row_index.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_item_info__row_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"getRowSpan",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#getRowSpan()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::row_span(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> Int32 {
  let value = m_accessibility_node_info_collection_item_info__row_span.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_collection_item_info__row_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo", b"getRowTitle",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo#getRowTitle()>
pub fn AccessibilityNodeInfo_CollectionItemInfo::row_title(
  self : AccessibilityNodeInfo_CollectionItemInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info_collection_item_info__row_title.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo::row_title_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_CollectionItemInfo::cast(
  obj : T,
) -> AccessibilityNodeInfo_CollectionItemInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
