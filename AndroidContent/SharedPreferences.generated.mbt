///|
/// Interface for accessing and modifying preference data returned by Context#getSharedPreferences}.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences>
/// java: android.content.SharedPreferences
pub struct SharedPreferences(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedPreferences with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferences with fn from_jobject(obj) {
  SharedPreferences(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferences with fn static_class_name() {
  Some(b"android/content/SharedPreferences")
}

///|
pub impl Eq for SharedPreferences with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedPreferences with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedPreferences with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedPreferences with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedPreferences with Eq::{equal, not_equal}

///|
pub extend SharedPreferences with Hash::{hash_combine, hash}

///|
pub extend SharedPreferences with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedPreferences with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SharedPreferences",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedPreferences with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedPreferences {
  fn as_shared_preferences(Self) -> SharedPreferences
}

///|
pub impl IsSharedPreferences for SharedPreferences with fn as_shared_preferences(
  self,
) {
  self
}

///|
pub extend SharedPreferences with IsSharedPreferences::{as_shared_preferences}

///|
pub impl @JavaLang.IsObject for SharedPreferences with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedPreferences with @JavaLang.IsObject::{as_object}

///|
let m_shared_preferences__all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"getAll", b"()Ljava/util/Map;", false,
)

///|
/// Retrieve all values from the preferences.
/// signature: ()Ljava/util/Map<Ljava/lang/String;*>;
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#getAll()>
pub fn SharedPreferences::all(
  self : SharedPreferences,
) -> @JavaUtil.Map[@JavaLang.JString, @JniRuntime.JObject]? {
  let value = m_shared_preferences__all.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_shared_preferences__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"contains", b"(Ljava/lang/String;)Z", false,
)

///|
/// Checks whether the preferences contains a preference.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#contains(java.lang.String)>
pub fn SharedPreferences::contains(
  self : SharedPreferences,
  key : String,
) -> Bool {
  let args = m_shared_preferences__contains.borrow_args(1)
  args.set_string(0, key)
  let value = m_shared_preferences__contains.invoke_bool(self.0, args)
  args.drop_locals()
  m_shared_preferences__contains.release_args()
  value
}

///|
let m_shared_preferences__edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"edit", b"()Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Create a new Editor for these preferences, through which you can make modifications to the data in the preferences and atomically commit those changes back to the SharedPreferences
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#edit()>
pub fn SharedPreferences::edit(
  self : SharedPreferences,
) -> SharedPreferences_Editor {
  let value = m_shared_preferences__edit.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"getBoolean", b"(Ljava/lang/String;Z)Z",
  false,
)

///|
/// Retrieve a boolean value from the preferences.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#getBoolean(java.lang.String,%20boolean)>
pub fn SharedPreferences::get_boolean(
  self : SharedPreferences,
  key : String,
  def_value : Bool,
) -> Bool {
  let args = m_shared_preferences__get_boolean.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, def_value)
  let value = m_shared_preferences__get_boolean.invoke_bool(self.0, args)
  args.drop_locals()
  m_shared_preferences__get_boolean.release_args()
  value
}

///|
let m_shared_preferences__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"getFloat", b"(Ljava/lang/String;F)F", false,
)

///|
/// Retrieve a float value from the preferences.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#getFloat(java.lang.String,%20float)>
pub fn SharedPreferences::get_float(
  self : SharedPreferences,
  key : String,
  def_value : Float,
) -> Float {
  let args = m_shared_preferences__get_float.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, def_value)
  let value = m_shared_preferences__get_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_shared_preferences__get_float.release_args()
  value
}

///|
let m_shared_preferences__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"getInt", b"(Ljava/lang/String;I)I", false,
)

///|
/// Retrieve an int value from the preferences.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#getInt(java.lang.String,%20int)>
pub fn SharedPreferences::get_int(
  self : SharedPreferences,
  key : String,
  def_value : Int32,
) -> Int32 {
  let args = m_shared_preferences__get_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, def_value)
  let value = m_shared_preferences__get_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_shared_preferences__get_int.release_args()
  value
}

///|
let m_shared_preferences__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"getLong", b"(Ljava/lang/String;J)J", false,
)

///|
/// Retrieve a long value from the preferences.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#getLong(java.lang.String,%20long)>
pub fn SharedPreferences::get_long(
  self : SharedPreferences,
  key : String,
  def_value : Int64,
) -> Int64 {
  let args = m_shared_preferences__get_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, def_value)
  let value = m_shared_preferences__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_shared_preferences__get_long.release_args()
  value
}

///|
let m_shared_preferences__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"getString", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Retrieve a String value from the preferences.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#getString(java.lang.String,%20java.lang.String)>
pub fn SharedPreferences::get_string(
  self : SharedPreferences,
  key : String,
  def_value : String?,
) -> String? {
  let args = m_shared_preferences__get_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, def_value)
  let value = m_shared_preferences__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_shared_preferences__get_string.release_args()
  value
}

///|
let m_shared_preferences__get_string_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"getStringSet", b"(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;",
  false,
)

///|
/// Retrieve a set of String values from the preferences.
/// signature: (Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#getStringSet(java.lang.String,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] SharedPreferences::get_string_set(
  self : SharedPreferences,
  key : String,
  def_values : T?,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let args = m_shared_preferences__get_string_set.borrow_args(2)
  args.set_string(0, key)
  let held1 = match def_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_set().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_shared_preferences__get_string_set.invoke_obj(self.0, args)
  args.drop_locals()
  m_shared_preferences__get_string_set.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_shared_preferences__register_on_shared_preference_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"registerOnSharedPreferenceChangeListener",
  b"(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V", false,
)

///|
/// Registers a callback to be invoked when a change happens to a preference.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#registerOnSharedPreferenceChangeListener(android.content.SharedPreferences.OnSharedPreferenceChangeListener)>
pub fn[T : IsSharedPreferences_OnSharedPreferenceChangeListener] SharedPreferences::register_on_shared_preference_change_listener(
  self : SharedPreferences,
  listener : T,
) -> Unit {
  m_shared_preferences__register_on_shared_preference_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_shared_preferences_on_shared_preference_change_listener()
    .as_jobject(),
  )
}

///|
let m_shared_preferences__unregister_on_shared_preference_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences", b"unregisterOnSharedPreferenceChangeListener",
  b"(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V", false,
)

///|
/// Unregisters a previous callback.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences#unregisterOnSharedPreferenceChangeListener(android.content.SharedPreferences.OnSharedPreferenceChangeListener)>
pub fn[T : IsSharedPreferences_OnSharedPreferenceChangeListener] SharedPreferences::unregister_on_shared_preference_change_listener(
  self : SharedPreferences,
  listener : T,
) -> Unit {
  m_shared_preferences__unregister_on_shared_preference_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_shared_preferences_on_shared_preference_change_listener()
    .as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedPreferences::cast(
  obj : T,
) -> SharedPreferences? {
  @JniRuntime.cast(obj.as_jobject())
}
