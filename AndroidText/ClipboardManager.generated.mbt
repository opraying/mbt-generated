///|
/// Docs: <https://developer.android.com/reference/android/text/ClipboardManager>
/// java: android.text.ClipboardManager
pub struct ClipboardManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClipboardManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClipboardManager with fn from_jobject(obj) {
  ClipboardManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClipboardManager with fn static_class_name() {
  Some(b"android/text/ClipboardManager")
}

///|
pub impl Eq for ClipboardManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClipboardManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClipboardManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClipboardManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClipboardManager with Eq::{equal, not_equal}

///|
pub extend ClipboardManager with Hash::{hash_combine, hash}

///|
pub extend ClipboardManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ClipboardManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClipboardManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClipboardManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsClipboardManager {
  fn as_clipboard_manager(Self) -> ClipboardManager
}

///|
pub impl IsClipboardManager for ClipboardManager with fn as_clipboard_manager(
  self,
) {
  self
}

///|
pub extend ClipboardManager with IsClipboardManager::{as_clipboard_manager}

///|
pub impl @JavaLang.IsObject for ClipboardManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClipboardManager with @JavaLang.IsObject::{as_object}

///|
let m_clipboard_manager__has_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/ClipboardManager", b"hasText", b"()Z", false,
)

///|
/// Returns true if the clipboard contains text; false otherwise.
/// Docs: <https://developer.android.com/reference/android/text/ClipboardManager#hasText()>
pub fn ClipboardManager::has_text(self : ClipboardManager) -> Bool {
  let value = m_clipboard_manager__has_text.invoke_bool_0(self.0)
  value
}

///|
let m_clipboard_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/ClipboardManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/ClipboardManager#ClipboardManager()>
pub fn ClipboardManager::new() -> ClipboardManager {
  let made = m_clipboard_manager__new.invoke_new_0()
  match made {
    Some(obj) => ClipboardManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipboardManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clipboard_manager__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/ClipboardManager", b"setText", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the contents of the clipboard to the specified text.
/// Docs: <https://developer.android.com/reference/android/text/ClipboardManager#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ClipboardManager::set_text(
  self : ClipboardManager,
  text : T,
) -> Unit {
  m_clipboard_manager__set_text.invoke_void_obj(self.0, text.to_char_sequence())
}

///|
let m_clipboard_manager__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/ClipboardManager", b"getText", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the text on the clipboard.
/// Docs: <https://developer.android.com/reference/android/text/ClipboardManager#getText()>
pub fn ClipboardManager::text(
  self : ClipboardManager,
) -> @JavaLang.CharSequence? {
  let value = m_clipboard_manager__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClipboardManager::cast(
  obj : T,
) -> ClipboardManager? {
  @JniRuntime.cast(obj.as_jobject())
}
