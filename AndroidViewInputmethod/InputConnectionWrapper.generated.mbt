///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper>
/// java: android.view.inputmethod.InputConnectionWrapper
pub struct InputConnectionWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputConnectionWrapper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputConnectionWrapper with fn from_jobject(
  obj,
) {
  InputConnectionWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputConnectionWrapper with fn static_class_name() {
  Some(b"android/view/inputmethod/InputConnectionWrapper")
}

///|
pub impl Eq for InputConnectionWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputConnectionWrapper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputConnectionWrapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputConnectionWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputConnectionWrapper with Eq::{equal, not_equal}

///|
pub extend InputConnectionWrapper with Hash::{hash_combine, hash}

///|
pub extend InputConnectionWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for InputConnectionWrapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputConnectionWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputConnectionWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputConnectionWrapper {
  fn as_input_connection_wrapper(Self) -> InputConnectionWrapper
}

///|
pub impl IsInputConnectionWrapper for InputConnectionWrapper with fn as_input_connection_wrapper(
  self,
) {
  self
}

///|
pub extend InputConnectionWrapper with IsInputConnectionWrapper::{
  as_input_connection_wrapper,
}

///|
pub impl IsInputConnection for InputConnectionWrapper with fn as_input_connection(
  self,
) {
  InputConnection::from_jobject(self.0)
}

///|
pub extend InputConnectionWrapper with IsInputConnection::{as_input_connection}

///|
pub impl @JavaLang.IsObject for InputConnectionWrapper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputConnectionWrapper with @JavaLang.IsObject::{as_object}

///|
let m_input_connection_wrapper__begin_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"beginBatchEdit", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#beginBatchEdit()>
pub fn InputConnectionWrapper::begin_batch_edit(
  self : InputConnectionWrapper,
) -> Bool {
  let value = m_input_connection_wrapper__begin_batch_edit.invoke_bool_0(self.0)
  value
}

///|
let m_input_connection_wrapper__clear_meta_key_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"clearMetaKeyStates", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#clearMetaKeyStates(int)>
pub fn InputConnectionWrapper::clear_meta_key_states(
  self : InputConnectionWrapper,
  states : Int32,
) -> Bool {
  let value = m_input_connection_wrapper__clear_meta_key_states.invoke_bool_i32(
    self.0,
    states,
  )
  value
}

///|
let m_input_connection_wrapper__close_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"closeConnection", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#closeConnection()>
pub fn InputConnectionWrapper::close_connection(
  self : InputConnectionWrapper,
) -> Unit {
  m_input_connection_wrapper__close_connection.invoke_void_0(self.0)
}

///|
let m_input_connection_wrapper__commit_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"commitCompletion", b"(Landroid/view/inputmethod/CompletionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#commitCompletion(android.view.inputmethod.CompletionInfo)>
pub fn[T : IsCompletionInfo] InputConnectionWrapper::commit_completion(
  self : InputConnectionWrapper,
  text : T,
) -> Bool {
  let value = m_input_connection_wrapper__commit_completion.invoke_bool_obj(
    self.0,
    text.as_completion_info().as_jobject(),
  )
  value
}

///|
let m_input_connection_wrapper__commit_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"commitContent", b"(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#commitContent(android.view.inputmethod.InputContentInfo,%20int,%20android.os.Bundle)>
pub fn[T0 : IsInputContentInfo, T2 : @AndroidOs.IsBundle] InputConnectionWrapper::commit_content(
  self : InputConnectionWrapper,
  input_content_info : T0,
  flags : Int32,
  opts : T2,
) -> Bool {
  let args = m_input_connection_wrapper__commit_content.borrow_args(3)
  let held0 = input_content_info.as_input_content_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = opts.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_input_connection_wrapper__commit_content.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__commit_content.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_input_connection_wrapper__commit_correction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"commitCorrection", b"(Landroid/view/inputmethod/CorrectionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#commitCorrection(android.view.inputmethod.CorrectionInfo)>
pub fn[T : IsCorrectionInfo] InputConnectionWrapper::commit_correction(
  self : InputConnectionWrapper,
  correction_info : T,
) -> Bool {
  let value = m_input_connection_wrapper__commit_correction.invoke_bool_obj(
    self.0,
    correction_info.as_correction_info().as_jobject(),
  )
  value
}

///|
let m_input_connection_wrapper__commit_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"commitText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#commitText(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] InputConnectionWrapper::commit_text(
  self : InputConnectionWrapper,
  text : T,
  new_cursor_position : Int32,
) -> Bool {
  let args = m_input_connection_wrapper__commit_text.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let value = m_input_connection_wrapper__commit_text.invoke_bool(self.0, args)
  m_input_connection_wrapper__commit_text.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_input_connection_wrapper__commit_text_text_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"commitText", b"(Ljava/lang/CharSequence;ILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#commitText(java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsTextAttribute] InputConnectionWrapper::commit_text_text_attribute(
  self : InputConnectionWrapper,
  text : T0,
  new_cursor_position : Int32,
  text_attribute : T2?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection_wrapper__commit_text_text_attribute.borrow_args(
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
  let value = m_input_connection_wrapper__commit_text_text_attribute.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__commit_text_text_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn InputConnectionWrapper::commit_text_text_attribute_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection_wrapper__delete_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"deleteSurroundingText", b"(II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#deleteSurroundingText(int,%20int)>
pub fn InputConnectionWrapper::delete_surrounding_text(
  self : InputConnectionWrapper,
  before_length : Int32,
  after_length : Int32,
) -> Bool {
  let args = m_input_connection_wrapper__delete_surrounding_text.borrow_args(2)
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  let value = m_input_connection_wrapper__delete_surrounding_text.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__delete_surrounding_text.release_args()
  value
}

///|
let m_input_connection_wrapper__delete_surrounding_text_in_code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"deleteSurroundingTextInCodePoints",
  b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#deleteSurroundingTextInCodePoints(int,%20int)>
pub fn InputConnectionWrapper::delete_surrounding_text_in_code_points(
  self : InputConnectionWrapper,
  before_length : Int32,
  after_length : Int32,
) -> Bool {
  let args = m_input_connection_wrapper__delete_surrounding_text_in_code_points.borrow_args(
    2,
  )
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  let value = m_input_connection_wrapper__delete_surrounding_text_in_code_points.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__delete_surrounding_text_in_code_points.release_args()
  value
}

///|
let m_input_connection_wrapper__end_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"endBatchEdit", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#endBatchEdit()>
pub fn InputConnectionWrapper::end_batch_edit(
  self : InputConnectionWrapper,
) -> Bool {
  let value = m_input_connection_wrapper__end_batch_edit.invoke_bool_0(self.0)
  value
}

///|
let m_input_connection_wrapper__finish_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"finishComposingText", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#finishComposingText()>
pub fn InputConnectionWrapper::finish_composing_text(
  self : InputConnectionWrapper,
) -> Bool {
  let value = m_input_connection_wrapper__finish_composing_text.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_input_connection_wrapper__get_cursor_caps_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"getCursorCapsMode", b"(I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#getCursorCapsMode(int)>
pub fn InputConnectionWrapper::get_cursor_caps_mode(
  self : InputConnectionWrapper,
  req_modes : Int32,
) -> Int32 {
  let value = m_input_connection_wrapper__get_cursor_caps_mode.invoke_i32_i32(
    self.0,
    req_modes,
  )
  value
}

///|
let m_input_connection_wrapper__get_extracted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"getExtractedText", b"(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#getExtractedText(android.view.inputmethod.ExtractedTextRequest,%20int)>
pub fn[T : IsExtractedTextRequest] InputConnectionWrapper::get_extracted_text(
  self : InputConnectionWrapper,
  request : T,
  flags : Int32,
) -> ExtractedText? {
  let args = m_input_connection_wrapper__get_extracted_text.borrow_args(2)
  let held0 = request.as_extracted_text_request().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_input_connection_wrapper__get_extracted_text.invoke_obj(
    self.0,
    args,
  )
  m_input_connection_wrapper__get_extracted_text.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ExtractedText::from_jobject(obj))
  }
}

///|
let m_input_connection_wrapper__get_selected_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"getSelectedText", b"(I)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#getSelectedText(int)>
pub fn InputConnectionWrapper::get_selected_text(
  self : InputConnectionWrapper,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_input_connection_wrapper__get_selected_text.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_input_connection_wrapper__get_surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"getSurroundingText", b"(III)Landroid/view/inputmethod/SurroundingText;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#getSurroundingText(int,%20int,%20int)>
pub fn InputConnectionWrapper::get_surrounding_text(
  self : InputConnectionWrapper,
  before_length : Int32,
  after_length : Int32,
  flags : Int32,
) -> SurroundingText? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_input_connection_wrapper__get_surrounding_text.borrow_args(3)
  args.set_i32(0, before_length)
  args.set_i32(1, after_length)
  args.set_i32(2, flags)
  let value = m_input_connection_wrapper__get_surrounding_text.invoke_obj(
    self.0,
    args,
  )
  m_input_connection_wrapper__get_surrounding_text.release_args()
  match value {
    None => None
    Some(obj) => Some(SurroundingText::from_jobject(obj))
  }
}

///|
pub fn InputConnectionWrapper::get_surrounding_text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_connection_wrapper__get_text_after_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"getTextAfterCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#getTextAfterCursor(int,%20int)>
pub fn InputConnectionWrapper::get_text_after_cursor(
  self : InputConnectionWrapper,
  n : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_input_connection_wrapper__get_text_after_cursor.invoke_obj_i32_i32(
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
let m_input_connection_wrapper__get_text_before_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"getTextBeforeCursor", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#getTextBeforeCursor(int,%20int)>
pub fn InputConnectionWrapper::get_text_before_cursor(
  self : InputConnectionWrapper,
  n : Int32,
  flags : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_input_connection_wrapper__get_text_before_cursor.invoke_obj_i32_i32(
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
let m_input_connection_wrapper__handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"getHandler", b"()Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#getHandler()>
pub fn InputConnectionWrapper::handler(
  self : InputConnectionWrapper,
) -> @AndroidOs.Handler? {
  let value = m_input_connection_wrapper__handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Handler::from_jobject(obj))
  }
}

///|
let m_input_connection_wrapper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"<init>", b"(Landroid/view/inputmethod/InputConnection;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#InputConnectionWrapper(android.view.inputmethod.InputConnection,%20boolean)>
pub fn[T : IsInputConnection] InputConnectionWrapper::new(
  target : T,
  mutable : Bool,
) -> InputConnectionWrapper {
  let args = m_input_connection_wrapper__new.borrow_args(2)
  let held0 = target.as_input_connection().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, mutable)
  let made = m_input_connection_wrapper__new.invoke_new(args)
  m_input_connection_wrapper__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InputConnectionWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputConnectionWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_connection_wrapper__perform_context_menu_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"performContextMenuAction",
  b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#performContextMenuAction(int)>
pub fn InputConnectionWrapper::perform_context_menu_action(
  self : InputConnectionWrapper,
  id : Int32,
) -> Bool {
  let value = m_input_connection_wrapper__perform_context_menu_action.invoke_bool_i32(
    self.0,
    id,
  )
  value
}

///|
let m_input_connection_wrapper__perform_editor_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"performEditorAction", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#performEditorAction(int)>
pub fn InputConnectionWrapper::perform_editor_action(
  self : InputConnectionWrapper,
  editor_action : Int32,
) -> Bool {
  let value = m_input_connection_wrapper__perform_editor_action.invoke_bool_i32(
    self.0,
    editor_action,
  )
  value
}

///|
let m_input_connection_wrapper__perform_handwriting_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"performHandwritingGesture",
  b"(Landroid/view/inputmethod/HandwritingGesture;Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#performHandwritingGesture(android.view.inputmethod.HandwritingGesture,%20java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : IsHandwritingGesture,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsIntConsumer,
] InputConnectionWrapper::perform_handwriting_gesture(
  self : InputConnectionWrapper,
  gesture : T0,
  executor : T1?,
  consumer : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection_wrapper__perform_handwriting_gesture.borrow_args(
    3,
  )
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
  m_input_connection_wrapper__perform_handwriting_gesture.invoke_void(
    self.0,
    args,
  )
  m_input_connection_wrapper__perform_handwriting_gesture.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn InputConnectionWrapper::perform_handwriting_gesture_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection_wrapper__perform_private_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"performPrivateCommand", b"(Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#performPrivateCommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] InputConnectionWrapper::perform_private_command(
  self : InputConnectionWrapper,
  action : String,
  data : T,
) -> Bool {
  let args = m_input_connection_wrapper__perform_private_command.borrow_args(2)
  args.set_string(0, action)
  let held1 = data.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_input_connection_wrapper__perform_private_command.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_connection_wrapper__perform_private_command.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_input_connection_wrapper__perform_spell_check : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"performSpellCheck", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#performSpellCheck()>
pub fn InputConnectionWrapper::perform_spell_check(
  self : InputConnectionWrapper,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_connection_wrapper__perform_spell_check.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputConnectionWrapper::perform_spell_check_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_connection_wrapper__preview_handwriting_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"previewHandwritingGesture",
  b"(Landroid/view/inputmethod/PreviewableHandwritingGesture;Landroid/os/CancellationSignal;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#previewHandwritingGesture(android.view.inputmethod.PreviewableHandwritingGesture,%20android.os.CancellationSignal)>
pub fn[
  T0 : IsPreviewableHandwritingGesture,
  T1 : @AndroidOs.IsCancellationSignal,
] InputConnectionWrapper::preview_handwriting_gesture(
  self : InputConnectionWrapper,
  gesture : T0,
  cancellation_signal : T1?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection_wrapper__preview_handwriting_gesture.borrow_args(
    2,
  )
  let held0 = gesture.as_previewable_handwriting_gesture().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_input_connection_wrapper__preview_handwriting_gesture.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__preview_handwriting_gesture.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn InputConnectionWrapper::preview_handwriting_gesture_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection_wrapper__replace_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"replaceText", b"(IILjava/lang/CharSequence;ILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#replaceText(int,%20int,%20java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T2 : @JavaLang.ToCharSequence, T4 : IsTextAttribute] InputConnectionWrapper::replace_text(
  self : InputConnectionWrapper,
  start : Int32,
  end : Int32,
  text : T2,
  new_cursor_position : Int32,
  text_attribute : T4?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection_wrapper__replace_text.borrow_args(5)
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
  let value = m_input_connection_wrapper__replace_text.invoke_bool(self.0, args)
  m_input_connection_wrapper__replace_text.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn InputConnectionWrapper::replace_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection_wrapper__report_fullscreen_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"reportFullscreenMode", b"(Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#reportFullscreenMode(boolean)>
pub fn InputConnectionWrapper::report_fullscreen_mode(
  self : InputConnectionWrapper,
  enabled : Bool,
) -> Bool {
  let args = m_input_connection_wrapper__report_fullscreen_mode.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_input_connection_wrapper__report_fullscreen_mode.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__report_fullscreen_mode.release_args()
  value
}

///|
let m_input_connection_wrapper__request_cursor_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"requestCursorUpdates", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#requestCursorUpdates(int)>
pub fn InputConnectionWrapper::request_cursor_updates(
  self : InputConnectionWrapper,
  cursor_update_mode : Int32,
) -> Bool {
  let value = m_input_connection_wrapper__request_cursor_updates.invoke_bool_i32(
    self.0,
    cursor_update_mode,
  )
  value
}

///|
let m_input_connection_wrapper__request_cursor_updates_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"requestCursorUpdates", b"(II)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#requestCursorUpdates(int,%20int)>
pub fn InputConnectionWrapper::request_cursor_updates_int(
  self : InputConnectionWrapper,
  cursor_update_mode : Int32,
  cursor_update_filter : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection_wrapper__request_cursor_updates_int.borrow_args(
    2,
  )
  args.set_i32(0, cursor_update_mode)
  args.set_i32(1, cursor_update_filter)
  let value = m_input_connection_wrapper__request_cursor_updates_int.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__request_cursor_updates_int.release_args()
  value
}

///|
pub fn InputConnectionWrapper::request_cursor_updates_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection_wrapper__request_text_bounds_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"requestTextBoundsInfo", b"(Landroid/graphics/RectF;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Landroid/graphics/RectF;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/view/inputmethod/TextBoundsInfoResult;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#requestTextBoundsInfo(android.graphics.RectF,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRectF,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsConsumer,
] InputConnectionWrapper::request_text_bounds_info(
  self : InputConnectionWrapper,
  bounds : T0,
  executor : T1,
  consumer : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_connection_wrapper__request_text_bounds_info.borrow_args(3)
  let held0 = bounds.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = consumer.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_input_connection_wrapper__request_text_bounds_info.invoke_void(self.0, args)
  m_input_connection_wrapper__request_text_bounds_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn InputConnectionWrapper::request_text_bounds_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_connection_wrapper__send_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"sendKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#sendKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] InputConnectionWrapper::send_key_event(
  self : InputConnectionWrapper,
  event : T,
) -> Bool {
  let value = m_input_connection_wrapper__send_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_input_connection_wrapper__set_composing_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"setComposingRegion", b"(II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#setComposingRegion(int,%20int)>
pub fn InputConnectionWrapper::set_composing_region(
  self : InputConnectionWrapper,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_input_connection_wrapper__set_composing_region.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_input_connection_wrapper__set_composing_region.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__set_composing_region.release_args()
  value
}

///|
let m_input_connection_wrapper__set_composing_region_text_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"setComposingRegion", b"(IILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#setComposingRegion(int,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T : IsTextAttribute] InputConnectionWrapper::set_composing_region_text_attribute(
  self : InputConnectionWrapper,
  start : Int32,
  end : Int32,
  text_attribute : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection_wrapper__set_composing_region_text_attribute.borrow_args(
    3,
  )
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = match text_attribute {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_attribute().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_input_connection_wrapper__set_composing_region_text_attribute.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__set_composing_region_text_attribute.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn InputConnectionWrapper::set_composing_region_text_attribute_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection_wrapper__set_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"setComposingText", b"(Ljava/lang/CharSequence;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#setComposingText(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] InputConnectionWrapper::set_composing_text(
  self : InputConnectionWrapper,
  text : T,
  new_cursor_position : Int32,
) -> Bool {
  let args = m_input_connection_wrapper__set_composing_text.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, new_cursor_position)
  let value = m_input_connection_wrapper__set_composing_text.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__set_composing_text.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_input_connection_wrapper__set_composing_text_text_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"setComposingText", b"(Ljava/lang/CharSequence;ILandroid/view/inputmethod/TextAttribute;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#setComposingText(java.lang.CharSequence,%20int,%20android.view.inputmethod.TextAttribute)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsTextAttribute] InputConnectionWrapper::set_composing_text_text_attribute(
  self : InputConnectionWrapper,
  text : T0,
  new_cursor_position : Int32,
  text_attribute : T2?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_connection_wrapper__set_composing_text_text_attribute.borrow_args(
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
  let value = m_input_connection_wrapper__set_composing_text_text_attribute.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__set_composing_text_text_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn InputConnectionWrapper::set_composing_text_text_attribute_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_connection_wrapper__set_ime_consumes_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"setImeConsumesInput", b"(Z)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#setImeConsumesInput(boolean)>
pub fn InputConnectionWrapper::set_ime_consumes_input(
  self : InputConnectionWrapper,
  ime_consumes_input : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_input_connection_wrapper__set_ime_consumes_input.borrow_args(1)
  args.set_bool(0, ime_consumes_input)
  let value = m_input_connection_wrapper__set_ime_consumes_input.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__set_ime_consumes_input.release_args()
  value
}

///|
pub fn InputConnectionWrapper::set_ime_consumes_input_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_connection_wrapper__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"setSelection", b"(II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#setSelection(int,%20int)>
pub fn InputConnectionWrapper::set_selection(
  self : InputConnectionWrapper,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_input_connection_wrapper__set_selection.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_input_connection_wrapper__set_selection.invoke_bool(
    self.0,
    args,
  )
  m_input_connection_wrapper__set_selection.release_args()
  value
}

///|
let m_input_connection_wrapper__set_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"setTarget", b"(Landroid/view/inputmethod/InputConnection;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#setTarget(android.view.inputmethod.InputConnection)>
pub fn[T : IsInputConnection] InputConnectionWrapper::set_target(
  self : InputConnectionWrapper,
  target : T,
) -> Unit {
  m_input_connection_wrapper__set_target.invoke_void_obj(
    self.0,
    target.as_input_connection().as_jobject(),
  )
}

///|
let m_input_connection_wrapper__take_snapshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputConnectionWrapper", b"takeSnapshot", b"()Landroid/view/inputmethod/TextSnapshot;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputConnectionWrapper#takeSnapshot()>
pub fn InputConnectionWrapper::take_snapshot(
  self : InputConnectionWrapper,
) -> TextSnapshot? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_connection_wrapper__take_snapshot.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TextSnapshot::from_jobject(obj))
  }
}

///|
pub fn InputConnectionWrapper::take_snapshot_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] InputConnectionWrapper::cast(
  obj : T,
) -> InputConnectionWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}
