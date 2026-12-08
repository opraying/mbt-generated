///|
/// Interface to the clipboard service, for placing and retrieving text in the global clipboard.
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager>
/// java: android.content.ClipboardManager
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
  Some(b"android/content/ClipboardManager")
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
let m_clipboard_manager__add_primary_clip_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"addPrimaryClipChangedListener", b"(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#addPrimaryClipChangedListener(android.content.ClipboardManager.OnPrimaryClipChangedListener)>
pub fn[T : IsClipboardManager_OnPrimaryClipChangedListener] ClipboardManager::add_primary_clip_changed_listener(
  self : ClipboardManager,
  what : T,
) -> Unit {
  m_clipboard_manager__add_primary_clip_changed_listener.invoke_void_obj(
    self.0,
    what.as_clipboard_manager_on_primary_clip_changed_listener().as_jobject(),
  )
}

///|
let m_clipboard_manager__clear_primary_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"clearPrimaryClip", b"()V", false,
)

///|
/// Clears any current primary clip on the clipboard.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#clearPrimaryClip()>
pub fn ClipboardManager::clear_primary_clip(
  self : ClipboardManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_clipboard_manager__clear_primary_clip.invoke_void_0(self.0)
}

///|
pub fn ClipboardManager::clear_primary_clip_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_clipboard_manager__has_primary_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"hasPrimaryClip", b"()Z", false,
)

///|
/// Returns true if there is currently a primary clip on the clipboard.
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#hasPrimaryClip()>
pub fn ClipboardManager::has_primary_clip(self : ClipboardManager) -> Bool {
  let value = m_clipboard_manager__has_primary_clip.invoke_bool_0(self.0)
  value
}

///|
let m_clipboard_manager__has_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"hasText", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#hasText()>
pub fn ClipboardManager::has_text(self : ClipboardManager) -> Bool {
  let value = m_clipboard_manager__has_text.invoke_bool_0(self.0)
  value
}

///|
let m_clipboard_manager__primary_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"getPrimaryClip", b"()Landroid/content/ClipData;",
  false,
)

///|
/// Returns the current primary clip on the clipboard.
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#getPrimaryClip()>
pub fn ClipboardManager::primary_clip(self : ClipboardManager) -> ClipData? {
  let value = m_clipboard_manager__primary_clip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClipData::from_jobject(obj))
  }
}

///|
let m_clipboard_manager__primary_clip_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"getPrimaryClipDescription", b"()Landroid/content/ClipDescription;",
  false,
)

///|
/// Returns a description of the current primary clip on the clipboard but not a copy of its data.
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#getPrimaryClipDescription()>
pub fn ClipboardManager::primary_clip_description(
  self : ClipboardManager,
) -> ClipDescription? {
  let value = m_clipboard_manager__primary_clip_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClipDescription::from_jobject(obj))
  }
}

///|
let m_clipboard_manager__remove_primary_clip_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"removePrimaryClipChangedListener", b"(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#removePrimaryClipChangedListener(android.content.ClipboardManager.OnPrimaryClipChangedListener)>
pub fn[T : IsClipboardManager_OnPrimaryClipChangedListener] ClipboardManager::remove_primary_clip_changed_listener(
  self : ClipboardManager,
  what : T,
) -> Unit {
  m_clipboard_manager__remove_primary_clip_changed_listener.invoke_void_obj(
    self.0,
    what.as_clipboard_manager_on_primary_clip_changed_listener().as_jobject(),
  )
}

///|
let m_clipboard_manager__set_primary_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"setPrimaryClip", b"(Landroid/content/ClipData;)V",
  false,
)

///|
/// Sets the current primary clip on the clipboard.
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#setPrimaryClip(android.content.ClipData)>
pub fn[T : IsClipData] ClipboardManager::set_primary_clip(
  self : ClipboardManager,
  clip : T,
) -> Unit {
  m_clipboard_manager__set_primary_clip.invoke_void_obj(
    self.0,
    clip.as_clip_data().as_jobject(),
  )
}

///|
let m_clipboard_manager__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"setText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ClipboardManager::set_text(
  self : ClipboardManager,
  text : T,
) -> Unit {
  m_clipboard_manager__set_text.invoke_void_obj(self.0, text.to_char_sequence())
}

///|
let m_clipboard_manager__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager#getText()>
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
