///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo>
/// java: android.view.accessibility.AccessibilityNodeInfo
pub struct AccessibilityNodeInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeInfo")
}

///|
pub impl Eq for AccessibilityNodeInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfo with Hash::{hash_combine, hash}

///|
pub extend AccessibilityNodeInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityNodeInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeInfo {
  fn as_accessibility_node_info(Self) -> AccessibilityNodeInfo
}

///|
pub impl IsAccessibilityNodeInfo for AccessibilityNodeInfo with fn as_accessibility_node_info(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo with IsAccessibilityNodeInfo::{
  as_accessibility_node_info,
}

///|
pub impl @AndroidOs.IsParcelable for AccessibilityNodeInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ACCESSIBILITY_FOCUS>
pub const AccessibilityNodeInfo_ACTION_ACCESSIBILITY_FOCUS : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_COLUMN_INT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_COLUMN_INT : String = "android.view.accessibility.action.ARGUMENT_COLUMN_INT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_DIRECTION_INT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_DIRECTION_INT : String = "android.view.accessibility.action.ARGUMENT_DIRECTION_INT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN : String = "ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_HTML_ELEMENT_STRING>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_HTML_ELEMENT_STRING : String = "ACTION_ARGUMENT_HTML_ELEMENT_STRING"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT : String = "ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_MOVE_WINDOW_X>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_MOVE_WINDOW_X : String = "ACTION_ARGUMENT_MOVE_WINDOW_X"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_MOVE_WINDOW_Y>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_MOVE_WINDOW_Y : String = "ACTION_ARGUMENT_MOVE_WINDOW_Y"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_PRESS_AND_HOLD_DURATION_MILLIS_INT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_PRESS_AND_HOLD_DURATION_MILLIS_INT : String = "android.view.accessibility.action.ARGUMENT_PRESS_AND_HOLD_DURATION_MILLIS_INT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_PROGRESS_VALUE>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_PROGRESS_VALUE : String = "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_ROW_INT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_ROW_INT : String = "android.view.accessibility.action.ARGUMENT_ROW_INT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_SCROLL_AMOUNT_FLOAT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_SCROLL_AMOUNT_FLOAT : String = "android.view.accessibility.action.ARGUMENT_SCROLL_AMOUNT_FLOAT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_SELECTION_END_INT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_SELECTION_END_INT : String = "ACTION_ARGUMENT_SELECTION_END_INT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_SELECTION_START_INT>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_SELECTION_START_INT : String = "ACTION_ARGUMENT_SELECTION_START_INT"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE>
pub const AccessibilityNodeInfo_ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE : String = "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_CLEAR_ACCESSIBILITY_FOCUS>
pub const AccessibilityNodeInfo_ACTION_CLEAR_ACCESSIBILITY_FOCUS : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_CLEAR_FOCUS>
pub const AccessibilityNodeInfo_ACTION_CLEAR_FOCUS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_CLEAR_SELECTION>
pub const AccessibilityNodeInfo_ACTION_CLEAR_SELECTION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_CLICK>
pub const AccessibilityNodeInfo_ACTION_CLICK : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_COLLAPSE>
pub const AccessibilityNodeInfo_ACTION_COLLAPSE : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_COPY>
pub const AccessibilityNodeInfo_ACTION_COPY : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_CUT>
pub const AccessibilityNodeInfo_ACTION_CUT : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_DISMISS>
pub const AccessibilityNodeInfo_ACTION_DISMISS : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_EXPAND>
pub const AccessibilityNodeInfo_ACTION_EXPAND : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_FOCUS>
pub const AccessibilityNodeInfo_ACTION_FOCUS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_LONG_CLICK>
pub const AccessibilityNodeInfo_ACTION_LONG_CLICK : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_NEXT_AT_MOVEMENT_GRANULARITY>
pub const AccessibilityNodeInfo_ACTION_NEXT_AT_MOVEMENT_GRANULARITY : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_NEXT_HTML_ELEMENT>
pub const AccessibilityNodeInfo_ACTION_NEXT_HTML_ELEMENT : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_PASTE>
pub const AccessibilityNodeInfo_ACTION_PASTE : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_PREVIOUS_AT_MOVEMENT_GRANULARITY>
pub const AccessibilityNodeInfo_ACTION_PREVIOUS_AT_MOVEMENT_GRANULARITY : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_PREVIOUS_HTML_ELEMENT>
pub const AccessibilityNodeInfo_ACTION_PREVIOUS_HTML_ELEMENT : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_SCROLL_BACKWARD>
pub const AccessibilityNodeInfo_ACTION_SCROLL_BACKWARD : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_SCROLL_FORWARD>
pub const AccessibilityNodeInfo_ACTION_SCROLL_FORWARD : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_SELECT>
pub const AccessibilityNodeInfo_ACTION_SELECT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_SET_SELECTION>
pub const AccessibilityNodeInfo_ACTION_SET_SELECTION : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#ACTION_SET_TEXT>
pub const AccessibilityNodeInfo_ACTION_SET_TEXT : Int32 = 2097152

///|
let f_accessibility_node_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/accessibility/AccessibilityNodeInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#CREATOR>
pub fn AccessibilityNodeInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_accessibility_node_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#EXTRA_DATA_RENDERING_INFO_KEY>
pub const AccessibilityNodeInfo_EXTRA_DATA_RENDERING_INFO_KEY : String = "android.view.accessibility.extra.DATA_RENDERING_INFO_KEY"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_LENGTH>
pub const AccessibilityNodeInfo_EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_LENGTH : String = "android.view.accessibility.extra.DATA_TEXT_CHARACTER_LOCATION_ARG_LENGTH"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_MAX_LENGTH>
pub const AccessibilityNodeInfo_EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_MAX_LENGTH : Int32 = 20000

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_START_INDEX>
pub const AccessibilityNodeInfo_EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_START_INDEX : String = "android.view.accessibility.extra.DATA_TEXT_CHARACTER_LOCATION_ARG_START_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#EXTRA_DATA_TEXT_CHARACTER_LOCATION_KEY>
pub const AccessibilityNodeInfo_EXTRA_DATA_TEXT_CHARACTER_LOCATION_KEY : String = "android.view.accessibility.extra.DATA_TEXT_CHARACTER_LOCATION_KEY"

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FLAG_PREFETCH_ANCESTORS>
pub const AccessibilityNodeInfo_FLAG_PREFETCH_ANCESTORS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FLAG_PREFETCH_DESCENDANTS_BREADTH_FIRST>
pub const AccessibilityNodeInfo_FLAG_PREFETCH_DESCENDANTS_BREADTH_FIRST : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FLAG_PREFETCH_DESCENDANTS_DEPTH_FIRST>
pub const AccessibilityNodeInfo_FLAG_PREFETCH_DESCENDANTS_DEPTH_FIRST : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FLAG_PREFETCH_DESCENDANTS_HYBRID>
pub const AccessibilityNodeInfo_FLAG_PREFETCH_DESCENDANTS_HYBRID : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FLAG_PREFETCH_SIBLINGS>
pub const AccessibilityNodeInfo_FLAG_PREFETCH_SIBLINGS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FLAG_PREFETCH_UNINTERRUPTIBLE>
pub const AccessibilityNodeInfo_FLAG_PREFETCH_UNINTERRUPTIBLE : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FOCUS_ACCESSIBILITY>
pub const AccessibilityNodeInfo_FOCUS_ACCESSIBILITY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#FOCUS_INPUT>
pub const AccessibilityNodeInfo_FOCUS_INPUT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#MAX_NUMBER_OF_PREFETCHED_NODES>
pub const AccessibilityNodeInfo_MAX_NUMBER_OF_PREFETCHED_NODES : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#MOVEMENT_GRANULARITY_CHARACTER>
pub const AccessibilityNodeInfo_MOVEMENT_GRANULARITY_CHARACTER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#MOVEMENT_GRANULARITY_LINE>
pub const AccessibilityNodeInfo_MOVEMENT_GRANULARITY_LINE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#MOVEMENT_GRANULARITY_PAGE>
pub const AccessibilityNodeInfo_MOVEMENT_GRANULARITY_PAGE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#MOVEMENT_GRANULARITY_PARAGRAPH>
pub const AccessibilityNodeInfo_MOVEMENT_GRANULARITY_PARAGRAPH : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#MOVEMENT_GRANULARITY_WORD>
pub const AccessibilityNodeInfo_MOVEMENT_GRANULARITY_WORD : Int32 = 2

///|
let m_accessibility_node_info__action_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getActionList", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getActionList()>
pub fn AccessibilityNodeInfo::action_list(
  self : AccessibilityNodeInfo,
) -> @JavaUtil.List[AccessibilityNodeInfo_AccessibilityAction]? {
  let value = m_accessibility_node_info__action_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getActions", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getActions()>
pub fn AccessibilityNodeInfo::actions(self : AccessibilityNodeInfo) -> Int32 {
  let value = m_accessibility_node_info__actions.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__add_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"addAction", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#addAction(int)>
pub fn AccessibilityNodeInfo::add_action(
  self : AccessibilityNodeInfo,
  action : Int32,
) -> Unit {
  m_accessibility_node_info__add_action.invoke_void_i32(self.0, action)
}

///|
let m_accessibility_node_info__add_action_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"addAction", b"(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#addAction(android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction)>
pub fn[T : IsAccessibilityNodeInfo_AccessibilityAction] AccessibilityNodeInfo::add_action_accessibility_action(
  self : AccessibilityNodeInfo,
  action : T,
) -> Unit {
  m_accessibility_node_info__add_action_accessibility_action.invoke_void_obj(
    self.0,
    action.as_accessibility_node_info_accessibility_action().as_jobject(),
  )
}

///|
let m_accessibility_node_info__add_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"addChild", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#addChild(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::add_child(
  self : AccessibilityNodeInfo,
  child : T,
) -> Unit {
  m_accessibility_node_info__add_child.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_accessibility_node_info__add_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"addChild", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#addChild(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::add_child_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Unit {
  m_accessibility_node_info__add_child_int.invoke_void_obj_i32(
    self.0,
    root.as_view().as_jobject(),
    virtual_descendant_id,
  )
}

///|
let m_accessibility_node_info__available_extra_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getAvailableExtraData",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getAvailableExtraData()>
pub fn AccessibilityNodeInfo::available_extra_data(
  self : AccessibilityNodeInfo,
) -> @JavaUtil.List[@JavaLang.JString]? {
  let value = m_accessibility_node_info__available_extra_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__can_open_popup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"canOpenPopup", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#canOpenPopup()>
pub fn AccessibilityNodeInfo::can_open_popup(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__can_open_popup.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__child_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getChildCount", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getChildCount()>
pub fn AccessibilityNodeInfo::child_count(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__child_count.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getClassName()>
pub fn AccessibilityNodeInfo::class_name(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_node_info__class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__collection_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getCollectionInfo", b"()Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getCollectionInfo()>
pub fn AccessibilityNodeInfo::collection_info(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo_CollectionInfo? {
  let value = m_accessibility_node_info__collection_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo_CollectionInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__collection_item_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getCollectionItemInfo",
  b"()Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getCollectionItemInfo()>
pub fn AccessibilityNodeInfo::collection_item_info(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo_CollectionItemInfo? {
  let value = m_accessibility_node_info__collection_item_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_CollectionItemInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__container_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getContainerTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getContainerTitle()>
pub fn AccessibilityNodeInfo::container_title(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_node_info__container_title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::container_title_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getContentDescription",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getContentDescription()>
pub fn AccessibilityNodeInfo::content_description(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_node_info__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#describeContents()>
pub fn AccessibilityNodeInfo::describe_contents(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__drawing_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getDrawingOrder", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getDrawingOrder()>
pub fn AccessibilityNodeInfo::drawing_order(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__drawing_order.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AccessibilityNodeInfo::equals(
  self : AccessibilityNodeInfo,
  object : T?,
) -> Bool {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_accessibility_node_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_accessibility_node_info__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getError", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getError()>
pub fn AccessibilityNodeInfo::error(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_node_info__error.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__extra_rendering_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getExtraRenderingInfo",
  b"()Landroid/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getExtraRenderingInfo()>
pub fn AccessibilityNodeInfo::extra_rendering_info(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo_ExtraRenderingInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_accessibility_node_info__extra_rendering_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_ExtraRenderingInfo::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::extra_rendering_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getExtras()>
pub fn AccessibilityNodeInfo::extras(
  self : AccessibilityNodeInfo,
) -> @AndroidOs.Bundle? {
  let value = m_accessibility_node_info__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__find_accessibility_node_infos_by_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"findAccessibilityNodeInfosByText",
  b"(Ljava/lang/String;)Ljava/util/List;", false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#findAccessibilityNodeInfosByText(java.lang.String)>
pub fn AccessibilityNodeInfo::find_accessibility_node_infos_by_text(
  self : AccessibilityNodeInfo,
  text : String,
) -> @JavaUtil.List[AccessibilityNodeInfo]? {
  let args = m_accessibility_node_info__find_accessibility_node_infos_by_text.borrow_args(
    1,
  )
  args.set_string(0, text)
  let value = m_accessibility_node_info__find_accessibility_node_infos_by_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_node_info__find_accessibility_node_infos_by_text.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__find_accessibility_node_infos_by_view_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"findAccessibilityNodeInfosByViewId",
  b"(Ljava/lang/String;)Ljava/util/List;", false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#findAccessibilityNodeInfosByViewId(java.lang.String)>
pub fn AccessibilityNodeInfo::find_accessibility_node_infos_by_view_id(
  self : AccessibilityNodeInfo,
  view_id : String,
) -> @JavaUtil.List[AccessibilityNodeInfo]? {
  let args = m_accessibility_node_info__find_accessibility_node_infos_by_view_id.borrow_args(
    1,
  )
  args.set_string(0, view_id)
  let value = m_accessibility_node_info__find_accessibility_node_infos_by_view_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_node_info__find_accessibility_node_infos_by_view_id.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__find_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"findFocus", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#findFocus(int)>
pub fn AccessibilityNodeInfo::find_focus(
  self : AccessibilityNodeInfo,
  focus : Int32,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__find_focus.invoke_obj_i32(
    self.0,
    focus,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__focus_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"focusSearch", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#focusSearch(int)>
pub fn AccessibilityNodeInfo::focus_search(
  self : AccessibilityNodeInfo,
  direction : Int32,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__focus_search.invoke_obj_i32(
    self.0,
    direction,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__get_bounds_in_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getBoundsInParent", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getBoundsInParent(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AccessibilityNodeInfo::get_bounds_in_parent(
  self : AccessibilityNodeInfo,
  out_bounds : T,
) -> Unit {
  m_accessibility_node_info__get_bounds_in_parent.invoke_void_obj(
    self.0,
    out_bounds.as_rect().as_jobject(),
  )
}

///|
let m_accessibility_node_info__get_bounds_in_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getBoundsInScreen", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getBoundsInScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AccessibilityNodeInfo::get_bounds_in_screen(
  self : AccessibilityNodeInfo,
  out_bounds : T,
) -> Unit {
  m_accessibility_node_info__get_bounds_in_screen.invoke_void_obj(
    self.0,
    out_bounds.as_rect().as_jobject(),
  )
}

///|
let m_accessibility_node_info__get_bounds_in_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getBoundsInWindow", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getBoundsInWindow(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AccessibilityNodeInfo::get_bounds_in_window(
  self : AccessibilityNodeInfo,
  out_bounds : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_accessibility_node_info__get_bounds_in_window.invoke_void_obj(
    self.0,
    out_bounds.as_rect().as_jobject(),
  )
}

///|
pub fn AccessibilityNodeInfo::get_bounds_in_window_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__get_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getChild", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getChild(int)>
pub fn AccessibilityNodeInfo::get_child(
  self : AccessibilityNodeInfo,
  index : Int32,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__get_child.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__get_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getChild", b"(II)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getChild(int,%20int)>
pub fn AccessibilityNodeInfo::get_child_int(
  self : AccessibilityNodeInfo,
  index : Int32,
  prefetching_strategy : Int32,
) -> AccessibilityNodeInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info__get_child_int.invoke_obj_i32_i32(
    self.0,
    index,
    prefetching_strategy,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::get_child_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info__get_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getParent", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getParent(int)>
pub fn AccessibilityNodeInfo::get_parent(
  self : AccessibilityNodeInfo,
  prefetching_strategy : Int32,
) -> AccessibilityNodeInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info__get_parent.invoke_obj_i32(
    self.0,
    prefetching_strategy,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::get_parent_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info__has_request_initial_accessibility_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"hasRequestInitialAccessibilityFocus",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#hasRequestInitialAccessibilityFocus()>
pub fn AccessibilityNodeInfo::has_request_initial_accessibility_focus(
  self : AccessibilityNodeInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_node_info__has_request_initial_accessibility_focus.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo::has_request_initial_accessibility_focus_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#hashCode()>
pub fn AccessibilityNodeInfo::hash_code(self : AccessibilityNodeInfo) -> Int32 {
  let value = m_accessibility_node_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__hint_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getHintText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getHintText()>
pub fn AccessibilityNodeInfo::hint_text(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_node_info__hint_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getInputType()>
pub fn AccessibilityNodeInfo::input_type(self : AccessibilityNodeInfo) -> Int32 {
  let value = m_accessibility_node_info__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_accessibility_data_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isAccessibilityDataSensitive",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isAccessibilityDataSensitive()>
pub fn AccessibilityNodeInfo::is_accessibility_data_sensitive(
  self : AccessibilityNodeInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_node_info__is_accessibility_data_sensitive.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo::is_accessibility_data_sensitive_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__is_accessibility_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isAccessibilityFocused",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isAccessibilityFocused()>
pub fn AccessibilityNodeInfo::is_accessibility_focused(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_accessibility_focused.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__is_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isCheckable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isCheckable()>
pub fn AccessibilityNodeInfo::is_checkable(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_checkable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isChecked", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isChecked()>
pub fn AccessibilityNodeInfo::is_checked(self : AccessibilityNodeInfo) -> Bool {
  let value = m_accessibility_node_info__is_checked.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isClickable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isClickable()>
pub fn AccessibilityNodeInfo::is_clickable(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_clickable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_content_invalid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isContentInvalid", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isContentInvalid()>
pub fn AccessibilityNodeInfo::is_content_invalid(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_content_invalid.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__is_context_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isContextClickable", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isContextClickable()>
pub fn AccessibilityNodeInfo::is_context_clickable(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_context_clickable.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__is_dismissable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isDismissable", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isDismissable()>
pub fn AccessibilityNodeInfo::is_dismissable(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_dismissable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_editable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isEditable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isEditable()>
pub fn AccessibilityNodeInfo::is_editable(self : AccessibilityNodeInfo) -> Bool {
  let value = m_accessibility_node_info__is_editable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isEnabled()>
pub fn AccessibilityNodeInfo::is_enabled(self : AccessibilityNodeInfo) -> Bool {
  let value = m_accessibility_node_info__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isFocusable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isFocusable()>
pub fn AccessibilityNodeInfo::is_focusable(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_focusable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isFocused", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isFocused()>
pub fn AccessibilityNodeInfo::is_focused(self : AccessibilityNodeInfo) -> Bool {
  let value = m_accessibility_node_info__is_focused.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_granular_scrolling_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isGranularScrollingSupported",
  b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isGranularScrollingSupported()>
pub fn AccessibilityNodeInfo::is_granular_scrolling_supported(
  self : AccessibilityNodeInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_accessibility_node_info__is_granular_scrolling_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo::is_granular_scrolling_supported_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info__is_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isHeading", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isHeading()>
pub fn AccessibilityNodeInfo::is_heading(
  self : AccessibilityNodeInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_accessibility_node_info__is_heading.invoke_bool_0(self.0)
  value
}

///|
pub fn AccessibilityNodeInfo::is_heading_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__is_important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isImportantForAccessibility",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isImportantForAccessibility()>
pub fn AccessibilityNodeInfo::is_important_for_accessibility(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_important_for_accessibility.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__is_long_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isLongClickable", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isLongClickable()>
pub fn AccessibilityNodeInfo::is_long_clickable(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_long_clickable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_multi_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isMultiLine", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isMultiLine()>
pub fn AccessibilityNodeInfo::is_multi_line(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_multi_line.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isPassword", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isPassword()>
pub fn AccessibilityNodeInfo::is_password(self : AccessibilityNodeInfo) -> Bool {
  let value = m_accessibility_node_info__is_password.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_screen_reader_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isScreenReaderFocusable",
  b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isScreenReaderFocusable()>
pub fn AccessibilityNodeInfo::is_screen_reader_focusable(
  self : AccessibilityNodeInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_accessibility_node_info__is_screen_reader_focusable.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo::is_screen_reader_focusable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__is_scrollable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isScrollable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isScrollable()>
pub fn AccessibilityNodeInfo::is_scrollable(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_scrollable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isSelected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isSelected()>
pub fn AccessibilityNodeInfo::is_selected(self : AccessibilityNodeInfo) -> Bool {
  let value = m_accessibility_node_info__is_selected.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__is_showing_hint_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isShowingHintText", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isShowingHintText()>
pub fn AccessibilityNodeInfo::is_showing_hint_text(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_showing_hint_text.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__is_text_entry_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isTextEntryKey", b"()Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isTextEntryKey()>
pub fn AccessibilityNodeInfo::is_text_entry_key(
  self : AccessibilityNodeInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_accessibility_node_info__is_text_entry_key.invoke_bool_0(self.0)
  value
}

///|
pub fn AccessibilityNodeInfo::is_text_entry_key_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info__is_text_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isTextSelectable", b"()Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isTextSelectable()>
pub fn AccessibilityNodeInfo::is_text_selectable(
  self : AccessibilityNodeInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info__is_text_selectable.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo::is_text_selectable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info__is_visible_to_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"isVisibleToUser", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#isVisibleToUser()>
pub fn AccessibilityNodeInfo::is_visible_to_user(
  self : AccessibilityNodeInfo,
) -> Bool {
  let value = m_accessibility_node_info__is_visible_to_user.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__label_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getLabelFor", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getLabelFor()>
pub fn AccessibilityNodeInfo::label_for(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__label_for.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__labeled_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getLabeledBy", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getLabeledBy()>
pub fn AccessibilityNodeInfo::labeled_by(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__labeled_by.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getLiveRegion", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getLiveRegion()>
pub fn AccessibilityNodeInfo::live_region(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__live_region.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__max_text_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getMaxTextLength", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getMaxTextLength()>
pub fn AccessibilityNodeInfo::max_text_length(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__max_text_length.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__min_duration_between_content_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getMinDurationBetweenContentChanges",
  b"()Ljava/time/Duration;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getMinDurationBetweenContentChanges()>
pub fn AccessibilityNodeInfo::min_duration_between_content_changes(
  self : AccessibilityNodeInfo,
) -> @JavaTime.Duration raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_node_info__min_duration_between_content_changes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Duration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Duration::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo::min_duration_between_content_changes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__movement_granularities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getMovementGranularities",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getMovementGranularities()>
pub fn AccessibilityNodeInfo::movement_granularities(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__movement_granularities.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#AccessibilityNodeInfo()>
pub fn AccessibilityNodeInfo::new() -> AccessibilityNodeInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_node_info__new.invoke_new_0()
  match made {
    Some(obj) => AccessibilityNodeInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityNodeInfo::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info__new_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"<init>", b"(Landroid/view/accessibility/AccessibilityNodeInfo;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#AccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo)>
pub fn[T : IsAccessibilityNodeInfo] AccessibilityNodeInfo::new_accessibility_node_info(
  info : T,
) -> AccessibilityNodeInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_node_info__new_accessibility_node_info.invoke_new_obj(
    info.as_accessibility_node_info().as_jobject(),
  )
  match made {
    Some(obj) => AccessibilityNodeInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityNodeInfo::new_accessibility_node_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info__new_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#AccessibilityNodeInfo(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::new_view(
  source : T,
) -> AccessibilityNodeInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_node_info__new_view.invoke_new_obj(
    source.as_view().as_jobject(),
  )
  match made {
    Some(obj) => AccessibilityNodeInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityNodeInfo::new_view_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info__new_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"<init>", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#AccessibilityNodeInfo(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::new_view_int(
  root : T,
  virtual_descendant_id : Int32,
) -> AccessibilityNodeInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_accessibility_node_info__new_view_int.borrow_args(2)
  let held0 = root.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, virtual_descendant_id)
  let made = m_accessibility_node_info__new_view_int.invoke_new(args)
  m_accessibility_node_info__new_view_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AccessibilityNodeInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityNodeInfo::new_view_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"obtain", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#obtain()>
pub fn AccessibilityNodeInfo::obtain() -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__obtain.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__obtain_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"obtain", b"(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#obtain(android.view.accessibility.AccessibilityNodeInfo)>
pub fn[T : IsAccessibilityNodeInfo] AccessibilityNodeInfo::obtain_accessibility_node_info(
  info : T,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__obtain_accessibility_node_info.invoke_static_obj_obj(
    info.as_accessibility_node_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__obtain_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"obtain", b"(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#obtain(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::obtain_view(
  source : T,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__obtain_view.invoke_static_obj_obj(
    source.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__obtain_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"obtain", b"(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#obtain(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::obtain_view_int(
  root : T,
  virtual_descendant_id : Int32,
) -> AccessibilityNodeInfo? {
  let args = m_accessibility_node_info__obtain_view_int.borrow_args(2)
  let held0 = root.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, virtual_descendant_id)
  let value = m_accessibility_node_info__obtain_view_int.invoke_static_obj(args)
  m_accessibility_node_info__obtain_view_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getPackageName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getPackageName()>
pub fn AccessibilityNodeInfo::package_name(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_node_info__package_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__pane_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getPaneTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getPaneTitle()>
pub fn AccessibilityNodeInfo::pane_title(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_accessibility_node_info__pane_title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::pane_title_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getParent", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getParent()>
pub fn AccessibilityNodeInfo::parent(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__perform_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"performAction", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#performAction(int)>
pub fn AccessibilityNodeInfo::perform_action(
  self : AccessibilityNodeInfo,
  action : Int32,
) -> Bool {
  let value = m_accessibility_node_info__perform_action.invoke_bool_i32(
    self.0,
    action,
  )
  value
}

///|
let m_accessibility_node_info__perform_action_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"performAction", b"(ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#performAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AccessibilityNodeInfo::perform_action_bundle(
  self : AccessibilityNodeInfo,
  action : Int32,
  arguments : T,
) -> Bool {
  let args = m_accessibility_node_info__perform_action_bundle.borrow_args(2)
  args.set_i32(0, action)
  let held1 = arguments.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_accessibility_node_info__perform_action_bundle.invoke_bool(
    self.0,
    args,
  )
  m_accessibility_node_info__perform_action_bundle.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_accessibility_node_info__range_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getRangeInfo", b"()Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getRangeInfo()>
pub fn AccessibilityNodeInfo::range_info(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo_RangeInfo? {
  let value = m_accessibility_node_info__range_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo_RangeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"recycle", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#recycle()>
pub fn AccessibilityNodeInfo::recycle(self : AccessibilityNodeInfo) -> Unit {
  m_accessibility_node_info__recycle.invoke_void_0(self.0)
}

///|
let m_accessibility_node_info__refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"refresh", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#refresh()>
pub fn AccessibilityNodeInfo::refresh(self : AccessibilityNodeInfo) -> Bool {
  let value = m_accessibility_node_info__refresh.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_node_info__refresh_with_extra_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"refreshWithExtraData", b"(Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#refreshWithExtraData(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AccessibilityNodeInfo::refresh_with_extra_data(
  self : AccessibilityNodeInfo,
  extra_data_key : String,
  args_ : T,
) -> Bool {
  let args = m_accessibility_node_info__refresh_with_extra_data.borrow_args(2)
  args.set_string(0, extra_data_key)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_accessibility_node_info__refresh_with_extra_data.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_node_info__refresh_with_extra_data.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_accessibility_node_info__remove_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"removeAction", b"(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#removeAction(android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction)>
pub fn[T : IsAccessibilityNodeInfo_AccessibilityAction] AccessibilityNodeInfo::remove_action(
  self : AccessibilityNodeInfo,
  action : T,
) -> Bool {
  let value = m_accessibility_node_info__remove_action.invoke_bool_obj(
    self.0,
    action.as_accessibility_node_info_accessibility_action().as_jobject(),
  )
  value
}

///|
let m_accessibility_node_info__remove_action_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"removeAction", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#removeAction(int)>
pub fn AccessibilityNodeInfo::remove_action_int(
  self : AccessibilityNodeInfo,
  action : Int32,
) -> Unit {
  m_accessibility_node_info__remove_action_int.invoke_void_i32(self.0, action)
}

///|
let m_accessibility_node_info__remove_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"removeChild", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#removeChild(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::remove_child(
  self : AccessibilityNodeInfo,
  child : T,
) -> Bool {
  let value = m_accessibility_node_info__remove_child.invoke_bool_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_accessibility_node_info__remove_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"removeChild", b"(Landroid/view/View;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#removeChild(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::remove_child_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Bool {
  let args = m_accessibility_node_info__remove_child_int.borrow_args(2)
  let held0 = root.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, virtual_descendant_id)
  let value = m_accessibility_node_info__remove_child_int.invoke_bool(
    self.0,
    args,
  )
  m_accessibility_node_info__remove_child_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_accessibility_node_info__set_accessibility_data_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setAccessibilityDataSensitive",
  b"(Z)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setAccessibilityDataSensitive(boolean)>
pub fn AccessibilityNodeInfo::set_accessibility_data_sensitive(
  self : AccessibilityNodeInfo,
  accessibility_data_sensitive : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_accessibility_node_info__set_accessibility_data_sensitive.invoke_void_bool(
    self.0,
    accessibility_data_sensitive,
  )
}

///|
pub fn AccessibilityNodeInfo::set_accessibility_data_sensitive_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__set_accessibility_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setAccessibilityFocused",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setAccessibilityFocused(boolean)>
pub fn AccessibilityNodeInfo::set_accessibility_focused(
  self : AccessibilityNodeInfo,
  focused : Bool,
) -> Unit {
  m_accessibility_node_info__set_accessibility_focused.invoke_void_bool(
    self.0,
    focused,
  )
}

///|
let m_accessibility_node_info__set_available_extra_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setAvailableExtraData",
  b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setAvailableExtraData(java.util.List)>
pub fn[T : @JavaUtil.IsList] AccessibilityNodeInfo::set_available_extra_data(
  self : AccessibilityNodeInfo,
  extra_data_keys : T,
) -> Unit {
  m_accessibility_node_info__set_available_extra_data.invoke_void_obj(
    self.0,
    extra_data_keys.as_list().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_bounds_in_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setBoundsInParent", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setBoundsInParent(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AccessibilityNodeInfo::set_bounds_in_parent(
  self : AccessibilityNodeInfo,
  bounds : T,
) -> Unit {
  m_accessibility_node_info__set_bounds_in_parent.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_bounds_in_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setBoundsInScreen", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setBoundsInScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AccessibilityNodeInfo::set_bounds_in_screen(
  self : AccessibilityNodeInfo,
  bounds : T,
) -> Unit {
  m_accessibility_node_info__set_bounds_in_screen.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_bounds_in_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setBoundsInWindow", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setBoundsInWindow(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AccessibilityNodeInfo::set_bounds_in_window(
  self : AccessibilityNodeInfo,
  bounds : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_accessibility_node_info__set_bounds_in_window.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
pub fn AccessibilityNodeInfo::set_bounds_in_window_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__set_can_open_popup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setCanOpenPopup", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setCanOpenPopup(boolean)>
pub fn AccessibilityNodeInfo::set_can_open_popup(
  self : AccessibilityNodeInfo,
  opens_popup : Bool,
) -> Unit {
  m_accessibility_node_info__set_can_open_popup.invoke_void_bool(
    self.0,
    opens_popup,
  )
}

///|
let m_accessibility_node_info__set_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setCheckable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setCheckable(boolean)>
pub fn AccessibilityNodeInfo::set_checkable(
  self : AccessibilityNodeInfo,
  checkable : Bool,
) -> Unit {
  m_accessibility_node_info__set_checkable.invoke_void_bool(self.0, checkable)
}

///|
let m_accessibility_node_info__set_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setChecked", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setChecked(boolean)>
pub fn AccessibilityNodeInfo::set_checked(
  self : AccessibilityNodeInfo,
  checked : Bool,
) -> Unit {
  m_accessibility_node_info__set_checked.invoke_void_bool(self.0, checked)
}

///|
let m_accessibility_node_info__set_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setClassName", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setClassName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_class_name(
  self : AccessibilityNodeInfo,
  class_name : T,
) -> Unit {
  m_accessibility_node_info__set_class_name.invoke_void_obj(
    self.0,
    class_name.to_char_sequence(),
  )
}

///|
let m_accessibility_node_info__set_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setClickable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setClickable(boolean)>
pub fn AccessibilityNodeInfo::set_clickable(
  self : AccessibilityNodeInfo,
  clickable : Bool,
) -> Unit {
  m_accessibility_node_info__set_clickable.invoke_void_bool(self.0, clickable)
}

///|
let m_accessibility_node_info__set_collection_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setCollectionInfo", b"(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setCollectionInfo(android.view.accessibility.AccessibilityNodeInfo.CollectionInfo)>
pub fn[T : IsAccessibilityNodeInfo_CollectionInfo] AccessibilityNodeInfo::set_collection_info(
  self : AccessibilityNodeInfo,
  collection_info : T,
) -> Unit {
  m_accessibility_node_info__set_collection_info.invoke_void_obj(
    self.0,
    collection_info.as_accessibility_node_info_collection_info().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_collection_item_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setCollectionItemInfo",
  b"(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setCollectionItemInfo(android.view.accessibility.AccessibilityNodeInfo.CollectionItemInfo)>
pub fn[T : IsAccessibilityNodeInfo_CollectionItemInfo] AccessibilityNodeInfo::set_collection_item_info(
  self : AccessibilityNodeInfo,
  collection_item_info : T,
) -> Unit {
  m_accessibility_node_info__set_collection_item_info.invoke_void_obj(
    self.0,
    collection_item_info
    .as_accessibility_node_info_collection_item_info()
    .as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_container_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setContainerTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setContainerTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_container_title(
  self : AccessibilityNodeInfo,
  container_title : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_accessibility_node_info__set_container_title.invoke_void_obj(
    self.0,
    container_title.to_char_sequence(),
  )
}

///|
pub fn AccessibilityNodeInfo::set_container_title_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_content_description(
  self : AccessibilityNodeInfo,
  content_description : T,
) -> Unit {
  m_accessibility_node_info__set_content_description.invoke_void_obj(
    self.0,
    content_description.to_char_sequence(),
  )
}

///|
let m_accessibility_node_info__set_content_invalid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setContentInvalid", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setContentInvalid(boolean)>
pub fn AccessibilityNodeInfo::set_content_invalid(
  self : AccessibilityNodeInfo,
  content_invalid : Bool,
) -> Unit {
  m_accessibility_node_info__set_content_invalid.invoke_void_bool(
    self.0,
    content_invalid,
  )
}

///|
let m_accessibility_node_info__set_context_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setContextClickable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setContextClickable(boolean)>
pub fn AccessibilityNodeInfo::set_context_clickable(
  self : AccessibilityNodeInfo,
  context_clickable : Bool,
) -> Unit {
  m_accessibility_node_info__set_context_clickable.invoke_void_bool(
    self.0,
    context_clickable,
  )
}

///|
let m_accessibility_node_info__set_dismissable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setDismissable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setDismissable(boolean)>
pub fn AccessibilityNodeInfo::set_dismissable(
  self : AccessibilityNodeInfo,
  dismissable : Bool,
) -> Unit {
  m_accessibility_node_info__set_dismissable.invoke_void_bool(
    self.0,
    dismissable,
  )
}

///|
let m_accessibility_node_info__set_drawing_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setDrawingOrder", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setDrawingOrder(int)>
pub fn AccessibilityNodeInfo::set_drawing_order(
  self : AccessibilityNodeInfo,
  drawing_order_in_parent : Int32,
) -> Unit {
  m_accessibility_node_info__set_drawing_order.invoke_void_i32(
    self.0,
    drawing_order_in_parent,
  )
}

///|
let m_accessibility_node_info__set_editable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setEditable", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setEditable(boolean)>
pub fn AccessibilityNodeInfo::set_editable(
  self : AccessibilityNodeInfo,
  editable : Bool,
) -> Unit {
  m_accessibility_node_info__set_editable.invoke_void_bool(self.0, editable)
}

///|
let m_accessibility_node_info__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setEnabled(boolean)>
pub fn AccessibilityNodeInfo::set_enabled(
  self : AccessibilityNodeInfo,
  enabled : Bool,
) -> Unit {
  m_accessibility_node_info__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_accessibility_node_info__set_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setError", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setError(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_error(
  self : AccessibilityNodeInfo,
  error : T,
) -> Unit {
  m_accessibility_node_info__set_error.invoke_void_obj(
    self.0,
    error.to_char_sequence(),
  )
}

///|
let m_accessibility_node_info__set_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setFocusable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setFocusable(boolean)>
pub fn AccessibilityNodeInfo::set_focusable(
  self : AccessibilityNodeInfo,
  focusable : Bool,
) -> Unit {
  m_accessibility_node_info__set_focusable.invoke_void_bool(self.0, focusable)
}

///|
let m_accessibility_node_info__set_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setFocused", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setFocused(boolean)>
pub fn AccessibilityNodeInfo::set_focused(
  self : AccessibilityNodeInfo,
  focused : Bool,
) -> Unit {
  m_accessibility_node_info__set_focused.invoke_void_bool(self.0, focused)
}

///|
let m_accessibility_node_info__set_granular_scrolling_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setGranularScrollingSupported",
  b"(Z)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setGranularScrollingSupported(boolean)>
pub fn AccessibilityNodeInfo::set_granular_scrolling_supported(
  self : AccessibilityNodeInfo,
  granular_scrolling_supported : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_accessibility_node_info__set_granular_scrolling_supported.invoke_void_bool(
    self.0,
    granular_scrolling_supported,
  )
}

///|
pub fn AccessibilityNodeInfo::set_granular_scrolling_supported_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_accessibility_node_info__set_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setHeading", b"(Z)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setHeading(boolean)>
pub fn AccessibilityNodeInfo::set_heading(
  self : AccessibilityNodeInfo,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_accessibility_node_info__set_heading.invoke_void_bool(self.0, is_heading)
}

///|
pub fn AccessibilityNodeInfo::set_heading_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__set_hint_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setHintText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setHintText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_hint_text(
  self : AccessibilityNodeInfo,
  hint_text : T,
) -> Unit {
  m_accessibility_node_info__set_hint_text.invoke_void_obj(
    self.0,
    hint_text.to_char_sequence(),
  )
}

///|
let m_accessibility_node_info__set_important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setImportantForAccessibility",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setImportantForAccessibility(boolean)>
pub fn AccessibilityNodeInfo::set_important_for_accessibility(
  self : AccessibilityNodeInfo,
  important : Bool,
) -> Unit {
  m_accessibility_node_info__set_important_for_accessibility.invoke_void_bool(
    self.0,
    important,
  )
}

///|
let m_accessibility_node_info__set_input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setInputType", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setInputType(int)>
pub fn AccessibilityNodeInfo::set_input_type(
  self : AccessibilityNodeInfo,
  input_type : Int32,
) -> Unit {
  m_accessibility_node_info__set_input_type.invoke_void_i32(self.0, input_type)
}

///|
let m_accessibility_node_info__set_label_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setLabelFor", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setLabelFor(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_label_for(
  self : AccessibilityNodeInfo,
  labeled : T,
) -> Unit {
  m_accessibility_node_info__set_label_for.invoke_void_obj(
    self.0,
    labeled.as_view().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_label_for_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setLabelFor", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setLabelFor(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_label_for_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Unit {
  m_accessibility_node_info__set_label_for_int.invoke_void_obj_i32(
    self.0,
    root.as_view().as_jobject(),
    virtual_descendant_id,
  )
}

///|
let m_accessibility_node_info__set_labeled_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setLabeledBy", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setLabeledBy(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_labeled_by(
  self : AccessibilityNodeInfo,
  label : T,
) -> Unit {
  m_accessibility_node_info__set_labeled_by.invoke_void_obj(
    self.0,
    label.as_view().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_labeled_by_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setLabeledBy", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setLabeledBy(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_labeled_by_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Unit {
  m_accessibility_node_info__set_labeled_by_int.invoke_void_obj_i32(
    self.0,
    root.as_view().as_jobject(),
    virtual_descendant_id,
  )
}

///|
let m_accessibility_node_info__set_live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setLiveRegion", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setLiveRegion(int)>
pub fn AccessibilityNodeInfo::set_live_region(
  self : AccessibilityNodeInfo,
  mode : Int32,
) -> Unit {
  m_accessibility_node_info__set_live_region.invoke_void_i32(self.0, mode)
}

///|
let m_accessibility_node_info__set_long_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setLongClickable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setLongClickable(boolean)>
pub fn AccessibilityNodeInfo::set_long_clickable(
  self : AccessibilityNodeInfo,
  long_clickable : Bool,
) -> Unit {
  m_accessibility_node_info__set_long_clickable.invoke_void_bool(
    self.0,
    long_clickable,
  )
}

///|
let m_accessibility_node_info__set_max_text_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setMaxTextLength", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setMaxTextLength(int)>
pub fn AccessibilityNodeInfo::set_max_text_length(
  self : AccessibilityNodeInfo,
  max : Int32,
) -> Unit {
  m_accessibility_node_info__set_max_text_length.invoke_void_i32(self.0, max)
}

///|
let m_accessibility_node_info__set_min_duration_between_content_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setMinDurationBetweenContentChanges",
  b"(Ljava/time/Duration;)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setMinDurationBetweenContentChanges(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] AccessibilityNodeInfo::set_min_duration_between_content_changes(
  self : AccessibilityNodeInfo,
  duration : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_accessibility_node_info__set_min_duration_between_content_changes.invoke_void_obj(
    self.0,
    duration.as_duration().as_jobject(),
  )
}

///|
pub fn AccessibilityNodeInfo::set_min_duration_between_content_changes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__set_movement_granularities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setMovementGranularities",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setMovementGranularities(int)>
pub fn AccessibilityNodeInfo::set_movement_granularities(
  self : AccessibilityNodeInfo,
  granularities : Int32,
) -> Unit {
  m_accessibility_node_info__set_movement_granularities.invoke_void_i32(
    self.0,
    granularities,
  )
}

///|
let m_accessibility_node_info__set_multi_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setMultiLine", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setMultiLine(boolean)>
pub fn AccessibilityNodeInfo::set_multi_line(
  self : AccessibilityNodeInfo,
  multi_line : Bool,
) -> Unit {
  m_accessibility_node_info__set_multi_line.invoke_void_bool(self.0, multi_line)
}

///|
let m_accessibility_node_info__set_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setPackageName", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setPackageName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_package_name(
  self : AccessibilityNodeInfo,
  package_name : T,
) -> Unit {
  m_accessibility_node_info__set_package_name.invoke_void_obj(
    self.0,
    package_name.to_char_sequence(),
  )
}

///|
let m_accessibility_node_info__set_pane_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setPaneTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_pane_title(
  self : AccessibilityNodeInfo,
  pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_accessibility_node_info__set_pane_title.invoke_void_obj(
    self.0,
    pane_title.to_char_sequence(),
  )
}

///|
pub fn AccessibilityNodeInfo::set_pane_title_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__set_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setParent", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setParent(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_parent(
  self : AccessibilityNodeInfo,
  parent : T,
) -> Unit {
  m_accessibility_node_info__set_parent.invoke_void_obj(
    self.0,
    parent.as_view().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_parent_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setParent", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setParent(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_parent_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Unit {
  m_accessibility_node_info__set_parent_int.invoke_void_obj_i32(
    self.0,
    root.as_view().as_jobject(),
    virtual_descendant_id,
  )
}

///|
let m_accessibility_node_info__set_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setPassword", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setPassword(boolean)>
pub fn AccessibilityNodeInfo::set_password(
  self : AccessibilityNodeInfo,
  password : Bool,
) -> Unit {
  m_accessibility_node_info__set_password.invoke_void_bool(self.0, password)
}

///|
let m_accessibility_node_info__set_query_from_app_process_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setQueryFromAppProcessEnabled",
  b"(Landroid/view/View;Z)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setQueryFromAppProcessEnabled(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_query_from_app_process_enabled(
  self : AccessibilityNodeInfo,
  view : T,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_accessibility_node_info__set_query_from_app_process_enabled.borrow_args(
    2,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_accessibility_node_info__set_query_from_app_process_enabled.invoke_void(
    self.0,
    args,
  )
  m_accessibility_node_info__set_query_from_app_process_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn AccessibilityNodeInfo::set_query_from_app_process_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__set_range_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setRangeInfo", b"(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setRangeInfo(android.view.accessibility.AccessibilityNodeInfo.RangeInfo)>
pub fn[T : IsAccessibilityNodeInfo_RangeInfo] AccessibilityNodeInfo::set_range_info(
  self : AccessibilityNodeInfo,
  range_info : T,
) -> Unit {
  m_accessibility_node_info__set_range_info.invoke_void_obj(
    self.0,
    range_info.as_accessibility_node_info_range_info().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_request_initial_accessibility_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setRequestInitialAccessibilityFocus",
  b"(Z)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setRequestInitialAccessibilityFocus(boolean)>
pub fn AccessibilityNodeInfo::set_request_initial_accessibility_focus(
  self : AccessibilityNodeInfo,
  request_initial_accessibility_focus : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_accessibility_node_info__set_request_initial_accessibility_focus.invoke_void_bool(
    self.0,
    request_initial_accessibility_focus,
  )
}

///|
pub fn AccessibilityNodeInfo::set_request_initial_accessibility_focus_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_node_info__set_screen_reader_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setScreenReaderFocusable",
  b"(Z)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setScreenReaderFocusable(boolean)>
pub fn AccessibilityNodeInfo::set_screen_reader_focusable(
  self : AccessibilityNodeInfo,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_accessibility_node_info__set_screen_reader_focusable.invoke_void_bool(
    self.0,
    screen_reader_focusable,
  )
}

///|
pub fn AccessibilityNodeInfo::set_screen_reader_focusable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__set_scrollable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setScrollable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setScrollable(boolean)>
pub fn AccessibilityNodeInfo::set_scrollable(
  self : AccessibilityNodeInfo,
  scrollable : Bool,
) -> Unit {
  m_accessibility_node_info__set_scrollable.invoke_void_bool(self.0, scrollable)
}

///|
let m_accessibility_node_info__set_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setSelected", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setSelected(boolean)>
pub fn AccessibilityNodeInfo::set_selected(
  self : AccessibilityNodeInfo,
  selected : Bool,
) -> Unit {
  m_accessibility_node_info__set_selected.invoke_void_bool(self.0, selected)
}

///|
let m_accessibility_node_info__set_showing_hint_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setShowingHintText", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setShowingHintText(boolean)>
pub fn AccessibilityNodeInfo::set_showing_hint_text(
  self : AccessibilityNodeInfo,
  showing_hint_text : Bool,
) -> Unit {
  m_accessibility_node_info__set_showing_hint_text.invoke_void_bool(
    self.0,
    showing_hint_text,
  )
}

///|
let m_accessibility_node_info__set_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setSource", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setSource(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_source(
  self : AccessibilityNodeInfo,
  source : T,
) -> Unit {
  m_accessibility_node_info__set_source.invoke_void_obj(
    self.0,
    source.as_view().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_source_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setSource", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setSource(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_source_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Unit {
  m_accessibility_node_info__set_source_int.invoke_void_obj_i32(
    self.0,
    root.as_view().as_jobject(),
    virtual_descendant_id,
  )
}

///|
let m_accessibility_node_info__set_state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setStateDescription", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_state_description(
  self : AccessibilityNodeInfo,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_accessibility_node_info__set_state_description.invoke_void_obj(
    self.0,
    state_description.to_char_sequence(),
  )
}

///|
pub fn AccessibilityNodeInfo::set_state_description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_text(
  self : AccessibilityNodeInfo,
  text : T,
) -> Unit {
  m_accessibility_node_info__set_text.invoke_void_obj(
    self.0,
    text.to_char_sequence(),
  )
}

///|
let m_accessibility_node_info__set_text_entry_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTextEntryKey", b"(Z)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTextEntryKey(boolean)>
pub fn AccessibilityNodeInfo::set_text_entry_key(
  self : AccessibilityNodeInfo,
  is_text_entry_key : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_accessibility_node_info__set_text_entry_key.invoke_void_bool(
    self.0,
    is_text_entry_key,
  )
}

///|
pub fn AccessibilityNodeInfo::set_text_entry_key_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info__set_text_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTextSelectable", b"(Z)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTextSelectable(boolean)>
pub fn AccessibilityNodeInfo::set_text_selectable(
  self : AccessibilityNodeInfo,
  selectable_text : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_accessibility_node_info__set_text_selectable.invoke_void_bool(
    self.0,
    selectable_text,
  )
}

///|
pub fn AccessibilityNodeInfo::set_text_selectable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info__set_text_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTextSelection", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTextSelection(int,%20int)>
pub fn AccessibilityNodeInfo::set_text_selection(
  self : AccessibilityNodeInfo,
  start : Int32,
  end : Int32,
) -> Unit {
  m_accessibility_node_info__set_text_selection.invoke_void_i32_i32(
    self.0,
    start,
    end,
  )
}

///|
let m_accessibility_node_info__set_tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTooltipText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo::set_tooltip_text(
  self : AccessibilityNodeInfo,
  tooltip_text : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_accessibility_node_info__set_tooltip_text.invoke_void_obj(
    self.0,
    tooltip_text.to_char_sequence(),
  )
}

///|
pub fn AccessibilityNodeInfo::set_tooltip_text_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__set_touch_delegate_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTouchDelegateInfo", b"(Landroid/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTouchDelegateInfo(android.view.accessibility.AccessibilityNodeInfo.TouchDelegateInfo)>
pub fn[T : IsAccessibilityNodeInfo_TouchDelegateInfo] AccessibilityNodeInfo::set_touch_delegate_info(
  self : AccessibilityNodeInfo,
  delegated_info : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_accessibility_node_info__set_touch_delegate_info.invoke_void_obj(
    self.0,
    delegated_info.as_accessibility_node_info_touch_delegate_info().as_jobject(),
  )
}

///|
pub fn AccessibilityNodeInfo::set_touch_delegate_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info__set_traversal_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTraversalAfter", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTraversalAfter(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_traversal_after(
  self : AccessibilityNodeInfo,
  view : T,
) -> Unit {
  m_accessibility_node_info__set_traversal_after.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_traversal_after_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTraversalAfter", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTraversalAfter(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_traversal_after_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Unit {
  m_accessibility_node_info__set_traversal_after_int.invoke_void_obj_i32(
    self.0,
    root.as_view().as_jobject(),
    virtual_descendant_id,
  )
}

///|
let m_accessibility_node_info__set_traversal_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTraversalBefore", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTraversalBefore(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_traversal_before(
  self : AccessibilityNodeInfo,
  view : T,
) -> Unit {
  m_accessibility_node_info__set_traversal_before.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_accessibility_node_info__set_traversal_before_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setTraversalBefore", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setTraversalBefore(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityNodeInfo::set_traversal_before_int(
  self : AccessibilityNodeInfo,
  root : T,
  virtual_descendant_id : Int32,
) -> Unit {
  m_accessibility_node_info__set_traversal_before_int.invoke_void_obj_i32(
    self.0,
    root.as_view().as_jobject(),
    virtual_descendant_id,
  )
}

///|
let m_accessibility_node_info__set_unique_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setUniqueId", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setUniqueId(java.lang.String)>
pub fn AccessibilityNodeInfo::set_unique_id(
  self : AccessibilityNodeInfo,
  unique_id : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_accessibility_node_info__set_unique_id.borrow_args(1)
  args.set_string_opt(0, unique_id)
  m_accessibility_node_info__set_unique_id.invoke_void(self.0, args)
  args.drop_locals()
  m_accessibility_node_info__set_unique_id.release_args()
}

///|
pub fn AccessibilityNodeInfo::set_unique_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info__set_view_id_resource_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setViewIdResourceName",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setViewIdResourceName(java.lang.String)>
pub fn AccessibilityNodeInfo::set_view_id_resource_name(
  self : AccessibilityNodeInfo,
  view_id_res_name : String,
) -> Unit {
  let args = m_accessibility_node_info__set_view_id_resource_name.borrow_args(1)
  args.set_string(0, view_id_res_name)
  m_accessibility_node_info__set_view_id_resource_name.invoke_void(self.0, args)
  args.drop_locals()
  m_accessibility_node_info__set_view_id_resource_name.release_args()
}

///|
let m_accessibility_node_info__set_visible_to_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"setVisibleToUser", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setVisibleToUser(boolean)>
pub fn AccessibilityNodeInfo::set_visible_to_user(
  self : AccessibilityNodeInfo,
  visible_to_user : Bool,
) -> Unit {
  m_accessibility_node_info__set_visible_to_user.invoke_void_bool(
    self.0,
    visible_to_user,
  )
}

///|
let m_accessibility_node_info__state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getStateDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getStateDescription()>
pub fn AccessibilityNodeInfo::state_description(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_accessibility_node_info__state_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::state_description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getText()>
pub fn AccessibilityNodeInfo::text(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_node_info__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__text_selection_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getTextSelectionEnd", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getTextSelectionEnd()>
pub fn AccessibilityNodeInfo::text_selection_end(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__text_selection_end.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__text_selection_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getTextSelectionStart",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getTextSelectionStart()>
pub fn AccessibilityNodeInfo::text_selection_start(
  self : AccessibilityNodeInfo,
) -> Int32 {
  let value = m_accessibility_node_info__text_selection_start.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#toString()>
pub fn AccessibilityNodeInfo::to_string_(
  self : AccessibilityNodeInfo,
) -> String? {
  let value = m_accessibility_node_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_accessibility_node_info__tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getTooltipText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getTooltipText()>
pub fn AccessibilityNodeInfo::tooltip_text(
  self : AccessibilityNodeInfo,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_accessibility_node_info__tooltip_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::tooltip_text_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_node_info__touch_delegate_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getTouchDelegateInfo", b"()Landroid/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getTouchDelegateInfo()>
pub fn AccessibilityNodeInfo::touch_delegate_info(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo_TouchDelegateInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_accessibility_node_info__touch_delegate_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_TouchDelegateInfo::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo::touch_delegate_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_accessibility_node_info__traversal_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getTraversalAfter", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getTraversalAfter()>
pub fn AccessibilityNodeInfo::traversal_after(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__traversal_after.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__traversal_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getTraversalBefore", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getTraversalBefore()>
pub fn AccessibilityNodeInfo::traversal_before(
  self : AccessibilityNodeInfo,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_info__traversal_before.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__unique_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getUniqueId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getUniqueId()>
pub fn AccessibilityNodeInfo::unique_id(
  self : AccessibilityNodeInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_node_info__unique_id.invoke_string_0(self.0)
  value
}

///|
pub fn AccessibilityNodeInfo::unique_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_node_info__view_id_resource_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getViewIdResourceName",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getViewIdResourceName()>
pub fn AccessibilityNodeInfo::view_id_resource_name(
  self : AccessibilityNodeInfo,
) -> String? {
  let value = m_accessibility_node_info__view_id_resource_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info__window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getWindow", b"()Landroid/view/accessibility/AccessibilityWindowInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getWindow()>
pub fn AccessibilityNodeInfo::window(
  self : AccessibilityNodeInfo,
) -> AccessibilityWindowInfo? {
  let value = m_accessibility_node_info__window.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityWindowInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info__window_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"getWindowId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#getWindowId()>
pub fn AccessibilityNodeInfo::window_id(self : AccessibilityNodeInfo) -> Int32 {
  let value = m_accessibility_node_info__window_id.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_node_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AccessibilityNodeInfo::write_to_parcel(
  self : AccessibilityNodeInfo,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_accessibility_node_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo::cast(
  obj : T,
) -> AccessibilityNodeInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
