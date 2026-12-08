///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord>
/// java: android.view.accessibility.AccessibilityRecord
pub struct AccessibilityRecord(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityRecord with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityRecord with fn from_jobject(
  obj,
) {
  AccessibilityRecord(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityRecord with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityRecord")
}

///|
pub impl Eq for AccessibilityRecord with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityRecord with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityRecord with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityRecord with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityRecord with Eq::{equal, not_equal}

///|
pub extend AccessibilityRecord with Hash::{hash_combine, hash}

///|
pub extend AccessibilityRecord with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityRecord with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityRecord",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityRecord with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityRecord {
  fn as_accessibility_record(Self) -> AccessibilityRecord
}

///|
pub impl IsAccessibilityRecord for AccessibilityRecord with fn as_accessibility_record(
  self,
) {
  self
}

///|
pub extend AccessibilityRecord with IsAccessibilityRecord::{
  as_accessibility_record,
}

///|
pub impl @JavaLang.IsObject for AccessibilityRecord with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityRecord with @JavaLang.IsObject::{as_object}

///|
let m_accessibility_record__added_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getAddedCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getAddedCount()>
pub fn AccessibilityRecord::added_count(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__added_count.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__before_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getBeforeText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getBeforeText()>
pub fn AccessibilityRecord::before_text(
  self : AccessibilityRecord,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_record__before_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_record__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getClassName()>
pub fn AccessibilityRecord::class_name(
  self : AccessibilityRecord,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_record__class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_record__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getContentDescription()>
pub fn AccessibilityRecord::content_description(
  self : AccessibilityRecord,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_record__content_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_record__current_item_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getCurrentItemIndex", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getCurrentItemIndex()>
pub fn AccessibilityRecord::current_item_index(
  self : AccessibilityRecord,
) -> Int32 {
  let value = m_accessibility_record__current_item_index.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getDisplayId", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getDisplayId()>
pub fn AccessibilityRecord::display_id(
  self : AccessibilityRecord,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_record__display_id.invoke_i32_0(self.0)
  value
}

///|
pub fn AccessibilityRecord::display_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_record__from_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getFromIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getFromIndex()>
pub fn AccessibilityRecord::from_index(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__from_index.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__get_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getSource", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getSource(int)>
pub fn AccessibilityRecord::get_source(
  self : AccessibilityRecord,
  prefetching_strategy : Int32,
) -> AccessibilityNodeInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_record__get_source.invoke_obj_i32(
    self.0,
    prefetching_strategy,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
pub fn AccessibilityRecord::get_source_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_record__is_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"isChecked", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isChecked()>
pub fn AccessibilityRecord::is_checked(self : AccessibilityRecord) -> Bool {
  let value = m_accessibility_record__is_checked.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_record__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isEnabled()>
pub fn AccessibilityRecord::is_enabled(self : AccessibilityRecord) -> Bool {
  let value = m_accessibility_record__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_record__is_full_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"isFullScreen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isFullScreen()>
pub fn AccessibilityRecord::is_full_screen(self : AccessibilityRecord) -> Bool {
  let value = m_accessibility_record__is_full_screen.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_record__is_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"isPassword", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isPassword()>
pub fn AccessibilityRecord::is_password(self : AccessibilityRecord) -> Bool {
  let value = m_accessibility_record__is_password.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_record__is_scrollable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"isScrollable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isScrollable()>
pub fn AccessibilityRecord::is_scrollable(self : AccessibilityRecord) -> Bool {
  let value = m_accessibility_record__is_scrollable.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_record__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getItemCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getItemCount()>
pub fn AccessibilityRecord::item_count(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__max_scroll_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getMaxScrollX", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getMaxScrollX()>
pub fn AccessibilityRecord::max_scroll_x(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__max_scroll_x.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__max_scroll_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getMaxScrollY", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getMaxScrollY()>
pub fn AccessibilityRecord::max_scroll_y(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__max_scroll_y.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#AccessibilityRecord()>
pub fn AccessibilityRecord::new() -> AccessibilityRecord raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_record__new.invoke_new_0()
  match made {
    Some(obj) => AccessibilityRecord::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityRecord::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityRecord::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_record__new_accessibility_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"<init>", b"(Landroid/view/accessibility/AccessibilityRecord;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#AccessibilityRecord(android.view.accessibility.AccessibilityRecord)>
pub fn[T : IsAccessibilityRecord] AccessibilityRecord::new_accessibility_record(
  record : T,
) -> AccessibilityRecord raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_record__new_accessibility_record.invoke_new_obj(
    record.as_accessibility_record().as_jobject(),
  )
  match made {
    Some(obj) => AccessibilityRecord::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityRecord::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityRecord::new_accessibility_record_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_record__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"obtain", b"()Landroid/view/accessibility/AccessibilityRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#obtain()>
pub fn AccessibilityRecord::obtain() -> AccessibilityRecord {
  let value = m_accessibility_record__obtain.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityRecord::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AccessibilityRecord::from_jobject(obj)
  }
}

///|
let m_accessibility_record__obtain_accessibility_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"obtain", b"(Landroid/view/accessibility/AccessibilityRecord;)Landroid/view/accessibility/AccessibilityRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#obtain(android.view.accessibility.AccessibilityRecord)>
pub fn[T : IsAccessibilityRecord] AccessibilityRecord::obtain_accessibility_record(
  record : T,
) -> AccessibilityRecord {
  let value = m_accessibility_record__obtain_accessibility_record.invoke_static_obj_obj(
    record.as_accessibility_record().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AccessibilityRecord::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AccessibilityRecord::from_jobject(obj)
  }
}

///|
let m_accessibility_record__parcelable_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getParcelableData", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getParcelableData()>
pub fn AccessibilityRecord::parcelable_data(
  self : AccessibilityRecord,
) -> @AndroidOs.Parcelable? {
  let value = m_accessibility_record__parcelable_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_accessibility_record__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"recycle", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#recycle()>
pub fn AccessibilityRecord::recycle(self : AccessibilityRecord) -> Unit {
  m_accessibility_record__recycle.invoke_void_0(self.0)
}

///|
let m_accessibility_record__removed_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getRemovedCount", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getRemovedCount()>
pub fn AccessibilityRecord::removed_count(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__removed_count.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__scroll_delta_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getScrollDeltaX", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollDeltaX()>
pub fn AccessibilityRecord::scroll_delta_x(
  self : AccessibilityRecord,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_accessibility_record__scroll_delta_x.invoke_i32_0(self.0)
  value
}

///|
pub fn AccessibilityRecord::scroll_delta_x_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_record__scroll_delta_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getScrollDeltaY", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollDeltaY()>
pub fn AccessibilityRecord::scroll_delta_y(
  self : AccessibilityRecord,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_accessibility_record__scroll_delta_y.invoke_i32_0(self.0)
  value
}

///|
pub fn AccessibilityRecord::scroll_delta_y_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_record__scroll_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getScrollX", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollX()>
pub fn AccessibilityRecord::scroll_x(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__scroll_x.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__scroll_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getScrollY", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollY()>
pub fn AccessibilityRecord::scroll_y(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__scroll_y.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__set_added_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setAddedCount", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setAddedCount(int)>
pub fn AccessibilityRecord::set_added_count(
  self : AccessibilityRecord,
  added_count : Int32,
) -> Unit {
  m_accessibility_record__set_added_count.invoke_void_i32(self.0, added_count)
}

///|
let m_accessibility_record__set_before_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setBeforeText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setBeforeText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityRecord::set_before_text(
  self : AccessibilityRecord,
  before_text : T,
) -> Unit {
  m_accessibility_record__set_before_text.invoke_void_obj(
    self.0,
    before_text.to_char_sequence(),
  )
}

///|
let m_accessibility_record__set_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setChecked", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setChecked(boolean)>
pub fn AccessibilityRecord::set_checked(
  self : AccessibilityRecord,
  is_checked : Bool,
) -> Unit {
  m_accessibility_record__set_checked.invoke_void_bool(self.0, is_checked)
}

///|
let m_accessibility_record__set_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setClassName", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setClassName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityRecord::set_class_name(
  self : AccessibilityRecord,
  class_name : T,
) -> Unit {
  m_accessibility_record__set_class_name.invoke_void_obj(
    self.0,
    class_name.to_char_sequence(),
  )
}

///|
let m_accessibility_record__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setContentDescription", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityRecord::set_content_description(
  self : AccessibilityRecord,
  content_description : T,
) -> Unit {
  m_accessibility_record__set_content_description.invoke_void_obj(
    self.0,
    content_description.to_char_sequence(),
  )
}

///|
let m_accessibility_record__set_current_item_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setCurrentItemIndex", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setCurrentItemIndex(int)>
pub fn AccessibilityRecord::set_current_item_index(
  self : AccessibilityRecord,
  current_item_index : Int32,
) -> Unit {
  m_accessibility_record__set_current_item_index.invoke_void_i32(
    self.0,
    current_item_index,
  )
}

///|
let m_accessibility_record__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setEnabled(boolean)>
pub fn AccessibilityRecord::set_enabled(
  self : AccessibilityRecord,
  is_enabled : Bool,
) -> Unit {
  m_accessibility_record__set_enabled.invoke_void_bool(self.0, is_enabled)
}

///|
let m_accessibility_record__set_from_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setFromIndex", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setFromIndex(int)>
pub fn AccessibilityRecord::set_from_index(
  self : AccessibilityRecord,
  from_index : Int32,
) -> Unit {
  m_accessibility_record__set_from_index.invoke_void_i32(self.0, from_index)
}

///|
let m_accessibility_record__set_full_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setFullScreen", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setFullScreen(boolean)>
pub fn AccessibilityRecord::set_full_screen(
  self : AccessibilityRecord,
  is_full_screen : Bool,
) -> Unit {
  m_accessibility_record__set_full_screen.invoke_void_bool(
    self.0,
    is_full_screen,
  )
}

///|
let m_accessibility_record__set_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setItemCount", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setItemCount(int)>
pub fn AccessibilityRecord::set_item_count(
  self : AccessibilityRecord,
  item_count : Int32,
) -> Unit {
  m_accessibility_record__set_item_count.invoke_void_i32(self.0, item_count)
}

///|
let m_accessibility_record__set_max_scroll_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setMaxScrollX", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setMaxScrollX(int)>
pub fn AccessibilityRecord::set_max_scroll_x(
  self : AccessibilityRecord,
  max_scroll_x : Int32,
) -> Unit {
  m_accessibility_record__set_max_scroll_x.invoke_void_i32(self.0, max_scroll_x)
}

///|
let m_accessibility_record__set_max_scroll_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setMaxScrollY", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setMaxScrollY(int)>
pub fn AccessibilityRecord::set_max_scroll_y(
  self : AccessibilityRecord,
  max_scroll_y : Int32,
) -> Unit {
  m_accessibility_record__set_max_scroll_y.invoke_void_i32(self.0, max_scroll_y)
}

///|
let m_accessibility_record__set_parcelable_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setParcelableData", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setParcelableData(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] AccessibilityRecord::set_parcelable_data(
  self : AccessibilityRecord,
  parcelable_data : T?,
) -> Unit {
  let held0 = match parcelable_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_accessibility_record__set_parcelable_data.invoke_void_obj(self.0, held0)
}

///|
let m_accessibility_record__set_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setPassword", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setPassword(boolean)>
pub fn AccessibilityRecord::set_password(
  self : AccessibilityRecord,
  is_password : Bool,
) -> Unit {
  m_accessibility_record__set_password.invoke_void_bool(self.0, is_password)
}

///|
let m_accessibility_record__set_removed_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setRemovedCount", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setRemovedCount(int)>
pub fn AccessibilityRecord::set_removed_count(
  self : AccessibilityRecord,
  removed_count : Int32,
) -> Unit {
  m_accessibility_record__set_removed_count.invoke_void_i32(
    self.0,
    removed_count,
  )
}

///|
let m_accessibility_record__set_scroll_delta_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setScrollDeltaX", b"(I)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollDeltaX(int)>
pub fn AccessibilityRecord::set_scroll_delta_x(
  self : AccessibilityRecord,
  scroll_delta_x : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_accessibility_record__set_scroll_delta_x.invoke_void_i32(
    self.0,
    scroll_delta_x,
  )
}

///|
pub fn AccessibilityRecord::set_scroll_delta_x_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_record__set_scroll_delta_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setScrollDeltaY", b"(I)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollDeltaY(int)>
pub fn AccessibilityRecord::set_scroll_delta_y(
  self : AccessibilityRecord,
  scroll_delta_y : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_accessibility_record__set_scroll_delta_y.invoke_void_i32(
    self.0,
    scroll_delta_y,
  )
}

///|
pub fn AccessibilityRecord::set_scroll_delta_y_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_record__set_scroll_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setScrollX", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollX(int)>
pub fn AccessibilityRecord::set_scroll_x(
  self : AccessibilityRecord,
  scroll_x : Int32,
) -> Unit {
  m_accessibility_record__set_scroll_x.invoke_void_i32(self.0, scroll_x)
}

///|
let m_accessibility_record__set_scroll_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setScrollY", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollY(int)>
pub fn AccessibilityRecord::set_scroll_y(
  self : AccessibilityRecord,
  scroll_y : Int32,
) -> Unit {
  m_accessibility_record__set_scroll_y.invoke_void_i32(self.0, scroll_y)
}

///|
let m_accessibility_record__set_scrollable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setScrollable", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollable(boolean)>
pub fn AccessibilityRecord::set_scrollable(
  self : AccessibilityRecord,
  scrollable : Bool,
) -> Unit {
  m_accessibility_record__set_scrollable.invoke_void_bool(self.0, scrollable)
}

///|
let m_accessibility_record__set_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setSource", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setSource(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityRecord::set_source(
  self : AccessibilityRecord,
  source : T?,
) -> Unit {
  let held0 = match source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  m_accessibility_record__set_source.invoke_void_obj(self.0, held0)
}

///|
let m_accessibility_record__set_source_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setSource", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setSource(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityRecord::set_source_int(
  self : AccessibilityRecord,
  root : T?,
  virtual_descendant_id : Int32,
) -> Unit {
  let held0 = match root {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  m_accessibility_record__set_source_int.invoke_void_obj_i32(
    self.0,
    held0,
    virtual_descendant_id,
  )
}

///|
let m_accessibility_record__set_to_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"setToIndex", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setToIndex(int)>
pub fn AccessibilityRecord::set_to_index(
  self : AccessibilityRecord,
  to_index : Int32,
) -> Unit {
  m_accessibility_record__set_to_index.invoke_void_i32(self.0, to_index)
}

///|
let m_accessibility_record__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getSource", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getSource()>
pub fn AccessibilityRecord::source(
  self : AccessibilityRecord,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_record__source.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_record__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getText", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getText()>
pub fn AccessibilityRecord::text(
  self : AccessibilityRecord,
) -> @JavaUtil.List[@JavaLang.CharSequence] {
  let value = m_accessibility_record__text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_accessibility_record__to_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getToIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getToIndex()>
pub fn AccessibilityRecord::to_index(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__to_index.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_record__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#toString()>
pub fn AccessibilityRecord::to_string_(self : AccessibilityRecord) -> String? {
  let value = m_accessibility_record__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_accessibility_record__window_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRecord", b"getWindowId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getWindowId()>
pub fn AccessibilityRecord::window_id(self : AccessibilityRecord) -> Int32 {
  let value = m_accessibility_record__window_id.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityRecord::cast(
  obj : T,
) -> AccessibilityRecord? {
  @JniRuntime.cast(obj.as_jobject())
}
