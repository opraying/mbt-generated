///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession>
/// java: android.view.inputmethod.InputMethodSession
pub struct InputMethodSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethodSession with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSession with fn from_jobject(obj) {
  InputMethodSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSession with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethodSession")
}

///|
pub impl Eq for InputMethodSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethodSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethodSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethodSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethodSession with Eq::{equal, not_equal}

///|
pub extend InputMethodSession with Hash::{hash_combine, hash}

///|
pub extend InputMethodSession with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMethodSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMethodSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMethodSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMethodSession {
  fn as_input_method_session(Self) -> InputMethodSession
}

///|
pub impl IsInputMethodSession for InputMethodSession with fn as_input_method_session(
  self,
) {
  self
}

///|
pub extend InputMethodSession with IsInputMethodSession::{
  as_input_method_session,
}

///|
pub impl @JavaLang.IsObject for InputMethodSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethodSession with @JavaLang.IsObject::{as_object}

///|
let m_input_method_session__app_private_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"appPrivateCommand", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#appPrivateCommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] InputMethodSession::app_private_command(
  self : InputMethodSession,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_input_method_session__app_private_command.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_input_method_session__app_private_command.invoke_void(self.0, args)
  args.drop_locals()
  m_input_method_session__app_private_command.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_input_method_session__dispatch_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"dispatchGenericMotionEvent",
  b"(ILandroid/view/MotionEvent;Landroid/view/inputmethod/InputMethodSession$EventCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#dispatchGenericMotionEvent(int,%20android.view.MotionEvent,%20android.view.inputmethod.InputMethodSession.EventCallback)>
pub fn[T1 : @AndroidView.IsMotionEvent, T2 : IsInputMethodSession_EventCallback] InputMethodSession::dispatch_generic_motion_event(
  self : InputMethodSession,
  arg0 : Int32,
  arg1 : T1,
  arg2 : T2,
) -> Unit {
  let args = m_input_method_session__dispatch_generic_motion_event.borrow_args(
    3,
  )
  args.set_i32(0, arg0)
  let held1 = arg1.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_input_method_session_event_callback().as_jobject()
  args.set_obj(2, held2)
  m_input_method_session__dispatch_generic_motion_event.invoke_void(
    self.0,
    args,
  )
  m_input_method_session__dispatch_generic_motion_event.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_input_method_session__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"dispatchKeyEvent", b"(ILandroid/view/KeyEvent;Landroid/view/inputmethod/InputMethodSession$EventCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#dispatchKeyEvent(int,%20android.view.KeyEvent,%20android.view.inputmethod.InputMethodSession.EventCallback)>
pub fn[T1 : @AndroidView.IsKeyEvent, T2 : IsInputMethodSession_EventCallback] InputMethodSession::dispatch_key_event(
  self : InputMethodSession,
  arg0 : Int32,
  arg1 : T1,
  arg2 : T2,
) -> Unit {
  let args = m_input_method_session__dispatch_key_event.borrow_args(3)
  args.set_i32(0, arg0)
  let held1 = arg1.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_input_method_session_event_callback().as_jobject()
  args.set_obj(2, held2)
  m_input_method_session__dispatch_key_event.invoke_void(self.0, args)
  m_input_method_session__dispatch_key_event.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_input_method_session__dispatch_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"dispatchTrackballEvent", b"(ILandroid/view/MotionEvent;Landroid/view/inputmethod/InputMethodSession$EventCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#dispatchTrackballEvent(int,%20android.view.MotionEvent,%20android.view.inputmethod.InputMethodSession.EventCallback)>
pub fn[T1 : @AndroidView.IsMotionEvent, T2 : IsInputMethodSession_EventCallback] InputMethodSession::dispatch_trackball_event(
  self : InputMethodSession,
  arg0 : Int32,
  arg1 : T1,
  arg2 : T2,
) -> Unit {
  let args = m_input_method_session__dispatch_trackball_event.borrow_args(3)
  args.set_i32(0, arg0)
  let held1 = arg1.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_input_method_session_event_callback().as_jobject()
  args.set_obj(2, held2)
  m_input_method_session__dispatch_trackball_event.invoke_void(self.0, args)
  m_input_method_session__dispatch_trackball_event.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_input_method_session__display_completions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"displayCompletions", b"([Landroid/view/inputmethod/CompletionInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#displayCompletions(android.view.inputmethod.CompletionInfo[])>
pub fn InputMethodSession::display_completions(
  self : InputMethodSession,
  arg0 : @JniRuntime.JObjectArray[CompletionInfo],
) -> Unit {
  m_input_method_session__display_completions.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_input_method_session__finish_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"finishInput", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#finishInput()>
pub fn InputMethodSession::finish_input(self : InputMethodSession) -> Unit {
  m_input_method_session__finish_input.invoke_void_0(self.0)
}

///|
let m_input_method_session__toggle_soft_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"toggleSoftInput", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#toggleSoftInput(int,%20int)>
pub fn InputMethodSession::toggle_soft_input(
  self : InputMethodSession,
  arg0 : Int32,
  arg1 : Int32,
) -> Unit {
  m_input_method_session__toggle_soft_input.invoke_void_i32_i32(
    self.0,
    arg0,
    arg1,
  )
}

///|
let m_input_method_session__update_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"updateCursor", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#updateCursor(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] InputMethodSession::update_cursor(
  self : InputMethodSession,
  arg0 : T,
) -> Unit {
  m_input_method_session__update_cursor.invoke_void_obj(
    self.0,
    arg0.as_rect().as_jobject(),
  )
}

///|
let m_input_method_session__update_cursor_anchor_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"updateCursorAnchorInfo", b"(Landroid/view/inputmethod/CursorAnchorInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#updateCursorAnchorInfo(android.view.inputmethod.CursorAnchorInfo)>
pub fn[T : IsCursorAnchorInfo] InputMethodSession::update_cursor_anchor_info(
  self : InputMethodSession,
  arg0 : T,
) -> Unit {
  m_input_method_session__update_cursor_anchor_info.invoke_void_obj(
    self.0,
    arg0.as_cursor_anchor_info().as_jobject(),
  )
}

///|
let m_input_method_session__update_extracted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"updateExtractedText", b"(ILandroid/view/inputmethod/ExtractedText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#updateExtractedText(int,%20android.view.inputmethod.ExtractedText)>
pub fn[T : IsExtractedText] InputMethodSession::update_extracted_text(
  self : InputMethodSession,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_input_method_session__update_extracted_text.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_extracted_text().as_jobject(),
  )
}

///|
let m_input_method_session__update_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"updateSelection", b"(IIIIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#updateSelection(int,%20int,%20int,%20int,%20int,%20int)>
pub fn InputMethodSession::update_selection(
  self : InputMethodSession,
  arg0 : Int32,
  arg1 : Int32,
  arg2 : Int32,
  arg3 : Int32,
  arg4 : Int32,
  arg5 : Int32,
) -> Unit {
  let args = m_input_method_session__update_selection.borrow_args(6)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  args.set_i32(3, arg3)
  args.set_i32(4, arg4)
  args.set_i32(5, arg5)
  m_input_method_session__update_selection.invoke_void(self.0, args)
  m_input_method_session__update_selection.release_args()
}

///|
let m_input_method_session__view_clicked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession", b"viewClicked", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession#viewClicked(boolean)>
pub fn InputMethodSession::view_clicked(
  self : InputMethodSession,
  arg0 : Bool,
) -> Unit {
  m_input_method_session__view_clicked.invoke_void_bool(self.0, arg0)
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethodSession::cast(
  obj : T,
) -> InputMethodSession? {
  @JniRuntime.cast(obj.as_jobject())
}
