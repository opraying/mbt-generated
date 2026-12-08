///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder>
/// java: android.view.accessibility.AccessibilityNodeInfo$CollectionItemInfo$Builder
pub struct AccessibilityNodeInfo_CollectionItemInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_CollectionItemInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn static_class_name() {
  Some(
    b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  )
}

///|
pub impl Eq for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_CollectionItemInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityNodeInfo_CollectionItemInfo_Builder {
  fn as_accessibility_node_info_collection_item_info_builder(Self) -> AccessibilityNodeInfo_CollectionItemInfo_Builder
}

///|
pub impl IsAccessibilityNodeInfo_CollectionItemInfo_Builder for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn as_accessibility_node_info_collection_item_info_builder(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo_Builder with IsAccessibilityNodeInfo_CollectionItemInfo_Builder::{
  as_accessibility_node_info_collection_item_info_builder,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_CollectionItemInfo_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_CollectionItemInfo_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_node_info_collection_item_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"build", b"()Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#build()>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::build(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
) -> AccessibilityNodeInfo_CollectionItemInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info_collection_item_info_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_CollectionItemInfo::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#Builder()>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::new() -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_accessibility_node_info_collection_item_info_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_column_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setColumnIndex", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setColumnIndex(int)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_column_index(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  column_index : Int32,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info_collection_item_info_builder__set_column_index.invoke_obj_i32(
    self.0,
    column_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_column_index_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_column_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setColumnSpan", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setColumnSpan(int)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_column_span(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  column_span : Int32,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info_collection_item_info_builder__set_column_span.invoke_obj_i32(
    self.0,
    column_span,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_column_span_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_column_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setColumnTitle", b"(Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setColumnTitle(java.lang.String)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_column_title(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  column_title : String?,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_accessibility_node_info_collection_item_info_builder__set_column_title.borrow_args(
    1,
  )
  args.set_string_opt(0, column_title)
  let value = m_accessibility_node_info_collection_item_info_builder__set_column_title.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_node_info_collection_item_info_builder__set_column_title.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_column_title_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setHeading", b"(Z)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setHeading(boolean)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_heading(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  heading : Bool,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_accessibility_node_info_collection_item_info_builder__set_heading.borrow_args(
    1,
  )
  args.set_bool(0, heading)
  let value = m_accessibility_node_info_collection_item_info_builder__set_heading.invoke_obj(
    self.0,
    args,
  )
  m_accessibility_node_info_collection_item_info_builder__set_heading.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_heading_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_row_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setRowIndex", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setRowIndex(int)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_row_index(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  row_index : Int32,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info_collection_item_info_builder__set_row_index.invoke_obj_i32(
    self.0,
    row_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_row_index_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_row_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setRowSpan", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setRowSpan(int)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_row_span(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  row_span : Int32,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info_collection_item_info_builder__set_row_span.invoke_obj_i32(
    self.0,
    row_span,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_row_span_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_row_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setRowTitle", b"(Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setRowTitle(java.lang.String)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_row_title(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  row_title : String?,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_accessibility_node_info_collection_item_info_builder__set_row_title.borrow_args(
    1,
  )
  args.set_string_opt(0, row_title)
  let value = m_accessibility_node_info_collection_item_info_builder__set_row_title.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_node_info_collection_item_info_builder__set_row_title.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_row_title_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info_collection_item_info_builder__set_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder",
  b"setSelected", b"(Z)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.CollectionItemInfo.Builder#setSelected(boolean)>
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_selected(
  self : AccessibilityNodeInfo_CollectionItemInfo_Builder,
  selected : Bool,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_accessibility_node_info_collection_item_info_builder__set_selected.borrow_args(
    1,
  )
  args.set_bool(0, selected)
  let value = m_accessibility_node_info_collection_item_info_builder__set_selected.invoke_obj(
    self.0,
    args,
  )
  m_accessibility_node_info_collection_item_info_builder__set_selected.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AccessibilityNodeInfo_CollectionItemInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_CollectionItemInfo_Builder::set_selected_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_CollectionItemInfo_Builder::cast(
  obj : T,
) -> AccessibilityNodeInfo_CollectionItemInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
