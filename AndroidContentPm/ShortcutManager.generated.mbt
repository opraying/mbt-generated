///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager>
/// java: android.content.pm.ShortcutManager
pub struct ShortcutManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortcutManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortcutManager with fn from_jobject(obj) {
  ShortcutManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortcutManager with fn static_class_name() {
  Some(b"android/content/pm/ShortcutManager")
}

///|
pub impl Eq for ShortcutManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortcutManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortcutManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortcutManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortcutManager with Eq::{equal, not_equal}

///|
pub extend ShortcutManager with Hash::{hash_combine, hash}

///|
pub extend ShortcutManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortcutManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShortcutManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShortcutManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortcutManager {
  fn as_shortcut_manager(Self) -> ShortcutManager
}

///|
pub impl IsShortcutManager for ShortcutManager with fn as_shortcut_manager(self) {
  self
}

///|
pub extend ShortcutManager with IsShortcutManager::{as_shortcut_manager}

///|
pub impl @JavaLang.IsObject for ShortcutManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShortcutManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#FLAG_MATCH_CACHED>
pub const ShortcutManager_FLAG_MATCH_CACHED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#FLAG_MATCH_DYNAMIC>
pub const ShortcutManager_FLAG_MATCH_DYNAMIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#FLAG_MATCH_MANIFEST>
pub const ShortcutManager_FLAG_MATCH_MANIFEST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#FLAG_MATCH_PINNED>
pub const ShortcutManager_FLAG_MATCH_PINNED : Int32 = 4

///|
let m_shortcut_manager__add_dynamic_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"addDynamicShortcuts", b"(Ljava/util/List;)Z",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;)Z
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#addDynamicShortcuts(java.util.List)>
pub fn[T : @JavaUtil.IsList] ShortcutManager::add_dynamic_shortcuts(
  self : ShortcutManager,
  shortcut_info_list : T,
) -> Bool {
  let value = m_shortcut_manager__add_dynamic_shortcuts.invoke_bool_obj(
    self.0,
    shortcut_info_list.as_list().as_jobject(),
  )
  value
}

///|
let m_shortcut_manager__create_shortcut_result_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"createShortcutResultIntent", b"(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#createShortcutResultIntent(android.content.pm.ShortcutInfo)>
pub fn[T : IsShortcutInfo] ShortcutManager::create_shortcut_result_intent(
  self : ShortcutManager,
  shortcut : T,
) -> @AndroidContent.Intent? {
  let value = m_shortcut_manager__create_shortcut_result_intent.invoke_obj_obj(
    self.0,
    shortcut.as_shortcut_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_shortcut_manager__disable_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"disableShortcuts", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#disableShortcuts(java.util.List)>
pub fn[T : @JavaUtil.IsList] ShortcutManager::disable_shortcuts(
  self : ShortcutManager,
  shortcut_ids : T,
) -> Unit {
  m_shortcut_manager__disable_shortcuts.invoke_void_obj(
    self.0,
    shortcut_ids.as_list().as_jobject(),
  )
}

///|
let m_shortcut_manager__disable_shortcuts_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"disableShortcuts", b"(Ljava/util/List;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;Ljava/lang/CharSequence;)V
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#disableShortcuts(java.util.List,%20java.lang.CharSequence)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaLang.ToCharSequence] ShortcutManager::disable_shortcuts_char_sequence(
  self : ShortcutManager,
  shortcut_ids : T0,
  disabled_message : T1,
) -> Unit {
  m_shortcut_manager__disable_shortcuts_char_sequence.invoke_void_obj_obj(
    self.0,
    shortcut_ids.as_list().as_jobject(),
    disabled_message.to_char_sequence(),
  )
}

///|
let m_shortcut_manager__dynamic_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"getDynamicShortcuts", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#getDynamicShortcuts()>
pub fn ShortcutManager::dynamic_shortcuts(
  self : ShortcutManager,
) -> @JavaUtil.List[ShortcutInfo] {
  let value = m_shortcut_manager__dynamic_shortcuts.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_shortcut_manager__enable_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"enableShortcuts", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#enableShortcuts(java.util.List)>
pub fn[T : @JavaUtil.IsList] ShortcutManager::enable_shortcuts(
  self : ShortcutManager,
  shortcut_ids : T,
) -> Unit {
  m_shortcut_manager__enable_shortcuts.invoke_void_obj(
    self.0,
    shortcut_ids.as_list().as_jobject(),
  )
}

///|
let m_shortcut_manager__get_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"getShortcuts", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#getShortcuts(int)>
pub fn ShortcutManager::get_shortcuts(
  self : ShortcutManager,
  match_flags : Int32,
) -> @JavaUtil.List[ShortcutInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_shortcut_manager__get_shortcuts.invoke_obj_i32(
    self.0,
    match_flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ShortcutManager::get_shortcuts_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_shortcut_manager__icon_max_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"getIconMaxHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#getIconMaxHeight()>
pub fn ShortcutManager::icon_max_height(self : ShortcutManager) -> Int32 {
  let value = m_shortcut_manager__icon_max_height.invoke_i32_0(self.0)
  value
}

///|
let m_shortcut_manager__icon_max_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"getIconMaxWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#getIconMaxWidth()>
pub fn ShortcutManager::icon_max_width(self : ShortcutManager) -> Int32 {
  let value = m_shortcut_manager__icon_max_width.invoke_i32_0(self.0)
  value
}

///|
let m_shortcut_manager__is_rate_limiting_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"isRateLimitingActive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#isRateLimitingActive()>
pub fn ShortcutManager::is_rate_limiting_active(self : ShortcutManager) -> Bool {
  let value = m_shortcut_manager__is_rate_limiting_active.invoke_bool_0(self.0)
  value
}

///|
let m_shortcut_manager__is_request_pin_shortcut_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"isRequestPinShortcutSupported", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#isRequestPinShortcutSupported()>
pub fn ShortcutManager::is_request_pin_shortcut_supported(
  self : ShortcutManager,
) -> Bool {
  let value = m_shortcut_manager__is_request_pin_shortcut_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_shortcut_manager__manifest_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"getManifestShortcuts", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#getManifestShortcuts()>
pub fn ShortcutManager::manifest_shortcuts(
  self : ShortcutManager,
) -> @JavaUtil.List[ShortcutInfo] {
  let value = m_shortcut_manager__manifest_shortcuts.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_shortcut_manager__max_shortcut_count_per_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"getMaxShortcutCountPerActivity", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#getMaxShortcutCountPerActivity()>
pub fn ShortcutManager::max_shortcut_count_per_activity(
  self : ShortcutManager,
) -> Int32 {
  let value = m_shortcut_manager__max_shortcut_count_per_activity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_shortcut_manager__pinned_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"getPinnedShortcuts", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#getPinnedShortcuts()>
pub fn ShortcutManager::pinned_shortcuts(
  self : ShortcutManager,
) -> @JavaUtil.List[ShortcutInfo] {
  let value = m_shortcut_manager__pinned_shortcuts.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_shortcut_manager__push_dynamic_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"pushDynamicShortcut", b"(Landroid/content/pm/ShortcutInfo;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#pushDynamicShortcut(android.content.pm.ShortcutInfo)>
pub fn[T : IsShortcutInfo] ShortcutManager::push_dynamic_shortcut(
  self : ShortcutManager,
  shortcut : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_shortcut_manager__push_dynamic_shortcut.invoke_void_obj(
    self.0,
    shortcut.as_shortcut_info().as_jobject(),
  )
}

///|
pub fn ShortcutManager::push_dynamic_shortcut_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_shortcut_manager__remove_all_dynamic_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"removeAllDynamicShortcuts", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#removeAllDynamicShortcuts()>
pub fn ShortcutManager::remove_all_dynamic_shortcuts(
  self : ShortcutManager,
) -> Unit {
  m_shortcut_manager__remove_all_dynamic_shortcuts.invoke_void_0(self.0)
}

///|
let m_shortcut_manager__remove_dynamic_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"removeDynamicShortcuts", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#removeDynamicShortcuts(java.util.List)>
pub fn[T : @JavaUtil.IsList] ShortcutManager::remove_dynamic_shortcuts(
  self : ShortcutManager,
  shortcut_ids : T,
) -> Unit {
  m_shortcut_manager__remove_dynamic_shortcuts.invoke_void_obj(
    self.0,
    shortcut_ids.as_list().as_jobject(),
  )
}

///|
let m_shortcut_manager__remove_long_lived_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"removeLongLivedShortcuts", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#removeLongLivedShortcuts(java.util.List)>
pub fn[T : @JavaUtil.IsList] ShortcutManager::remove_long_lived_shortcuts(
  self : ShortcutManager,
  shortcut_ids : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_shortcut_manager__remove_long_lived_shortcuts.invoke_void_obj(
    self.0,
    shortcut_ids.as_list().as_jobject(),
  )
}

///|
pub fn ShortcutManager::remove_long_lived_shortcuts_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_shortcut_manager__report_shortcut_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"reportShortcutUsed", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#reportShortcutUsed(java.lang.String)>
pub fn ShortcutManager::report_shortcut_used(
  self : ShortcutManager,
  shortcut_id : String,
) -> Unit {
  let args = m_shortcut_manager__report_shortcut_used.borrow_args(1)
  args.set_string(0, shortcut_id)
  m_shortcut_manager__report_shortcut_used.invoke_void(self.0, args)
  args.drop_locals()
  m_shortcut_manager__report_shortcut_used.release_args()
}

///|
let m_shortcut_manager__request_pin_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"requestPinShortcut", b"(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#requestPinShortcut(android.content.pm.ShortcutInfo,%20android.content.IntentSender)>
pub fn[T0 : IsShortcutInfo, T1 : @AndroidContent.IsIntentSender] ShortcutManager::request_pin_shortcut(
  self : ShortcutManager,
  shortcut : T0,
  result_intent : T1?,
) -> Bool {
  let args = m_shortcut_manager__request_pin_shortcut.borrow_args(2)
  let held0 = shortcut.as_shortcut_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = match result_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent_sender().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_shortcut_manager__request_pin_shortcut.invoke_bool(self.0, args)
  m_shortcut_manager__request_pin_shortcut.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_shortcut_manager__set_dynamic_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"setDynamicShortcuts", b"(Ljava/util/List;)Z",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;)Z
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#setDynamicShortcuts(java.util.List)>
pub fn[T : @JavaUtil.IsList] ShortcutManager::set_dynamic_shortcuts(
  self : ShortcutManager,
  shortcut_info_list : T,
) -> Bool {
  let value = m_shortcut_manager__set_dynamic_shortcuts.invoke_bool_obj(
    self.0,
    shortcut_info_list.as_list().as_jobject(),
  )
  value
}

///|
let m_shortcut_manager__update_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutManager", b"updateShortcuts", b"(Ljava/util/List;)Z",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;)Z
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutManager#updateShortcuts(java.util.List)>
pub fn[T : @JavaUtil.IsList] ShortcutManager::update_shortcuts(
  self : ShortcutManager,
  shortcut_info_list : T,
) -> Bool {
  let value = m_shortcut_manager__update_shortcuts.invoke_bool_obj(
    self.0,
    shortcut_info_list.as_list().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ShortcutManager::cast(
  obj : T,
) -> ShortcutManager? {
  @JniRuntime.cast(obj.as_jobject())
}
