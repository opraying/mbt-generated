///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot>
/// java: android.view.inputmethod.TextSnapshot
pub struct TextSnapshot(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextSnapshot with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextSnapshot with fn from_jobject(obj) {
  TextSnapshot(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextSnapshot with fn static_class_name() {
  Some(b"android/view/inputmethod/TextSnapshot")
}

///|
pub impl Eq for TextSnapshot with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextSnapshot with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextSnapshot with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextSnapshot with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextSnapshot with Eq::{equal, not_equal}

///|
pub extend TextSnapshot with Hash::{hash_combine, hash}

///|
pub extend TextSnapshot with Show::{output, to_string}

///|
pub impl @debug.Debug for TextSnapshot with fn to_repr(self) {
  @debug.Repr::opaque_("TextSnapshot", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextSnapshot with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextSnapshot {
  fn as_text_snapshot(Self) -> TextSnapshot
}

///|
pub impl IsTextSnapshot for TextSnapshot with fn as_text_snapshot(self) {
  self
}

///|
pub extend TextSnapshot with IsTextSnapshot::{as_text_snapshot}

///|
pub impl @JavaLang.IsObject for TextSnapshot with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextSnapshot with @JavaLang.IsObject::{as_object}

///|
let m_text_snapshot__composition_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextSnapshot", b"getCompositionEnd", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot#getCompositionEnd()>
pub fn TextSnapshot::composition_end(
  self : TextSnapshot,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_snapshot__composition_end.invoke_i32_0(self.0)
  value
}

///|
pub fn TextSnapshot::composition_end_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_snapshot__composition_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextSnapshot", b"getCompositionStart", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot#getCompositionStart()>
pub fn TextSnapshot::composition_start(
  self : TextSnapshot,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_snapshot__composition_start.invoke_i32_0(self.0)
  value
}

///|
pub fn TextSnapshot::composition_start_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_snapshot__cursor_caps_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextSnapshot", b"getCursorCapsMode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot#getCursorCapsMode()>
pub fn TextSnapshot::cursor_caps_mode(
  self : TextSnapshot,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_snapshot__cursor_caps_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn TextSnapshot::cursor_caps_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_snapshot__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextSnapshot", b"<init>", b"(Landroid/view/inputmethod/SurroundingText;III)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot#TextSnapshot(android.view.inputmethod.SurroundingText,%20int,%20int,%20int)>
pub fn[T : IsSurroundingText] TextSnapshot::new(
  surrounding_text : T,
  composition_start : Int32,
  composition_end : Int32,
  cursor_caps_mode : Int32,
) -> TextSnapshot raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_text_snapshot__new.borrow_args(4)
  let held0 = surrounding_text.as_surrounding_text().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, composition_start)
  args.set_i32(2, composition_end)
  args.set_i32(3, cursor_caps_mode)
  let made = m_text_snapshot__new.invoke_new(args)
  m_text_snapshot__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TextSnapshot::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextSnapshot::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TextSnapshot::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_snapshot__selection_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextSnapshot", b"getSelectionEnd", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot#getSelectionEnd()>
pub fn TextSnapshot::selection_end(
  self : TextSnapshot,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_snapshot__selection_end.invoke_i32_0(self.0)
  value
}

///|
pub fn TextSnapshot::selection_end_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_snapshot__selection_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextSnapshot", b"getSelectionStart", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot#getSelectionStart()>
pub fn TextSnapshot::selection_start(
  self : TextSnapshot,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_snapshot__selection_start.invoke_i32_0(self.0)
  value
}

///|
pub fn TextSnapshot::selection_start_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_snapshot__surrounding_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextSnapshot", b"getSurroundingText", b"()Landroid/view/inputmethod/SurroundingText;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextSnapshot#getSurroundingText()>
pub fn TextSnapshot::surrounding_text(
  self : TextSnapshot,
) -> SurroundingText raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_snapshot__surrounding_text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurroundingText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurroundingText::from_jobject(obj)
  }
}

///|
pub fn TextSnapshot::surrounding_text_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextSnapshot::cast(obj : T) -> TextSnapshot? {
  @JniRuntime.cast(obj.as_jobject())
}
