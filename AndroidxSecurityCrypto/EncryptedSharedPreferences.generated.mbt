///|
/// An implementation of `SharedPreferences` that encrypts keys and values.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences>
/// java: androidx.security.crypto.EncryptedSharedPreferences
pub struct EncryptedSharedPreferences(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncryptedSharedPreferences with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncryptedSharedPreferences with fn from_jobject(
  obj,
) {
  EncryptedSharedPreferences(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncryptedSharedPreferences with fn static_class_name() {
  Some(b"androidx/security/crypto/EncryptedSharedPreferences")
}

///|
pub impl Eq for EncryptedSharedPreferences with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncryptedSharedPreferences with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncryptedSharedPreferences with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncryptedSharedPreferences with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncryptedSharedPreferences with Eq::{equal, not_equal}

///|
pub extend EncryptedSharedPreferences with Hash::{hash_combine, hash}

///|
pub extend EncryptedSharedPreferences with Show::{output, to_string}

///|
pub impl @debug.Debug for EncryptedSharedPreferences with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncryptedSharedPreferences",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncryptedSharedPreferences with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncryptedSharedPreferences {
  fn as_encrypted_shared_preferences(Self) -> EncryptedSharedPreferences
}

///|
pub impl IsEncryptedSharedPreferences for EncryptedSharedPreferences with fn as_encrypted_shared_preferences(
  self,
) {
  self
}

///|
pub extend EncryptedSharedPreferences with IsEncryptedSharedPreferences::{
  as_encrypted_shared_preferences,
}

///|
pub impl @AndroidContent.IsSharedPreferences for EncryptedSharedPreferences with fn as_shared_preferences(
  self,
) {
  @AndroidContent.SharedPreferences::from_jobject(self.0)
}

///|
pub extend EncryptedSharedPreferences with @AndroidContent.IsSharedPreferences::{
  as_shared_preferences,
}

///|
pub impl @JavaLang.IsObject for EncryptedSharedPreferences with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncryptedSharedPreferences with @JavaLang.IsObject::{as_object}

///|
let m_encrypted_shared_preferences__all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"getAll", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;*>;
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#getAll()>
pub fn EncryptedSharedPreferences::all(
  self : EncryptedSharedPreferences,
) -> @JavaUtil.Map[@JavaLang.JString, @JniRuntime.JObject] {
  let value = m_encrypted_shared_preferences__all.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_encrypted_shared_preferences__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"contains", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#contains(java.lang.String)>
pub fn EncryptedSharedPreferences::contains(
  self : EncryptedSharedPreferences,
  key : String?,
) -> Bool {
  let args = m_encrypted_shared_preferences__contains.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_encrypted_shared_preferences__contains.invoke_bool(self.0, args)
  args.drop_locals()
  m_encrypted_shared_preferences__contains.release_args()
  value
}

///|
let m_encrypted_shared_preferences__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"create", b"(Landroid/content/Context;Ljava/lang/String;Landroidx/security/crypto/MasterKey;Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;Landroidx/security/crypto/EncryptedSharedPreferences$PrefValueEncryptionScheme;)Landroid/content/SharedPreferences;",
  true,
)

///|
/// Opens an instance of encrypted SharedPreferences
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#create(android.content.Context,%20java.lang.String,%20androidx.security.crypto.MasterKey,%20androidx.security.crypto.EncryptedSharedPreferences.PrefKeyEncryptionScheme,%20androidx.security.crypto.EncryptedSharedPreferences.PrefValueEncryptionScheme)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : IsMasterKey,
  T3 : IsEncryptedSharedPreferences_PrefKeyEncryptionScheme,
  T4 : IsEncryptedSharedPreferences_PrefValueEncryptionScheme,
] EncryptedSharedPreferences::create(
  context : T0,
  file_name : String,
  master_key : T2,
  pref_key_encryption_scheme : T3,
  pref_value_encryption_scheme : T4,
) -> @AndroidContent.SharedPreferences? raise @JniRuntime.JniError {
  let args = m_encrypted_shared_preferences__create.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, file_name)
  let held2 = master_key.as_master_key().as_jobject()
  args.set_obj(2, held2)
  let held3 = pref_key_encryption_scheme
    .as_encrypted_shared_preferences_pref_key_encryption_scheme()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = pref_value_encryption_scheme
    .as_encrypted_shared_preferences_pref_value_encryption_scheme()
    .as_jobject()
  args.set_obj(4, held4)
  let value = m_encrypted_shared_preferences__create.invoke_static_obj(args)
  args.drop_locals()
  m_encrypted_shared_preferences__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.SharedPreferences::from_jobject(obj))
  }
}

///|
let m_encrypted_shared_preferences__create_string_string_context_pref_key_encryption_scheme_pref_value_encryption_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"create", b"(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;Landroidx/security/crypto/EncryptedSharedPreferences$PrefValueEncryptionScheme;)Landroid/content/SharedPreferences;",
  true,
)

///|
/// Opens an instance of encrypted SharedPreferences
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#create(java.lang.String,%20java.lang.String,%20android.content.Context,%20androidx.security.crypto.EncryptedSharedPreferences.PrefKeyEncryptionScheme,%20androidx.security.crypto.EncryptedSharedPreferences.PrefValueEncryptionScheme)>
pub fn[
  T2 : @AndroidContent.IsContext,
  T3 : IsEncryptedSharedPreferences_PrefKeyEncryptionScheme,
  T4 : IsEncryptedSharedPreferences_PrefValueEncryptionScheme,
] EncryptedSharedPreferences::create_string_string_context_pref_key_encryption_scheme_pref_value_encryption_scheme(
  file_name : String,
  master_key_alias : String,
  context : T2,
  pref_key_encryption_scheme : T3,
  pref_value_encryption_scheme : T4,
) -> @AndroidContent.SharedPreferences? raise @JniRuntime.JniError {
  let args = m_encrypted_shared_preferences__create_string_string_context_pref_key_encryption_scheme_pref_value_encryption_scheme.borrow_args(
    5,
  )
  args.set_string(0, file_name)
  args.set_string(1, master_key_alias)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = pref_key_encryption_scheme
    .as_encrypted_shared_preferences_pref_key_encryption_scheme()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = pref_value_encryption_scheme
    .as_encrypted_shared_preferences_pref_value_encryption_scheme()
    .as_jobject()
  args.set_obj(4, held4)
  let value = m_encrypted_shared_preferences__create_string_string_context_pref_key_encryption_scheme_pref_value_encryption_scheme.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_encrypted_shared_preferences__create_string_string_context_pref_key_encryption_scheme_pref_value_encryption_scheme.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.SharedPreferences::from_jobject(obj))
  }
}

///|
let m_encrypted_shared_preferences__edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"edit", b"()Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#edit()>
pub fn EncryptedSharedPreferences::edit(
  self : EncryptedSharedPreferences,
) -> @AndroidContent.SharedPreferences_Editor {
  let value = m_encrypted_shared_preferences__edit.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.SharedPreferences_Editor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidContent.SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_encrypted_shared_preferences__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"getBoolean", b"(Ljava/lang/String;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#getBoolean(java.lang.String,%20boolean)>
pub fn EncryptedSharedPreferences::get_boolean(
  self : EncryptedSharedPreferences,
  key : String?,
  def_value : Bool,
) -> Bool {
  let args = m_encrypted_shared_preferences__get_boolean.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_bool(1, def_value)
  let value = m_encrypted_shared_preferences__get_boolean.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_encrypted_shared_preferences__get_boolean.release_args()
  value
}

///|
let m_encrypted_shared_preferences__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"getFloat", b"(Ljava/lang/String;F)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#getFloat(java.lang.String,%20float)>
pub fn EncryptedSharedPreferences::get_float(
  self : EncryptedSharedPreferences,
  key : String?,
  def_value : Float,
) -> Float {
  let args = m_encrypted_shared_preferences__get_float.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_f32(1, def_value)
  let value = m_encrypted_shared_preferences__get_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_encrypted_shared_preferences__get_float.release_args()
  value
}

///|
let m_encrypted_shared_preferences__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"getInt", b"(Ljava/lang/String;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#getInt(java.lang.String,%20int)>
pub fn EncryptedSharedPreferences::get_int(
  self : EncryptedSharedPreferences,
  key : String?,
  def_value : Int32,
) -> Int32 {
  let args = m_encrypted_shared_preferences__get_int.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_i32(1, def_value)
  let value = m_encrypted_shared_preferences__get_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_encrypted_shared_preferences__get_int.release_args()
  value
}

///|
let m_encrypted_shared_preferences__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"getLong", b"(Ljava/lang/String;J)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#getLong(java.lang.String,%20long)>
pub fn EncryptedSharedPreferences::get_long(
  self : EncryptedSharedPreferences,
  key : String?,
  def_value : Int64,
) -> Int64 {
  let args = m_encrypted_shared_preferences__get_long.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_i64(1, def_value)
  let value = m_encrypted_shared_preferences__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_encrypted_shared_preferences__get_long.release_args()
  value
}

///|
let m_encrypted_shared_preferences__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"getString", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#getString(java.lang.String,%20java.lang.String)>
pub fn EncryptedSharedPreferences::get_string(
  self : EncryptedSharedPreferences,
  key : String?,
  def_value : String?,
) -> String? {
  let args = m_encrypted_shared_preferences__get_string.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_string_opt(1, def_value)
  let value = m_encrypted_shared_preferences__get_string.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_encrypted_shared_preferences__get_string.release_args()
  value
}

///|
let m_encrypted_shared_preferences__get_string_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"getStringSet", b"(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#getStringSet(java.lang.String,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] EncryptedSharedPreferences::get_string_set(
  self : EncryptedSharedPreferences,
  key : String?,
  def_values : T?,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let args = m_encrypted_shared_preferences__get_string_set.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match def_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_set().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_encrypted_shared_preferences__get_string_set.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_encrypted_shared_preferences__get_string_set.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_encrypted_shared_preferences__register_on_shared_preference_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"registerOnSharedPreferenceChangeListener",
  b"(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#registerOnSharedPreferenceChangeListener(android.content.SharedPreferences.OnSharedPreferenceChangeListener)>
pub fn[T : @AndroidContent.IsSharedPreferences_OnSharedPreferenceChangeListener] EncryptedSharedPreferences::register_on_shared_preference_change_listener(
  self : EncryptedSharedPreferences,
  listener : T,
) -> Unit {
  m_encrypted_shared_preferences__register_on_shared_preference_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_shared_preferences_on_shared_preference_change_listener()
    .as_jobject(),
  )
}

///|
let m_encrypted_shared_preferences__unregister_on_shared_preference_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences", b"unregisterOnSharedPreferenceChangeListener",
  b"(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences#unregisterOnSharedPreferenceChangeListener(android.content.SharedPreferences.OnSharedPreferenceChangeListener)>
pub fn[T : @AndroidContent.IsSharedPreferences_OnSharedPreferenceChangeListener] EncryptedSharedPreferences::unregister_on_shared_preference_change_listener(
  self : EncryptedSharedPreferences,
  listener : T,
) -> Unit {
  m_encrypted_shared_preferences__unregister_on_shared_preference_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_shared_preferences_on_shared_preference_change_listener()
    .as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] EncryptedSharedPreferences::cast(
  obj : T,
) -> EncryptedSharedPreferences? {
  @JniRuntime.cast(obj.as_jobject())
}
