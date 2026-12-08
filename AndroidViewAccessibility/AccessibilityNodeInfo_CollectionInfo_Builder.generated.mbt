///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder>
/// java: android.view.accessibility.AccessibilityNodeInfo$CollectionInfo$Builder
pub struct AccessibilityNodeInfo_CollectionInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionInfo_Builder with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_CollectionInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionInfo_Builder with fn static_class_name() {
  Some(
    b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder",
  )
}

///|
pub impl Eq for AccessibilityNodeInfo_CollectionInfo_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_CollectionInfo_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_CollectionInfo_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_CollectionInfo_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_CollectionInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityNodeInfo_CollectionInfo_Builder {
  fn as_accessibility_node_info_collection_info_builder(Self) -> AccessibilityNodeInfo_CollectionInfo_Builder
}

///|
pub impl IsAccessibilityNodeInfo_CollectionInfo_Builder for AccessibilityNodeInfo_CollectionInfo_Builder with fn as_accessibility_node_info_collection_info_builder(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo_Builder with IsAccessibilityNodeInfo_CollectionInfo_Builder::{
  as_accessibility_node_info_collection_info_builder,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_CollectionInfo_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_CollectionInfo_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_node_info_collection_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"build",
  b"()Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#build()>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::build(
  self : AccessibilityNodeInfo_CollectionInfo_Builder,
) -> AccessibilityNodeInfo_CollectionInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionInfo::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"<init>",
  b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#Builder()>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::new() -> AccessibilityNodeInfo_CollectionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_accessibility_node_info_collection_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info_builder__set_column_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"setColumnCount",
  b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#setColumnCount(int)>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_column_count(
  self : AccessibilityNodeInfo_CollectionInfo_Builder,
  column_count : Int32,
) -> AccessibilityNodeInfo_CollectionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info_builder__set_column_count.invoke_obj_i32(
    self.0,
    column_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_column_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info_builder__set_hierarchical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"setHierarchical",
  b"(Z)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#setHierarchical(boolean)>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_hierarchical(
  self : AccessibilityNodeInfo_CollectionInfo_Builder,
  hierarchical : Bool,
) -> AccessibilityNodeInfo_CollectionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_accessibility_node_info_collection_info_builder__set_hierarchical.borrow_args(
    1,
  )
  args.set_bool(0, hierarchical)
  let value = m_accessibility_node_info_collection_info_builder__set_hierarchical.invoke_obj(
    self.0,
    args,
  )
  m_accessibility_node_info_collection_info_builder__set_hierarchical.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_hierarchical_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info_builder__set_important_for_accessibility_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"setImportantForAccessibilityItemCount",
  b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#setImportantForAccessibilityItemCount(int)>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_important_for_accessibility_item_count(
  self : AccessibilityNodeInfo_CollectionInfo_Builder,
  important_for_accessibility_item_count : Int32,
) -> AccessibilityNodeInfo_CollectionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info_builder__set_important_for_accessibility_item_count.invoke_obj_i32(
    self.0,
    important_for_accessibility_item_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_important_for_accessibility_item_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info_builder__set_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"setItemCount",
  b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#setItemCount(int)>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_item_count(
  self : AccessibilityNodeInfo_CollectionInfo_Builder,
  item_count : Int32,
) -> AccessibilityNodeInfo_CollectionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info_builder__set_item_count.invoke_obj_i32(
    self.0,
    item_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_item_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info_builder__set_row_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"setRowCount",
  b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#setRowCount(int)>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_row_count(
  self : AccessibilityNodeInfo_CollectionInfo_Builder,
  row_count : Int32,
) -> AccessibilityNodeInfo_CollectionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info_builder__set_row_count.invoke_obj_i32(
    self.0,
    row_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_row_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info_collection_info_builder__set_selection_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder", b"setSelectionMode",
  b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionInfo.Builder#setSelectionMode(int)>
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_selection_mode(
  self : AccessibilityNodeInfo_CollectionInfo_Builder,
  selection_mode : Int32,
) -> AccessibilityNodeInfo_CollectionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info_collection_info_builder__set_selection_mode.invoke_obj_i32(
    self.0,
    selection_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionInfo_Builder::set_selection_mode_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_CollectionInfo_Builder::cast(
  obj : T,
) -> AccessibilityNodeInfo_CollectionInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
