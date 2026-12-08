///|
/// Defines a listener callback that is invoked when the primary clip on the clipboard changes.
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager.OnPrimaryClipChangedListener>
/// java: android.content.ClipboardManager$OnPrimaryClipChangedListener
pub struct ClipboardManager_OnPrimaryClipChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClipboardManager_OnPrimaryClipChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClipboardManager_OnPrimaryClipChangedListener with fn from_jobject(
  obj,
) {
  ClipboardManager_OnPrimaryClipChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClipboardManager_OnPrimaryClipChangedListener with fn static_class_name() {
  Some(b"android/content/ClipboardManager$OnPrimaryClipChangedListener")
}

///|
pub impl Eq for ClipboardManager_OnPrimaryClipChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ClipboardManager_OnPrimaryClipChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClipboardManager_OnPrimaryClipChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClipboardManager_OnPrimaryClipChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClipboardManager_OnPrimaryClipChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ClipboardManager_OnPrimaryClipChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ClipboardManager_OnPrimaryClipChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ClipboardManager_OnPrimaryClipChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ClipboardManager_OnPrimaryClipChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClipboardManager_OnPrimaryClipChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsClipboardManager_OnPrimaryClipChangedListener {
  fn as_clipboard_manager_on_primary_clip_changed_listener(Self) -> ClipboardManager_OnPrimaryClipChangedListener
}

///|
pub impl IsClipboardManager_OnPrimaryClipChangedListener for ClipboardManager_OnPrimaryClipChangedListener with fn as_clipboard_manager_on_primary_clip_changed_listener(
  self,
) {
  self
}

///|
pub extend ClipboardManager_OnPrimaryClipChangedListener with IsClipboardManager_OnPrimaryClipChangedListener::{
  as_clipboard_manager_on_primary_clip_changed_listener,
}

///|
pub impl @JavaLang.IsObject for ClipboardManager_OnPrimaryClipChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClipboardManager_OnPrimaryClipChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_clipboard_manager_on_primary_clip_changed_listener__on_primary_clip_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipboardManager$OnPrimaryClipChangedListener", b"onPrimaryClipChanged",
  b"()V", false,
)

///|
/// Callback that is invoked by `android.content.ClipboardManager` when the primary clip changes.
/// Docs: <https://developer.android.com/reference/android/content/ClipboardManager.OnPrimaryClipChangedListener#onPrimaryClipChanged()>
pub fn ClipboardManager_OnPrimaryClipChangedListener::on_primary_clip_changed(
  self : ClipboardManager_OnPrimaryClipChangedListener,
) -> Unit {
  m_clipboard_manager_on_primary_clip_changed_listener__on_primary_clip_changed.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ClipboardManager_OnPrimaryClipChangedListener::cast(
  obj : T,
) -> ClipboardManager_OnPrimaryClipChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.ClipboardManager$OnPrimaryClipChangedListener.onPrimaryClipChanged`.
pub fn ClipboardManager_OnPrimaryClipChangedListener::implement(
  on_primary_clip_changed : () -> Unit raise?,
) -> ClipboardManager_OnPrimaryClipChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/ClipboardManager$OnPrimaryClipChangedListener"],
    (__sig, _args) => {
      if __sig == "onPrimaryClipChanged()V" {
        on_primary_clip_changed()
        None
      } else {
        None
      }
    },
  )
  ClipboardManager_OnPrimaryClipChangedListener::from_jobject(__proxy)
}
