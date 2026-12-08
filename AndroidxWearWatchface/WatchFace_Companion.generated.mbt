///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.Companion>
/// java: androidx.wear.watchface.WatchFace$Companion
pub struct WatchFace_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFace_Companion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_Companion with fn from_jobject(
  obj,
) {
  WatchFace_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFace$Companion")
}

///|
pub impl Eq for WatchFace_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFace_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFace_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFace_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFace_Companion with Eq::{equal, not_equal}

///|
pub extend WatchFace_Companion with Hash::{hash_combine, hash}

///|
pub extend WatchFace_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFace_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFace_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFace_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFace_Companion {
  fn as_watch_face_companion(Self) -> WatchFace_Companion
}

///|
pub impl IsWatchFace_Companion for WatchFace_Companion with fn as_watch_face_companion(
  self,
) {
  self
}

///|
pub extend WatchFace_Companion with IsWatchFace_Companion::{
  as_watch_face_companion,
}

///|
pub impl @JavaLang.IsObject for WatchFace_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFace_Companion with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_companion__clear_all_editor_delegates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$Companion", b"clearAllEditorDelegates", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.Companion#clearAllEditorDelegates()>
pub fn WatchFace_Companion::clear_all_editor_delegates(
  self : WatchFace_Companion,
) -> Unit {
  m_watch_face_companion__clear_all_editor_delegates.invoke_void_0(self.0)
}

///|
let m_watch_face_companion__get_or_create_editor_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$Companion", b"getOrCreateEditorDelegate", b"(Landroid/content/ComponentName;)Lkotlinx/coroutines/CompletableDeferred;",
  false,
)

///|
/// signature: (Landroid/content/ComponentName;)Lkotlinx/coroutines/CompletableDeferred<Landroidx/wear/watchface/WatchFace$EditorDelegate;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.Companion#getOrCreateEditorDelegate(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] WatchFace_Companion::get_or_create_editor_delegate(
  self : WatchFace_Companion,
  component_name : T,
) -> @KotlinxCoroutines.CompletableDeferred[WatchFace_EditorDelegate] {
  let value = m_watch_face_companion__get_or_create_editor_delegate.invoke_obj_obj(
    self.0,
    component_name.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CompletableDeferred::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutines.CompletableDeferred::from_jobject(obj)
  }
}

///|
let m_watch_face_companion__is_legacy_watch_face_overlay_style_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$Companion", b"isLegacyWatchFaceOverlayStyleSupported",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.Companion#isLegacyWatchFaceOverlayStyleSupported()>
pub fn WatchFace_Companion::is_legacy_watch_face_overlay_style_supported(
  self : WatchFace_Companion,
) -> Bool {
  let value = m_watch_face_companion__is_legacy_watch_face_overlay_style_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_watch_face_companion__register_editor_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$Companion", b"registerEditorDelegate", b"(Landroid/content/ComponentName;Landroidx/wear/watchface/WatchFace$EditorDelegate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.Companion#registerEditorDelegate(android.content.ComponentName,%20androidx.wear.watchface.WatchFace.EditorDelegate)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : IsWatchFace_EditorDelegate] WatchFace_Companion::register_editor_delegate(
  self : WatchFace_Companion,
  component_name : T0,
  editor_delegate : T1,
) -> Unit {
  m_watch_face_companion__register_editor_delegate.invoke_void_obj_obj(
    self.0,
    component_name.as_component_name().as_jobject(),
    editor_delegate.as_watch_face_editor_delegate().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFace_Companion::cast(
  obj : T,
) -> WatchFace_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
