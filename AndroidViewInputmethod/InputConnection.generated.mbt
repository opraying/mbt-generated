///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection>
/// java: android.view.inputmethod.InputConnection
pub struct InputConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputConnection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputConnection with fn from_jobject(obj) {
  InputConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputConnection with fn static_class_name() {
  Some(b"android/view/inputmethod/InputConnection")
}

///|
pub impl Eq for InputConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputConnection with Eq::{equal, not_equal}

///|
pub extend InputConnection with Hash::{hash_combine, hash}

///|
pub extend InputConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for InputConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputConnection {
  fn as_input_connection(Self) -> InputConnection
}

///|
pub impl IsInputConnection for InputConnection with fn as_input_connection(self) {
  self
}

///|
pub extend InputConnection with IsInputConnection::{as_input_connection}

///|
pub impl @JavaLang.IsObject for InputConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputConnection with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#CURSOR_UPDATE_FILTER_CHARACTER_BOUNDS>
pub const InputConnection_CURSOR_UPDATE_FILTER_CHARACTER_BOUNDS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#CURSOR_UPDATE_FILTER_EDITOR_BOUNDS>
pub const InputConnection_CURSOR_UPDATE_FILTER_EDITOR_BOUNDS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#CURSOR_UPDATE_FILTER_INSERTION_MARKER>
pub const InputConnection_CURSOR_UPDATE_FILTER_INSERTION_MARKER : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#CURSOR_UPDATE_FILTER_TEXT_APPEARANCE>
pub const InputConnection_CURSOR_UPDATE_FILTER_TEXT_APPEARANCE : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#CURSOR_UPDATE_FILTER_VISIBLE_LINE_BOUNDS>
pub const InputConnection_CURSOR_UPDATE_FILTER_VISIBLE_LINE_BOUNDS : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#CURSOR_UPDATE_IMMEDIATE>
pub const InputConnection_CURSOR_UPDATE_IMMEDIATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#CURSOR_UPDATE_MONITOR>
pub const InputConnection_CURSOR_UPDATE_MONITOR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#GET_EXTRACTED_TEXT_MONITOR>
pub const InputConnection_GET_EXTRACTED_TEXT_MONITOR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#GET_TEXT_WITH_STYLES>
pub const InputConnection_GET_TEXT_WITH_STYLES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#HANDWRITING_GESTURE_RESULT_CANCELLED>
pub const InputConnection_HANDWRITING_GESTURE_RESULT_CANCELLED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#HANDWRITING_GESTURE_RESULT_FAILED>
pub const InputConnection_HANDWRITING_GESTURE_RESULT_FAILED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#HANDWRITING_GESTURE_RESULT_FALLBACK>
pub const InputConnection_HANDWRITING_GESTURE_RESULT_FALLBACK : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#HANDWRITING_GESTURE_RESULT_SUCCESS>
pub const InputConnection_HANDWRITING_GESTURE_RESULT_SUCCESS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#HANDWRITING_GESTURE_RESULT_UNKNOWN>
pub const InputConnection_HANDWRITING_GESTURE_RESULT_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#HANDWRITING_GESTURE_RESULT_UNSUPPORTED>
pub const InputConnection_HANDWRITING_GESTURE_RESULT_UNSUPPORTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#INPUT_CONTENT_GRANT_READ_URI_PERMISSION>
pub const InputConnection_INPUT_CONTENT_GRANT_READ_URI_PERMISSION : Int32 = 1

///|
let m_input_connection__begin_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"beginBatchEdit", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#beginBatchEdit()>
pub fn InputConnection::begin_batch_edit(self : InputConnection) -> Bool {
  let value = m_input_connection__begin_batch_edit.invoke_bool_0(self.0)
  value
}

///|
let m_input_connection__clear_meta_key_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"clearMetaKeyStates", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#clearMetaKeyStates(int)>
pub fn InputConnection::clear_meta_key_states(
  self : InputConnection,
  states : Int32,
) -> Bool {
  let value = m_input_connection__clear_meta_key_states.invoke_bool_i32(
    self.0,
    states,
  )
  value
}

///|
let m_input_connection__close_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"closeConnection", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#closeConnection()>
pub fn InputConnection::close_connection(self : InputConnection) -> Unit {
  m_input_connection__close_connection.invoke_void_0(self.0)
}

///|
let m_input_connection__commit_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"commitCompletion", b"(Landroid/view/inputmethod/CompletionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#commitCompletion(android.view.inputmethod.CompletionInfo)>
pub fn[T : IsCompletionInfo] InputConnection::commit_completion(
  self : InputConnection,
  text : T,
) -> Bool {
  let value = m_input_connection__commit_completion.invoke_bool_obj(
    self.0,
    text.as_completion_info().as_jobject(),
  )
  value
}

///|
let m_input_connection__commit_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"commitContent", b"(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#commitContent(android.view.inputmethod.InputContentInfo,%20int,%20android.os.Bundle)>
pub fn[T0 : IsInputContentInfo, T2 : @AndroidOs.IsBundle] InputConnection::commit_content(
  self : InputConnection,
  input_content_info : T0,
  flags : Int32,
  opts : T2?,
) -> Bool {
  let args = m_input_connection__commit_content.borrow_args(3)
  let held0 = input_content_info.as_input_content_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_input_connection__commit_content.invoke_bool(self.0, args)
  m_input_connection__commit_content.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_input_connection__commit_correction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"commitCorrection", b"(Landroid/view/inputmethod/CorrectionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#commitCorrection(android.view.inputmethod.CorrectionInfo)>
pub fn[T : IsCorrectionInfo] InputConnection::commit_correction(
  self : InputConnection,
  correction_info : T,
) -> Bool {
  let value = m_input_connection__commit_correction.invoke_bool_obj(
    self.0,
    correction_info.as_correction_info().as_jobject(),
  )
  value
}

///|
let m_input_connection__commit_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"commitText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#commitText(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] InputConnection::commit_text(
  self : InputConnection,
  text : T,
  new_cursor_position : Int32,
) -> Bool {
  let args = m_input_connection__commit_text.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let value = m_input_connection__commit_text.invoke_bool(self.0, args)
  m_input_connection__commit_text.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_input_connection__commit_text_text_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"commitText", b"(Ljava/lang/CharSequence;ILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#commitText(java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsTextAttribute] InputConnection::commit_text_text_attribute(
  self : InputConnection,
  text : T0,
  new_cursor_position : Int32,
  text_attribute : T2?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection__commit_text_text_attribute.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let held2 = match text_attribute {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_attribute().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_input_connection__commit_text_text_attribute.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__commit_text_text_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn InputConnection::commit_text_text_attribute_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection__delete_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"deleteSurroundingText", b"(II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#deleteSurroundingText(int,%20int)>
pub fn InputConnection::delete_surrounding_text(
  self : InputConnection,
  before_length : Int32,
  after_length : Int32,
) -> Bool {
  let args = m_input_connection__delete_surrounding_text.borrow_args(2)
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  let value = m_input_connection__delete_surrounding_text.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__delete_surrounding_text.release_args()
  value
}

///|
let m_input_connection__delete_surrounding_text_in_code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"deleteSurroundingTextInCodePoints",
  b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#deleteSurroundingTextInCodePoints(int,%20int)>
pub fn InputConnection::delete_surrounding_text_in_code_points(
  self : InputConnection,
  before_length : Int32,
  after_length : Int32,
) -> Bool {
  let args = m_input_connection__delete_surrounding_text_in_code_points.borrow_args(
    2,
  )
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  let value = m_input_connection__delete_surrounding_text_in_code_points.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__delete_surrounding_text_in_code_points.release_args()
  value
}

///|
let m_input_connection__end_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"endBatchEdit", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#endBatchEdit()>
pub fn InputConnection::end_batch_edit(self : InputConnection) -> Bool {
  let value = m_input_connection__end_batch_edit.invoke_bool_0(self.0)
  value
}

///|
let m_input_connection__finish_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"finishComposingText", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#finishComposingText()>
pub fn InputConnection::finish_composing_text(self : InputConnection) -> Bool {
  let value = m_input_connection__finish_composing_text.invoke_bool_0(self.0)
  value
}

///|
let m_input_connection__get_cursor_caps_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"getCursorCapsMode", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#getCursorCapsMode(int)>
pub fn InputConnection::get_cursor_caps_mode(
  self : InputConnection,
  req_modes : Int32,
) -> Int32 {
  let value = m_input_connection__get_cursor_caps_mode.invoke_i32_i32(
    self.0,
    req_modes,
  )
  value
}

///|
let m_input_connection__get_extracted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"getExtractedText", b"(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#getExtractedText(android.view.inputmethod.ExtractedTextRequest,%20int)>
pub fn[T : IsExtractedTextRequest] InputConnection::get_extracted_text(
  self : InputConnection,
  request : T,
  flags : Int32,
) -> ExtractedText? {
  let args = m_input_connection__get_extracted_text.borrow_args(2)
  let held0 = request.as_extracted_text_request().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_input_connection__get_extracted_text.invoke_obj(self.0, args)
  m_input_connection__get_extracted_text.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ExtractedText::from_jobject(obj))
  }
}

///|
let m_input_connection__get_selected_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"getSelectedText", b"(I)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#getSelectedText(int)>
pub fn InputConnection::get_selected_text(
  self : InputConnection,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_input_connection__get_selected_text.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_input_connection__get_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"getSurroundingText", b"(III)Landroid/view/inputmethod/SurroundingText;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#getSurroundingText(int,%20int,%20int)>
pub fn InputConnection::get_surrounding_text(
  self : InputConnection,
  before_length : Int32,
  after_length : Int32,
  flags : Int32,
) -> SurroundingText? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_input_connection__get_surrounding_text.borrow_args(3)
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  args.set_i32(2, flags)
  let value = m_input_connection__get_surrounding_text.invoke_obj(self.0, args)
  m_input_connection__get_surrounding_text.release_args()
  match value {
    None => None
    Some(obj) => Some(SurroundingText::from_jobject(obj))
  }
}

///|
pub fn InputConnection::get_surrounding_text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_connection__get_text_after_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"getTextAfterCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#getTextAfterCursor(int,%20int)>
pub fn InputConnection::get_text_after_cursor(
  self : InputConnection,
  n : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_input_connection__get_text_after_cursor.invoke_obj_i32_i32(
    self.0,
    n,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_input_connection__get_text_before_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"getTextBeforeCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#getTextBeforeCursor(int,%20int)>
pub fn InputConnection::get_text_before_cursor(
  self : InputConnection,
  n : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_input_connection__get_text_before_cursor.invoke_obj_i32_i32(
    self.0,
    n,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_input_connection__handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"getHandler", b"()Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#getHandler()>
pub fn InputConnection::handler(self : InputConnection) -> @AndroidOs.Handler? {
  let value = m_input_connection__handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Handler::from_jobject(obj))
  }
}

///|
let m_input_connection__perform_context_menu_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"performContextMenuAction", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#performContextMenuAction(int)>
pub fn InputConnection::perform_context_menu_action(
  self : InputConnection,
  id : Int32,
) -> Bool {
  let value = m_input_connection__perform_context_menu_action.invoke_bool_i32(
    self.0,
    id,
  )
  value
}

///|
let m_input_connection__perform_editor_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"performEditorAction", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#performEditorAction(int)>
pub fn InputConnection::perform_editor_action(
  self : InputConnection,
  editor_action : Int32,
) -> Bool {
  let value = m_input_connection__perform_editor_action.invoke_bool_i32(
    self.0,
    editor_action,
  )
  value
}

///|
let m_input_connection__perform_handwriting_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"performHandwritingGesture", b"(Landroid/view/inputmethod/HandwritingGesture;Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#performHandwritingGesture(android.view.inputmethod.HandwritingGesture,%20java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : IsHandwritingGesture,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsIntConsumer,
] InputConnection::perform_handwriting_gesture(
  self : InputConnection,
  gesture : T0,
  executor : T1?,
  consumer : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection__perform_handwriting_gesture.borrow_args(3)
  let held0 = gesture.as_handwriting_gesture().as_jobject()
  args.set_obj(0, held0)
  let held1 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match consumer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_int_consumer().as_jobject()
  }
  args.set_obj(2, held2)
  m_input_connection__perform_handwriting_gesture.invoke_void(self.0, args)
  m_input_connection__perform_handwriting_gesture.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn InputConnection::perform_handwriting_gesture_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection__perform_private_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"performPrivateCommand", b"(Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#performPrivateCommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] InputConnection::perform_private_command(
  self : InputConnection,
  action : String,
  data : T,
) -> Bool {
  let args = m_input_connection__perform_private_command.borrow_args(2)
  args.set_string(0, action)
  let held1 = data.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_input_connection__perform_private_command.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_connection__perform_private_command.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_input_connection__perform_spell_check : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"performSpellCheck", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#performSpellCheck()>
pub fn InputConnection::perform_spell_check(
  self : InputConnection,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_connection__perform_spell_check.invoke_bool_0(self.0)
  value
}

///|
pub fn InputConnection::perform_spell_check_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_connection__preview_handwriting_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"previewHandwritingGesture", b"(Landroid/view/inputmethod/PreviewableHandwritingGesture;Landroid/os/CancellationSignal;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#previewHandwritingGesture(android.view.inputmethod.PreviewableHandwritingGesture,%20android.os.CancellationSignal)>
pub fn[
  T0 : IsPreviewableHandwritingGesture,
  T1 : @AndroidOs.IsCancellationSignal,
] InputConnection::preview_handwriting_gesture(
  self : InputConnection,
  gesture : T0,
  cancellation_signal : T1?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection__preview_handwriting_gesture.borrow_args(2)
  let held0 = gesture.as_previewable_handwriting_gesture().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_input_connection__preview_handwriting_gesture.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__preview_handwriting_gesture.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn InputConnection::preview_handwriting_gesture_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection__replace_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"replaceText", b"(IILjava/lang/CharSequence;ILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#replaceText(int,%20int,%20java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T2 : @JavaLang.ToCharSequence, T4 : IsTextAttribute] InputConnection::replace_text(
  self : InputConnection,
  start : Int32,
  end : Int32,
  text : T2,
  new_cursor_position : Int32,
  text_attribute : T4?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection__replace_text.borrow_args(5)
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
  let value = m_input_connection__replace_text.invoke_bool(self.0, args)
  m_input_connection__replace_text.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn InputConnection::replace_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection__report_fullscreen_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"reportFullscreenMode", b"(Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#reportFullscreenMode(boolean)>
pub fn InputConnection::report_fullscreen_mode(
  self : InputConnection,
  enabled : Bool,
) -> Bool {
  let args = m_input_connection__report_fullscreen_mode.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_input_connection__report_fullscreen_mode.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__report_fullscreen_mode.release_args()
  value
}

///|
let m_input_connection__request_cursor_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"requestCursorUpdates", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#requestCursorUpdates(int)>
pub fn InputConnection::request_cursor_updates(
  self : InputConnection,
  cursor_update_mode : Int32,
) -> Bool {
  let value = m_input_connection__request_cursor_updates.invoke_bool_i32(
    self.0,
    cursor_update_mode,
  )
  value
}

///|
let m_input_connection__request_cursor_updates_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"requestCursorUpdates", b"(II)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#requestCursorUpdates(int,%20int)>
pub fn InputConnection::request_cursor_updates_int(
  self : InputConnection,
  cursor_update_mode : Int32,
  cursor_update_filter : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection__request_cursor_updates_int.borrow_args(2)
  args.set_i32(0, cursor_update_mode)
  args.set_i32(1, cursor_update_filter)
  let value = m_input_connection__request_cursor_updates_int.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__request_cursor_updates_int.release_args()
  value
}

///|
pub fn InputConnection::request_cursor_updates_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection__request_text_bounds_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"requestTextBoundsInfo", b"(Landroid/graphics/RectF;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Landroid/graphics/RectF;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/view/inputmethod/TextBoundsInfoResult;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#requestTextBoundsInfo(android.graphics.RectF,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRectF,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsConsumer,
] InputConnection::request_text_bounds_info(
  self : InputConnection,
  bounds : T0,
  executor : T1,
  consumer : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection__request_text_bounds_info.borrow_args(3)
  let held0 = bounds.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = consumer.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_input_connection__request_text_bounds_info.invoke_void(self.0, args)
  m_input_connection__request_text_bounds_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn InputConnection::request_text_bounds_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection__send_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"sendKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#sendKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] InputConnection::send_key_event(
  self : InputConnection,
  event : T,
) -> Bool {
  let value = m_input_connection__send_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_input_connection__set_composing_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"setComposingRegion", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setComposingRegion(int,%20int)>
pub fn InputConnection::set_composing_region(
  self : InputConnection,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_input_connection__set_composing_region.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_input_connection__set_composing_region.invoke_bool(self.0, args)
  m_input_connection__set_composing_region.release_args()
  value
}

///|
let m_input_connection__set_composing_region_text_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"setComposingRegion", b"(IILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setComposingRegion(int,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T : IsTextAttribute] InputConnection::set_composing_region_text_attribute(
  self : InputConnection,
  start : Int32,
  end : Int32,
  text_attribute : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection__set_composing_region_text_attribute.borrow_args(
    3,
  )
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = match text_attribute {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_attribute().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_input_connection__set_composing_region_text_attribute.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__set_composing_region_text_attribute.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn InputConnection::set_composing_region_text_attribute_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection__set_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"setComposingText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setComposingText(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] InputConnection::set_composing_text(
  self : InputConnection,
  text : T,
  new_cursor_position : Int32,
) -> Bool {
  let args = m_input_connection__set_composing_text.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let value = m_input_connection__set_composing_text.invoke_bool(self.0, args)
  m_input_connection__set_composing_text.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_input_connection__set_composing_text_text_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"setComposingText", b"(Ljava/lang/CharSequence;ILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setComposingText(java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsTextAttribute] InputConnection::set_composing_text_text_attribute(
  self : InputConnection,
  text : T0,
  new_cursor_position : Int32,
  text_attribute : T2?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection__set_composing_text_text_attribute.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let held2 = match text_attribute {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_attribute().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_input_connection__set_composing_text_text_attribute.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__set_composing_text_text_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn InputConnection::set_composing_text_text_attribute_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection__set_ime_consumes_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"setImeConsumesInput", b"(Z)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setImeConsumesInput(boolean)>
pub fn InputConnection::set_ime_consumes_input(
  self : InputConnection,
  ime_consumes_input : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_input_connection__set_ime_consumes_input.borrow_args(1)
  args.set_bool(0, ime_consumes_input)
  let value = m_input_connection__set_ime_consumes_input.invoke_bool(
    self.0,
    args,
  )
  m_input_connection__set_ime_consumes_input.release_args()
  value
}

///|
pub fn InputConnection::set_ime_consumes_input_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_connection__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"setSelection", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#setSelection(int,%20int)>
pub fn InputConnection::set_selection(
  self : InputConnection,
  arg0 : Int32,
  arg1 : Int32,
) -> Bool {
  let args = m_input_connection__set_selection.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  let value = m_input_connection__set_selection.invoke_bool(self.0, args)
  m_input_connection__set_selection.release_args()
  value
}

///|
let m_input_connection__take_snapshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnection", b"takeSnapshot", b"()Landroid/view/inputmethod/TextSnapshot;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnection#takeSnapshot()>
pub fn InputConnection::take_snapshot(
  self : InputConnection,
) -> TextSnapshot? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_connection__take_snapshot.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TextSnapshot::from_jobject(obj))
  }
}

///|
pub fn InputConnection::take_snapshot_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] InputConnection::cast(
  obj : T,
) -> InputConnection? {
  @JniRuntime.cast(obj.as_jobject())
}
