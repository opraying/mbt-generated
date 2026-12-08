///|
/// This class provides access to the system search services.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager>
/// java: android.app.SearchManager
pub struct SearchManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchManager with fn from_jobject(obj) {
  SearchManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchManager with fn static_class_name() {
  Some(b"android/app/SearchManager")
}

///|
pub impl Eq for SearchManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchManager with Eq::{equal, not_equal}

///|
pub extend SearchManager with Hash::{hash_combine, hash}

///|
pub extend SearchManager with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchManager {
  fn as_search_manager(Self) -> SearchManager
}

///|
pub impl IsSearchManager for SearchManager with fn as_search_manager(self) {
  self
}

///|
pub extend SearchManager with IsSearchManager::{as_search_manager}

///|
pub impl @AndroidContent.IsDialogInterface_OnCancelListener for SearchManager with fn as_dialog_interface_on_cancel_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnCancelListener::from_jobject(self.0)
}

///|
pub extend SearchManager with @AndroidContent.IsDialogInterface_OnCancelListener::{
  as_dialog_interface_on_cancel_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnDismissListener for SearchManager with fn as_dialog_interface_on_dismiss_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnDismissListener::from_jobject(self.0)
}

///|
pub extend SearchManager with @AndroidContent.IsDialogInterface_OnDismissListener::{
  as_dialog_interface_on_dismiss_listener,
}

///|
pub impl @JavaLang.IsObject for SearchManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#ACTION_KEY>
pub const SearchManager_ACTION_KEY : String = "action_key"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#ACTION_MSG>
pub const SearchManager_ACTION_MSG : String = "action_msg"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#APP_DATA>
pub const SearchManager_APP_DATA : String = "app_data"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#CURSOR_EXTRA_KEY_IN_PROGRESS>
pub const SearchManager_CURSOR_EXTRA_KEY_IN_PROGRESS : String = "in_progress"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#EXTRA_DATA_KEY>
pub const SearchManager_EXTRA_DATA_KEY : String = "intent_extra_data_key"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#EXTRA_NEW_SEARCH>
pub const SearchManager_EXTRA_NEW_SEARCH : String = "new_search"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#EXTRA_SELECT_QUERY>
pub const SearchManager_EXTRA_SELECT_QUERY : String = "select_query"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#EXTRA_WEB_SEARCH_PENDINGINTENT>
pub const SearchManager_EXTRA_WEB_SEARCH_PENDINGINTENT : String = "web_search_pendingintent"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#FLAG_QUERY_REFINEMENT>
pub const SearchManager_FLAG_QUERY_REFINEMENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#INTENT_ACTION_GLOBAL_SEARCH>
pub const SearchManager_INTENT_ACTION_GLOBAL_SEARCH : String = "android.search.action.GLOBAL_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#INTENT_ACTION_SEARCHABLES_CHANGED>
pub const SearchManager_INTENT_ACTION_SEARCHABLES_CHANGED : String = "android.search.action.SEARCHABLES_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#INTENT_ACTION_SEARCH_SETTINGS>
pub const SearchManager_INTENT_ACTION_SEARCH_SETTINGS : String = "android.search.action.SEARCH_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#INTENT_ACTION_SEARCH_SETTINGS_CHANGED>
pub const SearchManager_INTENT_ACTION_SEARCH_SETTINGS_CHANGED : String = "android.search.action.SETTINGS_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#INTENT_ACTION_WEB_SEARCH_SETTINGS>
pub const SearchManager_INTENT_ACTION_WEB_SEARCH_SETTINGS : String = "android.search.action.WEB_SEARCH_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#INTENT_GLOBAL_SEARCH_ACTIVITY_CHANGED>
pub const SearchManager_INTENT_GLOBAL_SEARCH_ACTIVITY_CHANGED : String = "android.search.action.GLOBAL_SEARCH_ACTIVITY_CHANGED"

///|
let f_search_manager__menu_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/SearchManager", b"MENU_KEY", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#MENU_KEY>
pub fn SearchManager::get_menu_key() -> UInt16 {
  f_search_manager__menu_key.get_static_char()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#MENU_KEYCODE>
pub const SearchManager_MENU_KEYCODE : Int32 = 47

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#QUERY>
pub const SearchManager_QUERY : String = "query"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SHORTCUT_MIME_TYPE>
pub const SearchManager_SHORTCUT_MIME_TYPE : String = "vnd.android.cursor.item/vnd.android.search.suggest"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_AUDIO_CHANNEL_CONFIG>
pub const SearchManager_SUGGEST_COLUMN_AUDIO_CHANNEL_CONFIG : String = "suggest_audio_channel_config"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_CONTENT_TYPE>
pub const SearchManager_SUGGEST_COLUMN_CONTENT_TYPE : String = "suggest_content_type"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_DURATION>
pub const SearchManager_SUGGEST_COLUMN_DURATION : String = "suggest_duration"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_FLAGS>
pub const SearchManager_SUGGEST_COLUMN_FLAGS : String = "suggest_flags"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_FORMAT>
pub const SearchManager_SUGGEST_COLUMN_FORMAT : String = "suggest_format"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_ICON_1>
pub const SearchManager_SUGGEST_COLUMN_ICON_1 : String = "suggest_icon_1"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_ICON_2>
pub const SearchManager_SUGGEST_COLUMN_ICON_2 : String = "suggest_icon_2"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_INTENT_ACTION>
pub const SearchManager_SUGGEST_COLUMN_INTENT_ACTION : String = "suggest_intent_action"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_INTENT_DATA>
pub const SearchManager_SUGGEST_COLUMN_INTENT_DATA : String = "suggest_intent_data"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_INTENT_DATA_ID>
pub const SearchManager_SUGGEST_COLUMN_INTENT_DATA_ID : String = "suggest_intent_data_id"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_INTENT_EXTRA_DATA>
pub const SearchManager_SUGGEST_COLUMN_INTENT_EXTRA_DATA : String = "suggest_intent_extra_data"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_IS_LIVE>
pub const SearchManager_SUGGEST_COLUMN_IS_LIVE : String = "suggest_is_live"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_LAST_ACCESS_HINT>
pub const SearchManager_SUGGEST_COLUMN_LAST_ACCESS_HINT : String = "suggest_last_access_hint"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_PRODUCTION_YEAR>
pub const SearchManager_SUGGEST_COLUMN_PRODUCTION_YEAR : String = "suggest_production_year"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_PURCHASE_PRICE>
pub const SearchManager_SUGGEST_COLUMN_PURCHASE_PRICE : String = "suggest_purchase_price"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_QUERY>
pub const SearchManager_SUGGEST_COLUMN_QUERY : String = "suggest_intent_query"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_RATING_SCORE>
pub const SearchManager_SUGGEST_COLUMN_RATING_SCORE : String = "suggest_rating_score"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_RATING_STYLE>
pub const SearchManager_SUGGEST_COLUMN_RATING_STYLE : String = "suggest_rating_style"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_RENTAL_PRICE>
pub const SearchManager_SUGGEST_COLUMN_RENTAL_PRICE : String = "suggest_rental_price"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_RESULT_CARD_IMAGE>
pub const SearchManager_SUGGEST_COLUMN_RESULT_CARD_IMAGE : String = "suggest_result_card_image"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_SHORTCUT_ID>
pub const SearchManager_SUGGEST_COLUMN_SHORTCUT_ID : String = "suggest_shortcut_id"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_SPINNER_WHILE_REFRESHING>
pub const SearchManager_SUGGEST_COLUMN_SPINNER_WHILE_REFRESHING : String = "suggest_spinner_while_refreshing"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_TEXT_1>
pub const SearchManager_SUGGEST_COLUMN_TEXT_1 : String = "suggest_text_1"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_TEXT_2>
pub const SearchManager_SUGGEST_COLUMN_TEXT_2 : String = "suggest_text_2"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_TEXT_2_URL>
pub const SearchManager_SUGGEST_COLUMN_TEXT_2_URL : String = "suggest_text_2_url"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_VIDEO_HEIGHT>
pub const SearchManager_SUGGEST_COLUMN_VIDEO_HEIGHT : String = "suggest_video_height"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_COLUMN_VIDEO_WIDTH>
pub const SearchManager_SUGGEST_COLUMN_VIDEO_WIDTH : String = "suggest_video_width"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_MIME_TYPE>
pub const SearchManager_SUGGEST_MIME_TYPE : String = "vnd.android.cursor.dir/vnd.android.search.suggest"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_NEVER_MAKE_SHORTCUT>
pub const SearchManager_SUGGEST_NEVER_MAKE_SHORTCUT : String = "_-1"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_PARAMETER_LIMIT>
pub const SearchManager_SUGGEST_PARAMETER_LIMIT : String = "limit"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_URI_PATH_QUERY>
pub const SearchManager_SUGGEST_URI_PATH_QUERY : String = "search_suggest_query"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#SUGGEST_URI_PATH_SHORTCUT>
pub const SearchManager_SUGGEST_URI_PATH_SHORTCUT : String = "search_suggest_shortcut"

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#USER_QUERY>
pub const SearchManager_USER_QUERY : String = "user_query"

///|
let m_search_manager__get_searchable_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"getSearchableInfo", b"(Landroid/content/ComponentName;)Landroid/app/SearchableInfo;",
  false,
)

///|
/// Gets information about a searchable activity.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#getSearchableInfo(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] SearchManager::get_searchable_info(
  self : SearchManager,
  component_name : T,
) -> SearchableInfo? {
  let value = m_search_manager__get_searchable_info.invoke_obj_obj(
    self.0,
    component_name.as_component_name().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SearchableInfo::from_jobject(obj))
  }
}

///|
let m_search_manager__global_search_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"getGlobalSearchActivity", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Gets the name of the global search activity.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#getGlobalSearchActivity()>
pub fn SearchManager::global_search_activity(
  self : SearchManager,
) -> @AndroidContent.ComponentName? {
  let value = m_search_manager__global_search_activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_search_manager__on_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"onCancel", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#onCancel(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] SearchManager::on_cancel(
  self : SearchManager,
  dialog : T,
) -> Unit {
  m_search_manager__on_cancel.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
let m_search_manager__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"onDismiss", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#onDismiss(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] SearchManager::on_dismiss(
  self : SearchManager,
  dialog : T,
) -> Unit {
  m_search_manager__on_dismiss.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
let m_search_manager__searchables_in_global_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"getSearchablesInGlobalSearch", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a list of the searchable activities that can be included in global search.
/// signature: ()Ljava/util/List<Landroid/app/SearchableInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#getSearchablesInGlobalSearch()>
pub fn SearchManager::searchables_in_global_search(
  self : SearchManager,
) -> @JavaUtil.List[SearchableInfo]? {
  let value = m_search_manager__searchables_in_global_search.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_search_manager__set_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"setOnCancelListener", b"(Landroid/app/SearchManager$OnCancelListener;)V",
  false,
)

///|
/// Set or clear the callback that will be invoked whenever the search UI is canceled.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#setOnCancelListener(android.app.SearchManager.OnCancelListener)>
pub fn[T : IsSearchManager_OnCancelListener] SearchManager::set_on_cancel_listener(
  self : SearchManager,
  listener : T,
) -> Unit {
  m_search_manager__set_on_cancel_listener.invoke_void_obj(
    self.0,
    listener.as_search_manager_on_cancel_listener().as_jobject(),
  )
}

///|
let m_search_manager__set_on_dismiss_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"setOnDismissListener", b"(Landroid/app/SearchManager$OnDismissListener;)V",
  false,
)

///|
/// Set or clear the callback that will be invoked whenever the search UI is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#setOnDismissListener(android.app.SearchManager.OnDismissListener)>
pub fn[T : IsSearchManager_OnDismissListener] SearchManager::set_on_dismiss_listener(
  self : SearchManager,
  listener : T,
) -> Unit {
  m_search_manager__set_on_dismiss_listener.invoke_void_obj(
    self.0,
    listener.as_search_manager_on_dismiss_listener().as_jobject(),
  )
}

///|
let m_search_manager__start_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"startSearch", b"(Ljava/lang/String;ZLandroid/content/ComponentName;Landroid/os/Bundle;Z)V",
  false,
)

///|
/// Launch search UI.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#startSearch(java.lang.String,%20boolean,%20android.content.ComponentName,%20android.os.Bundle,%20boolean)>
pub fn[T2 : @AndroidContent.IsComponentName, T3 : @AndroidOs.IsBundle] SearchManager::start_search(
  self : SearchManager,
  initial_query : String,
  select_initial_query : Bool,
  launch_activity : T2,
  app_search_data : T3,
  global_search : Bool,
) -> Unit {
  let args = m_search_manager__start_search.borrow_args(5)
  args.set_string(0, initial_query)
  args.set_bool(1, select_initial_query)
  let held2 = launch_activity.as_component_name().as_jobject()
  args.set_obj(2, held2)
  let held3 = app_search_data.as_bundle().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, global_search)
  m_search_manager__start_search.invoke_void(self.0, args)
  args.drop_locals()
  m_search_manager__start_search.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_search_manager__stop_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"stopSearch", b"()V", false,
)

///|
/// Terminate search UI.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#stopSearch()>
pub fn SearchManager::stop_search(self : SearchManager) -> Unit {
  m_search_manager__stop_search.invoke_void_0(self.0)
}

///|
let m_search_manager__trigger_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager", b"triggerSearch", b"(Ljava/lang/String;Landroid/content/ComponentName;Landroid/os/Bundle;)V",
  false,
)

///|
/// Similar to `#startSearch` but actually fires off the search query after invoking the search dialog.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager#triggerSearch(java.lang.String,%20android.content.ComponentName,%20android.os.Bundle)>
pub fn[T1 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] SearchManager::trigger_search(
  self : SearchManager,
  query : String,
  launch_activity : T1,
  app_search_data : T2,
) -> Unit {
  let args = m_search_manager__trigger_search.borrow_args(3)
  args.set_string(0, query)
  let held1 = launch_activity.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let held2 = app_search_data.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_search_manager__trigger_search.invoke_void(self.0, args)
  args.drop_locals()
  m_search_manager__trigger_search.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchManager::cast(
  obj : T,
) -> SearchManager? {
  @JniRuntime.cast(obj.as_jobject())
}
