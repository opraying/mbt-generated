///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo>
/// java: android.view.inputmethod.EditorInfo
pub struct EditorInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EditorInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EditorInfo with fn from_jobject(obj) {
  EditorInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for EditorInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/EditorInfo")
}

///|
pub impl Eq for EditorInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EditorInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EditorInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EditorInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EditorInfo with Eq::{equal, not_equal}

///|
pub extend EditorInfo with Hash::{hash_combine, hash}

///|
pub extend EditorInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for EditorInfo with fn to_repr(self) {
  @debug.Repr::opaque_("EditorInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EditorInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditorInfo {
  fn as_editor_info(Self) -> EditorInfo
}

///|
pub impl IsEditorInfo for EditorInfo with fn as_editor_info(self) {
  self
}

///|
pub extend EditorInfo with IsEditorInfo::{as_editor_info}

///|
pub impl @AndroidOs.IsParcelable for EditorInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend EditorInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsInputType for EditorInfo with fn as_input_type(self) {
  @AndroidText.InputType::from_jobject(self.0)
}

///|
pub extend EditorInfo with @AndroidText.IsInputType::{as_input_type}

///|
pub impl @JavaLang.IsObject for EditorInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EditorInfo with @JavaLang.IsObject::{as_object}

///|
let f_editor_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/EditorInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#CREATOR>
pub fn EditorInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_editor_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_DONE>
pub const EditorInfo_IME_ACTION_DONE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_GO>
pub const EditorInfo_IME_ACTION_GO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_NEXT>
pub const EditorInfo_IME_ACTION_NEXT : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_NONE>
pub const EditorInfo_IME_ACTION_NONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_PREVIOUS>
pub const EditorInfo_IME_ACTION_PREVIOUS : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_SEARCH>
pub const EditorInfo_IME_ACTION_SEARCH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_SEND>
pub const EditorInfo_IME_ACTION_SEND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_ACTION_UNSPECIFIED>
pub const EditorInfo_IME_ACTION_UNSPECIFIED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_FORCE_ASCII>
pub const EditorInfo_IME_FLAG_FORCE_ASCII : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_NAVIGATE_NEXT>
pub const EditorInfo_IME_FLAG_NAVIGATE_NEXT : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_NAVIGATE_PREVIOUS>
pub const EditorInfo_IME_FLAG_NAVIGATE_PREVIOUS : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_NO_ACCESSORY_ACTION>
pub const EditorInfo_IME_FLAG_NO_ACCESSORY_ACTION : Int32 = 536870912

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_NO_ENTER_ACTION>
pub const EditorInfo_IME_FLAG_NO_ENTER_ACTION : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_NO_EXTRACT_UI>
pub const EditorInfo_IME_FLAG_NO_EXTRACT_UI : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_NO_FULLSCREEN>
pub const EditorInfo_IME_FLAG_NO_FULLSCREEN : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_FLAG_NO_PERSONALIZED_LEARNING>
pub const EditorInfo_IME_FLAG_NO_PERSONALIZED_LEARNING : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_MASK_ACTION>
pub const EditorInfo_IME_MASK_ACTION : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#IME_NULL>
pub const EditorInfo_IME_NULL : Int32 = 0

///|
let f_editor_info__action_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"actionId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#actionId>
pub fn EditorInfo::get_action_id(self : EditorInfo) -> Int32 {
  f_editor_info__action_id.get_i32(self.0)
}

///|
pub fn EditorInfo::set_action_id(self : EditorInfo, value : Int32) -> Unit {
  f_editor_info__action_id.set_i32(self.0, value)
}

///|
let f_editor_info__action_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"actionLabel", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#actionLabel>
pub fn EditorInfo::get_action_label(
  self : EditorInfo,
) -> @JavaLang.CharSequence? {
  match f_editor_info__action_label.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::set_action_label(self : EditorInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_editor_info__action_label.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_editor_info__content_mime_types : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"contentMimeTypes", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#contentMimeTypes>
pub fn EditorInfo::get_content_mime_types(
  self : EditorInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_editor_info__content_mime_types.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::set_content_mime_types(
  self : EditorInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  f_editor_info__content_mime_types.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_editor_info__extras : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"extras", b"Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#extras>
pub fn EditorInfo::get_extras(self : EditorInfo) -> @AndroidOs.Bundle? {
  match f_editor_info__extras.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::set_extras(
  self : EditorInfo,
  value : @AndroidOs.Bundle,
) -> Unit {
  f_editor_info__extras.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_editor_info__field_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"fieldId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#fieldId>
pub fn EditorInfo::get_field_id(self : EditorInfo) -> Int32 {
  f_editor_info__field_id.get_i32(self.0)
}

///|
pub fn EditorInfo::set_field_id(self : EditorInfo, value : Int32) -> Unit {
  f_editor_info__field_id.set_i32(self.0, value)
}

///|
let f_editor_info__field_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"fieldName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#fieldName>
pub fn EditorInfo::get_field_name(self : EditorInfo) -> String? {
  match f_editor_info__field_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn EditorInfo::set_field_name(self : EditorInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_editor_info__field_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_editor_info__hint_locales : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"hintLocales", b"Landroid/os/LocaleList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#hintLocales>
pub fn EditorInfo::get_hint_locales(
  self : EditorInfo,
) -> @AndroidOs.LocaleList? {
  match f_editor_info__hint_locales.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.LocaleList::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::set_hint_locales(
  self : EditorInfo,
  value : @AndroidOs.LocaleList?,
) -> Unit {
  f_editor_info__hint_locales.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_editor_info__hint_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"hintText", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#hintText>
pub fn EditorInfo::get_hint_text(self : EditorInfo) -> @JavaLang.CharSequence? {
  match f_editor_info__hint_text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::set_hint_text(self : EditorInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_editor_info__hint_text.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_editor_info__ime_options : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"imeOptions", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#imeOptions>
pub fn EditorInfo::get_ime_options(self : EditorInfo) -> Int32 {
  f_editor_info__ime_options.get_i32(self.0)
}

///|
pub fn EditorInfo::set_ime_options(self : EditorInfo, value : Int32) -> Unit {
  f_editor_info__ime_options.set_i32(self.0, value)
}

///|
let f_editor_info__initial_caps_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"initialCapsMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#initialCapsMode>
pub fn EditorInfo::get_initial_caps_mode(self : EditorInfo) -> Int32 {
  f_editor_info__initial_caps_mode.get_i32(self.0)
}

///|
pub fn EditorInfo::set_initial_caps_mode(
  self : EditorInfo,
  value : Int32,
) -> Unit {
  f_editor_info__initial_caps_mode.set_i32(self.0, value)
}

///|
let f_editor_info__initial_sel_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"initialSelEnd", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#initialSelEnd>
pub fn EditorInfo::get_initial_sel_end(self : EditorInfo) -> Int32 {
  f_editor_info__initial_sel_end.get_i32(self.0)
}

///|
pub fn EditorInfo::set_initial_sel_end(
  self : EditorInfo,
  value : Int32,
) -> Unit {
  f_editor_info__initial_sel_end.set_i32(self.0, value)
}

///|
let f_editor_info__initial_sel_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"initialSelStart", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#initialSelStart>
pub fn EditorInfo::get_initial_sel_start(self : EditorInfo) -> Int32 {
  f_editor_info__initial_sel_start.get_i32(self.0)
}

///|
pub fn EditorInfo::set_initial_sel_start(
  self : EditorInfo,
  value : Int32,
) -> Unit {
  f_editor_info__initial_sel_start.set_i32(self.0, value)
}

///|
let f_editor_info__input_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"inputType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#inputType>
pub fn EditorInfo::get_input_type(self : EditorInfo) -> Int32 {
  f_editor_info__input_type.get_i32(self.0)
}

///|
pub fn EditorInfo::set_input_type(self : EditorInfo, value : Int32) -> Unit {
  f_editor_info__input_type.set_i32(self.0, value)
}

///|
let f_editor_info__label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"label", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#label>
pub fn EditorInfo::get_label(self : EditorInfo) -> @JavaLang.CharSequence? {
  match f_editor_info__label.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::set_label(self : EditorInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_editor_info__label.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_editor_info__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"packageName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#packageName>
pub fn EditorInfo::get_package_name(self : EditorInfo) -> String? {
  match f_editor_info__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn EditorInfo::set_package_name(self : EditorInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_editor_info__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_editor_info__private_ime_options : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorInfo", b"privateImeOptions", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#privateImeOptions>
pub fn EditorInfo::get_private_ime_options(self : EditorInfo) -> String? {
  match f_editor_info__private_ime_options.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn EditorInfo::set_private_ime_options(
  self : EditorInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_editor_info__private_ime_options.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_editor_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#describeContents()>
pub fn EditorInfo::describe_contents(self : EditorInfo) -> Int32 {
  let value = m_editor_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_editor_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] EditorInfo::dump(
  self : EditorInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_editor_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_editor_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_editor_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_editor_info__get_initial_selected_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"getInitialSelectedText", b"(I)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#getInitialSelectedText(int)>
pub fn EditorInfo::get_initial_selected_text(
  self : EditorInfo,
  flags : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_editor_info__get_initial_selected_text.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::get_initial_selected_text_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_editor_info__get_initial_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"getInitialSurroundingText", b"(III)Landroid/view/inputmethod/SurroundingText;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#getInitialSurroundingText(int,%20int,%20int)>
pub fn EditorInfo::get_initial_surrounding_text(
  self : EditorInfo,
  before_length : Int32,
  after_length : Int32,
  flags : Int32,
) -> SurroundingText? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_editor_info__get_initial_surrounding_text.borrow_args(3)
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  args.set_i32(2, flags)
  let value = m_editor_info__get_initial_surrounding_text.invoke_obj(
    self.0,
    args,
  )
  m_editor_info__get_initial_surrounding_text.release_args()
  match value {
    None => None
    Some(obj) => Some(SurroundingText::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::get_initial_surrounding_text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_editor_info__get_initial_text_after_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"getInitialTextAfterCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#getInitialTextAfterCursor(int,%20int)>
pub fn EditorInfo::get_initial_text_after_cursor(
  self : EditorInfo,
  length : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_editor_info__get_initial_text_after_cursor.invoke_obj_i32_i32(
    self.0,
    length,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::get_initial_text_after_cursor_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_editor_info__get_initial_text_before_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"getInitialTextBeforeCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#getInitialTextBeforeCursor(int,%20int)>
pub fn EditorInfo::get_initial_text_before_cursor(
  self : EditorInfo,
  length : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_editor_info__get_initial_text_before_cursor.invoke_obj_i32_i32(
    self.0,
    length,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn EditorInfo::get_initial_text_before_cursor_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_editor_info__initial_tool_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"getInitialToolType", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#getInitialToolType()>
pub fn EditorInfo::initial_tool_type(
  self : EditorInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_editor_info__initial_tool_type.invoke_i32_0(self.0)
  value
}

///|
pub fn EditorInfo::initial_tool_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_editor_info__is_stylus_handwriting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"isStylusHandwritingEnabled", b"()Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#isStylusHandwritingEnabled()>
pub fn EditorInfo::is_stylus_handwriting_enabled(
  self : EditorInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_editor_info__is_stylus_handwriting_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn EditorInfo::is_stylus_handwriting_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_editor_info__make_compatible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"makeCompatible", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#makeCompatible(int)>
pub fn EditorInfo::make_compatible(
  self : EditorInfo,
  target_sdk_version : Int32,
) -> Unit {
  m_editor_info__make_compatible.invoke_void_i32(self.0, target_sdk_version)
}

///|
let m_editor_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#EditorInfo()>
pub fn EditorInfo::new() -> EditorInfo {
  let made = m_editor_info__new.invoke_new_0()
  match made {
    Some(obj) => EditorInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EditorInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_editor_info__set_initial_surrounding_sub_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"setInitialSurroundingSubText", b"(Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#setInitialSurroundingSubText(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] EditorInfo::set_initial_surrounding_sub_text(
  self : EditorInfo,
  sub_text : T,
  sub_text_start : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_editor_info__set_initial_surrounding_sub_text.invoke_void_obj_i32(
    self.0,
    sub_text.to_char_sequence(),
    sub_text_start,
  )
}

///|
pub fn EditorInfo::set_initial_surrounding_sub_text_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_editor_info__set_initial_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"setInitialSurroundingText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#setInitialSurroundingText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] EditorInfo::set_initial_surrounding_text(
  self : EditorInfo,
  source_text : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_editor_info__set_initial_surrounding_text.invoke_void_obj(
    self.0,
    source_text.to_char_sequence(),
  )
}

///|
pub fn EditorInfo::set_initial_surrounding_text_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_editor_info__set_initial_tool_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"setInitialToolType", b"(I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#setInitialToolType(int)>
pub fn EditorInfo::set_initial_tool_type(
  self : EditorInfo,
  tool_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_editor_info__set_initial_tool_type.invoke_void_i32(self.0, tool_type)
}

///|
pub fn EditorInfo::set_initial_tool_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_editor_info__set_stylus_handwriting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"setStylusHandwritingEnabled", b"(Z)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#setStylusHandwritingEnabled(boolean)>
pub fn EditorInfo::set_stylus_handwriting_enabled(
  self : EditorInfo,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_editor_info__set_stylus_handwriting_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn EditorInfo::set_stylus_handwriting_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_editor_info__set_supported_handwriting_gesture_previews : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"setSupportedHandwritingGesturePreviews",
  b"(Ljava/util/Set;)V", false,
)

///|
/// signature: (Ljava/util/Set<Ljava/lang/Class<+Landroid/view/inputmethod/PreviewableHandwritingGesture;>;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#setSupportedHandwritingGesturePreviews(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] EditorInfo::set_supported_handwriting_gesture_previews(
  self : EditorInfo,
  gestures : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_editor_info__set_supported_handwriting_gesture_previews.invoke_void_obj(
    self.0,
    gestures.as_set().as_jobject(),
  )
}

///|
pub fn EditorInfo::set_supported_handwriting_gesture_previews_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_editor_info__set_supported_handwriting_gestures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"setSupportedHandwritingGestures", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/Class<+Landroid/view/inputmethod/HandwritingGesture;>;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#setSupportedHandwritingGestures(java.util.List)>
pub fn[T : @JavaUtil.IsList] EditorInfo::set_supported_handwriting_gestures(
  self : EditorInfo,
  gestures : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_editor_info__set_supported_handwriting_gestures.invoke_void_obj(
    self.0,
    gestures.as_list().as_jobject(),
  )
}

///|
pub fn EditorInfo::set_supported_handwriting_gestures_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_editor_info__supported_handwriting_gesture_previews : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"getSupportedHandwritingGesturePreviews",
  b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/Class<+Landroid/view/inputmethod/PreviewableHandwritingGesture;>;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#getSupportedHandwritingGesturePreviews()>
pub fn EditorInfo::supported_handwriting_gesture_previews(
  self : EditorInfo,
) -> @JavaUtil.Set[@JavaLang.Class[PreviewableHandwritingGesture]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_editor_info__supported_handwriting_gesture_previews.invoke_obj_0(
    self.0,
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
pub fn EditorInfo::supported_handwriting_gesture_previews_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_editor_info__supported_handwriting_gestures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"getSupportedHandwritingGestures", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/Class<+Landroid/view/inputmethod/HandwritingGesture;>;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#getSupportedHandwritingGestures()>
pub fn EditorInfo::supported_handwriting_gestures(
  self : EditorInfo,
) -> @JavaUtil.List[@JavaLang.Class[HandwritingGesture]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_editor_info__supported_handwriting_gestures.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn EditorInfo::supported_handwriting_gestures_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_editor_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] EditorInfo::write_to_parcel(
  self : EditorInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_editor_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] EditorInfo::cast(obj : T) -> EditorInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
