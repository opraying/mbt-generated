///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection>
/// java: android.view.inputmethod.BaseInputConnection
pub struct BaseInputConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseInputConnection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseInputConnection with fn from_jobject(
  obj,
) {
  BaseInputConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseInputConnection with fn static_class_name() {
  Some(b"android/view/inputmethod/BaseInputConnection")
}

///|
pub impl Eq for BaseInputConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseInputConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseInputConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseInputConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseInputConnection with Eq::{equal, not_equal}

///|
pub extend BaseInputConnection with Hash::{hash_combine, hash}

///|
pub extend BaseInputConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseInputConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseInputConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseInputConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseInputConnection {
  fn as_base_input_connection(Self) -> BaseInputConnection
}

///|
pub impl IsBaseInputConnection for BaseInputConnection with fn as_base_input_connection(
  self,
) {
  self
}

///|
pub extend BaseInputConnection with IsBaseInputConnection::{
  as_base_input_connection,
}

///|
pub impl IsInputConnection for BaseInputConnection with fn as_input_connection(
  self,
) {
  InputConnection::from_jobject(self.0)
}

///|
pub extend BaseInputConnection with IsInputConnection::{as_input_connection}

///|
pub impl @JavaLang.IsObject for BaseInputConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseInputConnection with @JavaLang.IsObject::{as_object}

///|
let m_base_input_connection__begin_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"beginBatchEdit", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#beginBatchEdit()>
pub fn BaseInputConnection::begin_batch_edit(
  self : BaseInputConnection,
) -> Bool {
  let value = m_base_input_connection__begin_batch_edit.invoke_bool_0(self.0)
  value
}

///|
let m_base_input_connection__clear_meta_key_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"clearMetaKeyStates", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#clearMetaKeyStates(int)>
pub fn BaseInputConnection::clear_meta_key_states(
  self : BaseInputConnection,
  states : Int32,
) -> Bool {
  let value = m_base_input_connection__clear_meta_key_states.invoke_bool_i32(
    self.0,
    states,
  )
  value
}

///|
let m_base_input_connection__close_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"closeConnection", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#closeConnection()>
pub fn BaseInputConnection::close_connection(
  self : BaseInputConnection,
) -> Unit {
  m_base_input_connection__close_connection.invoke_void_0(self.0)
}

///|
let m_base_input_connection__commit_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"commitCompletion", b"(Landroid/view/inputmethod/CompletionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#commitCompletion(android.view.inputmethod.CompletionInfo)>
pub fn[T : IsCompletionInfo] BaseInputConnection::commit_completion(
  self : BaseInputConnection,
  text : T,
) -> Bool {
  let value = m_base_input_connection__commit_completion.invoke_bool_obj(
    self.0,
    text.as_completion_info().as_jobject(),
  )
  value
}

///|
let m_base_input_connection__commit_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"commitContent", b"(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#commitContent(android.view.inputmethod.InputContentInfo,%20int,%20android.os.Bundle)>
pub fn[T0 : IsInputContentInfo, T2 : @AndroidOs.IsBundle] BaseInputConnection::commit_content(
  self : BaseInputConnection,
  input_content_info : T0,
  flags : Int32,
  opts : T2,
) -> Bool {
  let args = m_base_input_connection__commit_content.borrow_args(3)
  let held0 = input_content_info.as_input_content_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = opts.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_input_connection__commit_content.invoke_bool(self.0, args)
  m_base_input_connection__commit_content.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_base_input_connection__commit_correction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"commitCorrection", b"(Landroid/view/inputmethod/CorrectionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#commitCorrection(android.view.inputmethod.CorrectionInfo)>
pub fn[T : IsCorrectionInfo] BaseInputConnection::commit_correction(
  self : BaseInputConnection,
  correction_info : T,
) -> Bool {
  let value = m_base_input_connection__commit_correction.invoke_bool_obj(
    self.0,
    correction_info.as_correction_info().as_jobject(),
  )
  value
}

///|
let m_base_input_connection__commit_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"commitText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#commitText(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] BaseInputConnection::commit_text(
  self : BaseInputConnection,
  text : T,
  new_cursor_position : Int32,
) -> Bool {
  let args = m_base_input_connection__commit_text.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let value = m_base_input_connection__commit_text.invoke_bool(self.0, args)
  m_base_input_connection__commit_text.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_base_input_connection__delete_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"deleteSurroundingText", b"(II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#deleteSurroundingText(int,%20int)>
pub fn BaseInputConnection::delete_surrounding_text(
  self : BaseInputConnection,
  before_length : Int32,
  after_length : Int32,
) -> Bool {
  let args = m_base_input_connection__delete_surrounding_text.borrow_args(2)
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  let value = m_base_input_connection__delete_surrounding_text.invoke_bool(
    self.0,
    args,
  )
  m_base_input_connection__delete_surrounding_text.release_args()
  value
}

///|
let m_base_input_connection__delete_surrounding_text_in_code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"deleteSurroundingTextInCodePoints",
  b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#deleteSurroundingTextInCodePoints(int,%20int)>
pub fn BaseInputConnection::delete_surrounding_text_in_code_points(
  self : BaseInputConnection,
  before_length : Int32,
  after_length : Int32,
) -> Bool {
  let args = m_base_input_connection__delete_surrounding_text_in_code_points.borrow_args(
    2,
  )
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  let value = m_base_input_connection__delete_surrounding_text_in_code_points.invoke_bool(
    self.0,
    args,
  )
  m_base_input_connection__delete_surrounding_text_in_code_points.release_args()
  value
}

///|
let m_base_input_connection__editable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getEditable", b"()Landroid/text/Editable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getEditable()>
pub fn BaseInputConnection::editable(
  self : BaseInputConnection,
) -> @AndroidText.Editable? {
  let value = m_base_input_connection__editable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.Editable::from_jobject(obj))
  }
}

///|
let m_base_input_connection__end_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"endBatchEdit", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#endBatchEdit()>
pub fn BaseInputConnection::end_batch_edit(self : BaseInputConnection) -> Bool {
  let value = m_base_input_connection__end_batch_edit.invoke_bool_0(self.0)
  value
}

///|
let m_base_input_connection__finish_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"finishComposingText", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#finishComposingText()>
pub fn BaseInputConnection::finish_composing_text(
  self : BaseInputConnection,
) -> Bool {
  let value = m_base_input_connection__finish_composing_text.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_base_input_connection__get_composing_span_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getComposingSpanEnd", b"(Landroid/text/Spannable;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getComposingSpanEnd(android.text.Spannable)>
pub fn[T : @AndroidText.IsSpannable] BaseInputConnection::get_composing_span_end(
  text : T,
) -> Int32 {
  let value = m_base_input_connection__get_composing_span_end.invoke_static_i32_obj(
    text.as_spannable().as_jobject(),
  )
  value
}

///|
let m_base_input_connection__get_composing_span_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getComposingSpanStart", b"(Landroid/text/Spannable;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getComposingSpanStart(android.text.Spannable)>
pub fn[T : @AndroidText.IsSpannable] BaseInputConnection::get_composing_span_start(
  text : T,
) -> Int32 {
  let value = m_base_input_connection__get_composing_span_start.invoke_static_i32_obj(
    text.as_spannable().as_jobject(),
  )
  value
}

///|
let m_base_input_connection__get_cursor_caps_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getCursorCapsMode", b"(I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getCursorCapsMode(int)>
pub fn BaseInputConnection::get_cursor_caps_mode(
  self : BaseInputConnection,
  req_modes : Int32,
) -> Int32 {
  let value = m_base_input_connection__get_cursor_caps_mode.invoke_i32_i32(
    self.0,
    req_modes,
  )
  value
}

///|
let m_base_input_connection__get_extracted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getExtractedText", b"(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getExtractedText(android.view.inputmethod.ExtractedTextRequest,%20int)>
pub fn[T : IsExtractedTextRequest] BaseInputConnection::get_extracted_text(
  self : BaseInputConnection,
  request : T,
  flags : Int32,
) -> ExtractedText? {
  let args = m_base_input_connection__get_extracted_text.borrow_args(2)
  let held0 = request.as_extracted_text_request().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_base_input_connection__get_extracted_text.invoke_obj(
    self.0,
    args,
  )
  m_base_input_connection__get_extracted_text.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ExtractedText::from_jobject(obj))
  }
}

///|
let m_base_input_connection__get_selected_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getSelectedText", b"(I)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getSelectedText(int)>
pub fn BaseInputConnection::get_selected_text(
  self : BaseInputConnection,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_base_input_connection__get_selected_text.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_base_input_connection__get_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getSurroundingText", b"(III)Landroid/view/inputmethod/SurroundingText;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getSurroundingText(int,%20int,%20int)>
pub fn BaseInputConnection::get_surrounding_text(
  self : BaseInputConnection,
  before_length : Int32,
  after_length : Int32,
  flags : Int32,
) -> SurroundingText? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_base_input_connection__get_surrounding_text.borrow_args(3)
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  args.set_i32(2, flags)
  let value = m_base_input_connection__get_surrounding_text.invoke_obj(
    self.0,
    args,
  )
  m_base_input_connection__get_surrounding_text.release_args()
  match value {
    None => None
    Some(obj) => Some(SurroundingText::from_jobject(obj))
  }
}

///|
pub fn BaseInputConnection::get_surrounding_text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_base_input_connection__get_text_after_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getTextAfterCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getTextAfterCursor(int,%20int)>
pub fn BaseInputConnection::get_text_after_cursor(
  self : BaseInputConnection,
  length : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_base_input_connection__get_text_after_cursor.invoke_obj_i32_i32(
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
let m_base_input_connection__get_text_before_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getTextBeforeCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getTextBeforeCursor(int,%20int)>
pub fn BaseInputConnection::get_text_before_cursor(
  self : BaseInputConnection,
  length : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_base_input_connection__get_text_before_cursor.invoke_obj_i32_i32(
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
let m_base_input_connection__handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"getHandler", b"()Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#getHandler()>
pub fn BaseInputConnection::handler(
  self : BaseInputConnection,
) -> @AndroidOs.Handler? {
  let value = m_base_input_connection__handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Handler::from_jobject(obj))
  }
}

///|
let m_base_input_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"<init>", b"(Landroid/view/View;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#BaseInputConnection(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] BaseInputConnection::new(
  target_view : T,
  full_editor : Bool,
) -> BaseInputConnection {
  let args = m_base_input_connection__new.borrow_args(2)
  let held0 = target_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, full_editor)
  let made = m_base_input_connection__new.invoke_new(args)
  m_base_input_connection__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BaseInputConnection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseInputConnection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_input_connection__perform_context_menu_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"performContextMenuAction", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#performContextMenuAction(int)>
pub fn BaseInputConnection::perform_context_menu_action(
  self : BaseInputConnection,
  id : Int32,
) -> Bool {
  let value = m_base_input_connection__perform_context_menu_action.invoke_bool_i32(
    self.0,
    id,
  )
  value
}

///|
let m_base_input_connection__perform_editor_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"performEditorAction", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#performEditorAction(int)>
pub fn BaseInputConnection::perform_editor_action(
  self : BaseInputConnection,
  action_code : Int32,
) -> Bool {
  let value = m_base_input_connection__perform_editor_action.invoke_bool_i32(
    self.0,
    action_code,
  )
  value
}

///|
let m_base_input_connection__perform_private_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"performPrivateCommand", b"(Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#performPrivateCommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BaseInputConnection::perform_private_command(
  self : BaseInputConnection,
  action : String,
  data : T,
) -> Bool {
  let args = m_base_input_connection__perform_private_command.borrow_args(2)
  args.set_string(0, action)
  let held1 = data.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_input_connection__perform_private_command.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_base_input_connection__perform_private_command.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_input_connection__remove_composing_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"removeComposingSpans", b"(Landroid/text/Spannable;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#removeComposingSpans(android.text.Spannable)>
pub fn[T : @AndroidText.IsSpannable] BaseInputConnection::remove_composing_spans(
  text : T,
) -> Unit {
  m_base_input_connection__remove_composing_spans.invoke_static_void_obj(
    text.as_spannable().as_jobject(),
  )
}

///|
let m_base_input_connection__replace_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"replaceText", b"(IILjava/lang/CharSequence;ILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#replaceText(int,%20int,%20java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T2 : @JavaLang.ToCharSequence, T4 : IsTextAttribute] BaseInputConnection::replace_text(
  self : BaseInputConnection,
  start : Int32,
  end : Int32,
  text : T2,
  new_cursor_position : Int32,
  text_attribute : T4?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_base_input_connection__replace_text.borrow_args(5)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = text.to_char_sequence()
  args.set_obj(2, held2)
  args.set_i32(3, new_cursor_position)
  let held4 = match text_attribute {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_attribute().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_base_input_connection__replace_text.invoke_bool(self.0, args)
  m_base_input_connection__replace_text.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn BaseInputConnection::replace_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_base_input_connection__report_fullscreen_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"reportFullscreenMode", b"(Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#reportFullscreenMode(boolean)>
pub fn BaseInputConnection::report_fullscreen_mode(
  self : BaseInputConnection,
  enabled : Bool,
) -> Bool {
  let args = m_base_input_connection__report_fullscreen_mode.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_base_input_connection__report_fullscreen_mode.invoke_bool(
    self.0,
    args,
  )
  m_base_input_connection__report_fullscreen_mode.release_args()
  value
}

///|
let m_base_input_connection__request_cursor_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"requestCursorUpdates", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#requestCursorUpdates(int)>
pub fn BaseInputConnection::request_cursor_updates(
  self : BaseInputConnection,
  cursor_update_mode : Int32,
) -> Bool {
  let value = m_base_input_connection__request_cursor_updates.invoke_bool_i32(
    self.0,
    cursor_update_mode,
  )
  value
}

///|
let m_base_input_connection__send_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"sendKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#sendKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BaseInputConnection::send_key_event(
  self : BaseInputConnection,
  event : T,
) -> Bool {
  let value = m_base_input_connection__send_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_base_input_connection__set_composing_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"setComposingRegion", b"(II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#setComposingRegion(int,%20int)>
pub fn BaseInputConnection::set_composing_region(
  self : BaseInputConnection,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_base_input_connection__set_composing_region.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_base_input_connection__set_composing_region.invoke_bool(
    self.0,
    args,
  )
  m_base_input_connection__set_composing_region.release_args()
  value
}

///|
let m_base_input_connection__set_composing_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"setComposingSpans", b"(Landroid/text/Spannable;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#setComposingSpans(android.text.Spannable)>
pub fn[T : @AndroidText.IsSpannable] BaseInputConnection::set_composing_spans(
  text : T,
) -> Unit {
  m_base_input_connection__set_composing_spans.invoke_static_void_obj(
    text.as_spannable().as_jobject(),
  )
}

///|
let m_base_input_connection__set_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"setComposingText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#setComposingText(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] BaseInputConnection::set_composing_text(
  self : BaseInputConnection,
  text : T,
  new_cursor_position : Int32,
) -> Bool {
  let args = m_base_input_connection__set_composing_text.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let value = m_base_input_connection__set_composing_text.invoke_bool(
    self.0,
    args,
  )
  m_base_input_connection__set_composing_text.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_base_input_connection__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"setSelection", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#setSelection(int,%20int)>
pub fn BaseInputConnection::set_selection(
  self : BaseInputConnection,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_base_input_connection__set_selection.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_base_input_connection__set_selection.invoke_bool(self.0, args)
  m_base_input_connection__set_selection.release_args()
  value
}

///|
let m_base_input_connection__take_snapshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"takeSnapshot", b"()Landroid/view/inputmethod/TextSnapshot;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/BaseInputConnection#takeSnapshot()>
pub fn BaseInputConnection::take_snapshot(
  self : BaseInputConnection,
) -> TextSnapshot? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_base_input_connection__take_snapshot.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TextSnapshot::from_jobject(obj))
  }
}

///|
pub fn BaseInputConnection::take_snapshot_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseInputConnection::cast(
  obj : T,
) -> BaseInputConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setComposingText(java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsTextAttribute] BaseInputConnection::set_composing_text_text_attribute(
  self : BaseInputConnection,
  text : T0,
  new_cursor_position : Int32,
  text_attribute : T2?,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_input_connection()
  .set_composing_text_text_attribute(text, new_cursor_position, text_attribute)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setComposingRegion(int,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T : IsTextAttribute] BaseInputConnection::set_composing_region_text_attribute(
  self : BaseInputConnection,
  start : Int32,
  end : Int32,
  text_attribute : T?,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_input_connection()
  .set_composing_region_text_attribute(start, end, text_attribute)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#commitText(java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsTextAttribute] BaseInputConnection::commit_text_text_attribute(
  self : BaseInputConnection,
  text : T0,
  new_cursor_position : Int32,
  text_attribute : T2?,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_input_connection()
  .commit_text_text_attribute(text, new_cursor_position, text_attribute)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#performSpellCheck()>
pub fn BaseInputConnection::perform_spell_check(
  self : BaseInputConnection,
) -> Bool raise @JniRuntime.JniError {
  self.as_input_connection().perform_spell_check()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#performHandwritingGesture(android.view.inputmethod.HandwritingGesture,%20java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : IsHandwritingGesture,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsIntConsumer,
] BaseInputConnection::perform_handwriting_gesture(
  self : BaseInputConnection,
  gesture : T0,
  executor : T1?,
  consumer : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_input_connection()
  .perform_handwriting_gesture(gesture, executor, consumer)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#previewHandwritingGesture(android.view.inputmethod.PreviewableHandwritingGesture,%20android.os.CancellationSignal)>
pub fn[
  T0 : IsPreviewableHandwritingGesture,
  T1 : @AndroidOs.IsCancellationSignal,
] BaseInputConnection::preview_handwriting_gesture(
  self : BaseInputConnection,
  gesture : T0,
  cancellation_signal : T1?,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_input_connection()
  .preview_handwriting_gesture(gesture, cancellation_signal)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#requestCursorUpdates(int,%20int)>
pub fn BaseInputConnection::request_cursor_updates_int(
  self : BaseInputConnection,
  cursor_update_mode : Int32,
  cursor_update_filter : Int32,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_input_connection()
  .request_cursor_updates_int(cursor_update_mode, cursor_update_filter)
}

///|
/// signature: (Landroid/graphics/RectF;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/view/inputmethod/TextBoundsInfoResult;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#requestTextBoundsInfo(android.graphics.RectF,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRectF,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsConsumer,
] BaseInputConnection::request_text_bounds_info(
  self : BaseInputConnection,
  bounds : T0,
  executor : T1,
  consumer : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_input_connection()
  .request_text_bounds_info(bounds, executor, consumer)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setImeConsumesInput(boolean)>
pub fn BaseInputConnection::set_ime_consumes_input(
  self : BaseInputConnection,
  ime_consumes_input : Bool,
) -> Bool raise @JniRuntime.JniError {
  self.as_input_connection().set_ime_consumes_input(ime_consumes_input)
}

///|
/// MoonBit side of `mbt.sub.android.view.inputmethod.BaseInputConnection`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait BaseInputConnectionImpl {
  fn commit_text(Self, BaseInputConnection, @JavaLang.CharSequence?, Int32) -> Bool raise = _
  fn delete_surrounding_text(Self, BaseInputConnection, Int32, Int32) -> Bool raise = _
  fn finish_composing_text(Self, BaseInputConnection) -> Bool raise = _
  fn set_composing_text(
    Self,
    BaseInputConnection,
    @JavaLang.CharSequence?,
    Int32,
  ) -> Bool raise = _
}

///|
let m_base_input_connection_super_commit_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"commitText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Calls `super.commitText` non-virtually on `android.view.inputmethod.BaseInputConnection`.
pub fn BaseInputConnection::super_commit_text(
  self : BaseInputConnection,
  a0 : @JavaLang.CharSequence?,
  a1 : Int32,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/view/inputmethod/BaseInputConnection") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_base_input_connection_super_commit_text.borrow_args(2)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  let value = m_base_input_connection_super_commit_text.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_base_input_connection_super_commit_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_base_input_connection_super_delete_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"deleteSurroundingText", b"(II)Z",
  false,
)

///|
/// Calls `super.deleteSurroundingText` non-virtually on `android.view.inputmethod.BaseInputConnection`.
pub fn BaseInputConnection::super_delete_surrounding_text(
  self : BaseInputConnection,
  a0 : Int32,
  a1 : Int32,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/view/inputmethod/BaseInputConnection") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_base_input_connection_super_delete_surrounding_text.borrow_args(
    2,
  )
  args.set_i32(0, a0)
  args.set_i32(1, a1)
  let value = m_base_input_connection_super_delete_surrounding_text.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_base_input_connection_super_delete_surrounding_text.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_base_input_connection_super_finish_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"finishComposingText", b"()Z",
  false,
)

///|
/// Calls `super.finishComposingText` non-virtually on `android.view.inputmethod.BaseInputConnection`.
pub fn BaseInputConnection::super_finish_composing_text(
  self : BaseInputConnection,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/view/inputmethod/BaseInputConnection") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  let value = m_base_input_connection_super_finish_composing_text.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_base_input_connection_super_set_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/BaseInputConnection", b"setComposingText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Calls `super.setComposingText` non-virtually on `android.view.inputmethod.BaseInputConnection`.
pub fn BaseInputConnection::super_set_composing_text(
  self : BaseInputConnection,
  a0 : @JavaLang.CharSequence?,
  a1 : Int32,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/view/inputmethod/BaseInputConnection") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_base_input_connection_super_set_composing_text.borrow_args(2)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  let value = m_base_input_connection_super_set_composing_text.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_base_input_connection_super_set_composing_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
/// Calls `super.commitText`.
impl BaseInputConnectionImpl with fn commit_text(_self, host, a0, a1) {
  BaseInputConnection::super_commit_text(host, a0, a1)
}

///|
/// Calls `super.deleteSurroundingText`.
impl BaseInputConnectionImpl with fn delete_surrounding_text(
  _self,
  host,
  a0,
  a1,
) {
  BaseInputConnection::super_delete_surrounding_text(host, a0, a1)
}

///|
/// Calls `super.finishComposingText`.
impl BaseInputConnectionImpl with fn finish_composing_text(_self, host) {
  BaseInputConnection::super_finish_composing_text(host)
}

///|
/// Calls `super.setComposingText`.
impl BaseInputConnectionImpl with fn set_composing_text(_self, host, a0, a1) {
  BaseInputConnection::super_set_composing_text(host, a0, a1)
}

///|
fn dispatch_base_input_connection_impl(
  target : &BaseInputConnectionImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : BaseInputConnection = BaseInputConnection::from_jobject(obj)
  match key {
    "commit_text" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      Some(@JniRuntime.box_bool(target.commit_text(host, a0, a1)))
    }
    "delete_surrounding_text" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      Some(@JniRuntime.box_bool(target.delete_surrounding_text(host, a0, a1)))
    }
    "finish_composing_text" =>
      Some(@JniRuntime.box_bool(target.finish_composing_text(host)))
    "set_composing_text" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      Some(@JniRuntime.box_bool(target.set_composing_text(host, a0, a1)))
    }
    _ => None
  }
}

///|
let m_base_input_connection_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/inputmethod/BaseInputConnection", b"<init>", b"(JLandroid/view/View;Z)V",
  false,
)

///|
/// A new `mbt.sub.android.view.inputmethod.BaseInputConnection` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn BaseInputConnection::from_impl(
  target : &BaseInputConnectionImpl,
  target_view : @AndroidView.View,
  full_editor : Bool,
) -> BaseInputConnection raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override((obj, key, args) => {
    dispatch_base_input_connection_impl(target, obj, key, args)
  })
  let args = @JniRuntime.Args::make(3)
  args.set_i64(0, handle)
  let held0 = target_view.as_jobject()
  args.set_obj(1, held0)
  args.set_bool(2, full_editor)
  let made = m_base_input_connection_impl_new.invoke_new(args)
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BaseInputConnection::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.view.inputmethod.BaseInputConnection` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `BaseInputConnection::replace_impl_factory` to swap it.
pub fn BaseInputConnection::register_impl_factory(
  make : (BaseInputConnection) -> &BaseInputConnectionImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/view/inputmethod/BaseInputConnection",
    obj => {
      let target = make(BaseInputConnection::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_base_input_connection_impl(target, stub, key, args)
      })
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.view.inputmethod.BaseInputConnection`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn BaseInputConnection::replace_impl_factory(
  make : (BaseInputConnection) -> &BaseInputConnectionImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/view/inputmethod/BaseInputConnection",
    obj => {
      let target = make(BaseInputConnection::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_base_input_connection_impl(target, stub, key, args)
      })
    },
  )
}

///|
/// `mbt.sub.android.view.inputmethod.BaseInputConnection`, for `Class` arguments and manifests.
pub fn BaseInputConnection::impl_class_name() -> String {
  "mbt.sub.android.view.inputmethod.BaseInputConnection"
}
