///|
/// Used to help create `Preference` hierarchies from activities or XML.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager>
/// java: androidx.preference.PreferenceManager
pub struct PreferenceManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager with fn from_jobject(obj) {
  PreferenceManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager with fn static_class_name() {
  Some(b"androidx/preference/PreferenceManager")
}

///|
pub impl Eq for PreferenceManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceManager with Eq::{equal, not_equal}

///|
pub extend PreferenceManager with Hash::{hash_combine, hash}

///|
pub extend PreferenceManager with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceManager {
  fn as_preference_manager(Self) -> PreferenceManager
}

///|
pub impl IsPreferenceManager for PreferenceManager with fn as_preference_manager(
  self,
) {
  self
}

///|
pub extend PreferenceManager with IsPreferenceManager::{as_preference_manager}

///|
pub impl @JavaLang.IsObject for PreferenceManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#KEY_HAS_SET_DEFAULT_VALUES>
pub const PreferenceManager_KEY_HAS_SET_DEFAULT_VALUES : String = "_has_set_default_values"

///|
let m_preference_manager__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Returns the context.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getContext()>
pub fn PreferenceManager::context(
  self : PreferenceManager,
) -> @AndroidContent.Context {
  let value = m_preference_manager__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_preference_manager__create_preference_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"createPreferenceScreen", b"(Landroid/content/Context;)Landroidx/preference/PreferenceScreen;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#createPreferenceScreen(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceManager::create_preference_screen(
  self : PreferenceManager,
  context : T,
) -> PreferenceScreen {
  let value = m_preference_manager__create_preference_screen.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PreferenceScreen::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PreferenceScreen::from_jobject(obj)
  }
}

///|
let m_preference_manager__find_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"findPreference", b"(Ljava/lang/CharSequence;)Landroidx/preference/Preference;",
  false,
)

///|
/// Finds a `Preference` with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/CharSequence;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#findPreference(java.lang.CharSequence)>
pub fn[W : @JavaLang.ToCharSequence] PreferenceManager::find_preference(
  self : PreferenceManager,
  key : W,
) -> Preference? {
  let value = m_preference_manager__find_preference.invoke_obj_obj(
    self.0,
    key.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Preference::from_jobject(obj))
  }
}

///|
let m_preference_manager__get_default_shared_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getDefaultSharedPreferences", b"(Landroid/content/Context;)Landroid/content/SharedPreferences;",
  true,
)

///|
/// Gets a `SharedPreferences` instance that points to the default file that is used by the preference framework in the given context.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getDefaultSharedPreferences(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceManager::get_default_shared_preferences(
  context : T,
) -> @AndroidContent.SharedPreferences? {
  let value = m_preference_manager__get_default_shared_preferences.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.SharedPreferences::from_jobject(obj))
  }
}

///|
let m_preference_manager__inflate_from_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"inflateFromResource", b"(Landroid/content/Context;ILandroidx/preference/PreferenceScreen;)Landroidx/preference/PreferenceScreen;",
  false,
)

///|
/// Inflates a preference hierarchy from XML.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#inflateFromResource(android.content.Context,%20int,%20androidx.preference.PreferenceScreen)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsPreferenceScreen] PreferenceManager::inflate_from_resource(
  self : PreferenceManager,
  context : T0,
  res_id : Int32,
  root_preferences : T2?,
) -> PreferenceScreen {
  let args = m_preference_manager__inflate_from_resource.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let held2 = match root_preferences {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_preference_screen().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_preference_manager__inflate_from_resource.invoke_obj(
    self.0,
    args,
  )
  m_preference_manager__inflate_from_resource.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      PreferenceScreen::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PreferenceScreen::from_jobject(obj)
  }
}

///|
let m_preference_manager__is_storage_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"isStorageDefault", b"()Z", false,
)

///|
/// Indicates if the storage location used internally by this class is the default provided by the hosting `Context`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#isStorageDefault()>
pub fn PreferenceManager::is_storage_default(self : PreferenceManager) -> Bool {
  let value = m_preference_manager__is_storage_default.invoke_bool_0(self.0)
  value
}

///|
let m_preference_manager__is_storage_device_protected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"isStorageDeviceProtected", b"()Z",
  false,
)

///|
/// Indicates if the storage location used internally by this class is backed by device-protected storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#isStorageDeviceProtected()>
pub fn PreferenceManager::is_storage_device_protected(
  self : PreferenceManager,
) -> Bool {
  let value = m_preference_manager__is_storage_device_protected.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_preference_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#PreferenceManager(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceManager::new(
  context : T,
) -> PreferenceManager {
  let made = m_preference_manager__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => PreferenceManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_manager__on_display_preference_dialog_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getOnDisplayPreferenceDialogListener",
  b"()Landroidx/preference/PreferenceManager$OnDisplayPreferenceDialogListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getOnDisplayPreferenceDialogListener()>
pub fn PreferenceManager::on_display_preference_dialog_listener(
  self : PreferenceManager,
) -> PreferenceManager_OnDisplayPreferenceDialogListener? {
  let value = m_preference_manager__on_display_preference_dialog_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        PreferenceManager_OnDisplayPreferenceDialogListener::from_jobject(obj),
      )
  }
}

///|
let m_preference_manager__on_navigate_to_screen_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getOnNavigateToScreenListener", b"()Landroidx/preference/PreferenceManager$OnNavigateToScreenListener;",
  false,
)

///|
/// Returns the `PreferenceManager.OnNavigateToScreenListener`, if one has been set.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getOnNavigateToScreenListener()>
pub fn PreferenceManager::on_navigate_to_screen_listener(
  self : PreferenceManager,
) -> PreferenceManager_OnNavigateToScreenListener? {
  let value = m_preference_manager__on_navigate_to_screen_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(PreferenceManager_OnNavigateToScreenListener::from_jobject(obj))
  }
}

///|
let m_preference_manager__on_preference_tree_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getOnPreferenceTreeClickListener",
  b"()Landroidx/preference/PreferenceManager$OnPreferenceTreeClickListener;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getOnPreferenceTreeClickListener()>
pub fn PreferenceManager::on_preference_tree_click_listener(
  self : PreferenceManager,
) -> PreferenceManager_OnPreferenceTreeClickListener? {
  let value = m_preference_manager__on_preference_tree_click_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(PreferenceManager_OnPreferenceTreeClickListener::from_jobject(obj))
  }
}

///|
let m_preference_manager__preference_comparison_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getPreferenceComparisonCallback", b"()Landroidx/preference/PreferenceManager$PreferenceComparisonCallback;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getPreferenceComparisonCallback()>
pub fn PreferenceManager::preference_comparison_callback(
  self : PreferenceManager,
) -> PreferenceManager_PreferenceComparisonCallback? {
  let value = m_preference_manager__preference_comparison_callback.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(PreferenceManager_PreferenceComparisonCallback::from_jobject(obj))
  }
}

///|
let m_preference_manager__preference_data_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getPreferenceDataStore", b"()Landroidx/preference/PreferenceDataStore;",
  false,
)

///|
/// Returns the `PreferenceDataStore` associated with this manager or `null` if the default `SharedPreferences` are used instead.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getPreferenceDataStore()>
pub fn PreferenceManager::preference_data_store(
  self : PreferenceManager,
) -> PreferenceDataStore? {
  let value = m_preference_manager__preference_data_store.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PreferenceDataStore::from_jobject(obj))
  }
}

///|
let m_preference_manager__preference_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getPreferenceScreen", b"()Landroidx/preference/PreferenceScreen;",
  false,
)

///|
/// Returns the root of the preference hierarchy managed by this class.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getPreferenceScreen()>
pub fn PreferenceManager::preference_screen(
  self : PreferenceManager,
) -> PreferenceScreen? {
  let value = m_preference_manager__preference_screen.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PreferenceScreen::from_jobject(obj))
  }
}

///|
let m_preference_manager__set_default_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setDefaultValues", b"(Landroid/content/Context;IZ)V",
  true,
)

///|
/// Sets the default values from an XML preference file by reading the values defined by each `Preference` item's `android:defaultValue` attribute.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setDefaultValues(android.content.Context,%20int,%20boolean)>
pub fn[T : @AndroidContent.IsContext] PreferenceManager::set_default_values(
  context : T,
  res_id : Int32,
  read_again : Bool,
) -> Unit {
  let args = m_preference_manager__set_default_values.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  args.set_bool(2, read_again)
  m_preference_manager__set_default_values.invoke_static_void(args)
  m_preference_manager__set_default_values.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_preference_manager__set_default_values_string_int_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setDefaultValues", b"(Landroid/content/Context;Ljava/lang/String;IIZ)V",
  true,
)

///|
/// Similar to `#setDefaultValues(Context, int, boolean)` but allows the client to provide the filename and mode of the shared preferences file.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setDefaultValues(android.content.Context,%20java.lang.String,%20int,%20int,%20boolean)>
pub fn[T : @AndroidContent.IsContext] PreferenceManager::set_default_values_string_int_int_bool(
  context : T,
  shared_preferences_name : String,
  shared_preferences_mode : Int32,
  res_id : Int32,
  read_again : Bool,
) -> Unit {
  let args = m_preference_manager__set_default_values_string_int_int_bool.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, shared_preferences_name)
  args.set_i32(2, shared_preferences_mode)
  args.set_i32(3, res_id)
  args.set_bool(4, read_again)
  m_preference_manager__set_default_values_string_int_int_bool.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_preference_manager__set_default_values_string_int_int_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_preference_manager__set_on_display_preference_dialog_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setOnDisplayPreferenceDialogListener",
  b"(Landroidx/preference/PreferenceManager$OnDisplayPreferenceDialogListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setOnDisplayPreferenceDialogListener(androidx.preference.PreferenceManager.OnDisplayPreferenceDialogListener)>
pub fn[T : IsPreferenceManager_OnDisplayPreferenceDialogListener] PreferenceManager::set_on_display_preference_dialog_listener(
  self : PreferenceManager,
  on_display_preference_dialog_listener : T?,
) -> Unit {
  let held0 = match on_display_preference_dialog_listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_preference_manager_on_display_preference_dialog_listener()
      .as_jobject()
  }
  m_preference_manager__set_on_display_preference_dialog_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_preference_manager__set_on_navigate_to_screen_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setOnNavigateToScreenListener", b"(Landroidx/preference/PreferenceManager$OnNavigateToScreenListener;)V",
  false,
)

///|
/// Sets the callback to be invoked when a `PreferenceScreen` in the hierarchy rooted at this `PreferenceManager` is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setOnNavigateToScreenListener(androidx.preference.PreferenceManager.OnNavigateToScreenListener)>
pub fn[T : IsPreferenceManager_OnNavigateToScreenListener] PreferenceManager::set_on_navigate_to_screen_listener(
  self : PreferenceManager,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_preference_manager_on_navigate_to_screen_listener().as_jobject()
  }
  m_preference_manager__set_on_navigate_to_screen_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_preference_manager__set_on_preference_tree_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setOnPreferenceTreeClickListener",
  b"(Landroidx/preference/PreferenceManager$OnPreferenceTreeClickListener;)V", false,
)

///|
/// Sets the callback to be invoked when a `Preference` in the hierarchy rooted at this `PreferenceManager` is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setOnPreferenceTreeClickListener(androidx.preference.PreferenceManager.OnPreferenceTreeClickListener)>
pub fn[T : IsPreferenceManager_OnPreferenceTreeClickListener] PreferenceManager::set_on_preference_tree_click_listener(
  self : PreferenceManager,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_preference_manager_on_preference_tree_click_listener().as_jobject()
  }
  m_preference_manager__set_on_preference_tree_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_preference_manager__set_preference_comparison_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setPreferenceComparisonCallback", b"(Landroidx/preference/PreferenceManager$PreferenceComparisonCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setPreferenceComparisonCallback(androidx.preference.PreferenceManager.PreferenceComparisonCallback)>
pub fn[T : IsPreferenceManager_PreferenceComparisonCallback] PreferenceManager::set_preference_comparison_callback(
  self : PreferenceManager,
  preference_comparison_callback : T?,
) -> Unit {
  let held0 = match preference_comparison_callback {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_preference_manager_preference_comparison_callback().as_jobject()
  }
  m_preference_manager__set_preference_comparison_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_preference_manager__set_preference_data_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setPreferenceDataStore", b"(Landroidx/preference/PreferenceDataStore;)V",
  false,
)

///|
/// Sets a `PreferenceDataStore` to be used by all preferences associated with this manager that don't have a custom `PreferenceDataStore` assigned via `Preference#setPreferenceDataStore(PreferenceDataStore)`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] PreferenceManager::set_preference_data_store(
  self : PreferenceManager,
  data_store : T?,
) -> Unit {
  let held0 = match data_store {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_preference_data_store().as_jobject()
  }
  m_preference_manager__set_preference_data_store.invoke_void_obj(self.0, held0)
}

///|
let m_preference_manager__set_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setPreferences", b"(Landroidx/preference/PreferenceScreen;)Z",
  false,
)

///|
/// Sets the root of the preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setPreferences(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceManager::set_preferences(
  self : PreferenceManager,
  preference_screen : T,
) -> Bool {
  let value = m_preference_manager__set_preferences.invoke_bool_obj(
    self.0,
    preference_screen.as_preference_screen().as_jobject(),
  )
  value
}

///|
let m_preference_manager__set_shared_preferences_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setSharedPreferencesMode", b"(I)V",
  false,
)

///|
/// Sets the mode of the `SharedPreferences` file that preferences managed by this will use.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setSharedPreferencesMode(int)>
pub fn PreferenceManager::set_shared_preferences_mode(
  self : PreferenceManager,
  shared_preferences_mode : Int32,
) -> Unit {
  m_preference_manager__set_shared_preferences_mode.invoke_void_i32(
    self.0,
    shared_preferences_mode,
  )
}

///|
let m_preference_manager__set_shared_preferences_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setSharedPreferencesName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the name of the `SharedPreferences` file that preferences managed by this will use.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setSharedPreferencesName(java.lang.String)>
pub fn PreferenceManager::set_shared_preferences_name(
  self : PreferenceManager,
  shared_preferences_name : String,
) -> Unit {
  let args = m_preference_manager__set_shared_preferences_name.borrow_args(1)
  args.set_string(0, shared_preferences_name)
  m_preference_manager__set_shared_preferences_name.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_manager__set_shared_preferences_name.release_args()
}

///|
let m_preference_manager__set_storage_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setStorageDefault", b"()V", false,
)

///|
/// Sets the storage location used internally by this class to be the default provided by the hosting `Context`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setStorageDefault()>
pub fn PreferenceManager::set_storage_default(self : PreferenceManager) -> Unit {
  m_preference_manager__set_storage_default.invoke_void_0(self.0)
}

///|
let m_preference_manager__set_storage_device_protected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"setStorageDeviceProtected", b"()V",
  false,
)

///|
/// Explicitly set the storage location used internally by this class to be device-protected storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#setStorageDeviceProtected()>
pub fn PreferenceManager::set_storage_device_protected(
  self : PreferenceManager,
) -> Unit {
  m_preference_manager__set_storage_device_protected.invoke_void_0(self.0)
}

///|
let m_preference_manager__shared_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getSharedPreferences", b"()Landroid/content/SharedPreferences;",
  false,
)

///|
/// Gets a `SharedPreferences` instance that preferences managed by this will use.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getSharedPreferences()>
pub fn PreferenceManager::shared_preferences(
  self : PreferenceManager,
) -> @AndroidContent.SharedPreferences? {
  let value = m_preference_manager__shared_preferences.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.SharedPreferences::from_jobject(obj))
  }
}

///|
let m_preference_manager__shared_preferences_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getSharedPreferencesMode", b"()I",
  false,
)

///|
/// Returns the current mode of the `SharedPreferences` file that preferences managed by this will use.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getSharedPreferencesMode()>
pub fn PreferenceManager::shared_preferences_mode(
  self : PreferenceManager,
) -> Int32 {
  let value = m_preference_manager__shared_preferences_mode.invoke_i32_0(self.0)
  value
}

///|
let m_preference_manager__shared_preferences_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"getSharedPreferencesName", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the current name of the `SharedPreferences` file that preferences managed by this will use.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#getSharedPreferencesName()>
pub fn PreferenceManager::shared_preferences_name(
  self : PreferenceManager,
) -> String? {
  let value = m_preference_manager__shared_preferences_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_preference_manager__show_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager", b"showDialog", b"(Landroidx/preference/Preference;)V",
  false,
)

///|
/// Called when a preference requests that a dialog be shown to complete a user interaction.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager#showDialog(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceManager::show_dialog(
  self : PreferenceManager,
  preference : T,
) -> Unit {
  m_preference_manager__show_dialog.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceManager::cast(
  obj : T,
) -> PreferenceManager? {
  @JniRuntime.cast(obj.as_jobject())
}
