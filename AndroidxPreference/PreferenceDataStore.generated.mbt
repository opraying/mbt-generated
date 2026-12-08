///|
/// A data store interface to be implemented and provided to the `Preference` framework.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore>
/// java: androidx.preference.PreferenceDataStore
pub struct PreferenceDataStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceDataStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceDataStore with fn from_jobject(
  obj,
) {
  PreferenceDataStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceDataStore with fn static_class_name() {
  Some(b"androidx/preference/PreferenceDataStore")
}

///|
pub impl Eq for PreferenceDataStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceDataStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceDataStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceDataStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceDataStore with Eq::{equal, not_equal}

///|
pub extend PreferenceDataStore with Hash::{hash_combine, hash}

///|
pub extend PreferenceDataStore with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceDataStore with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceDataStore",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceDataStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceDataStore {
  fn as_preference_data_store(Self) -> PreferenceDataStore
}

///|
pub impl IsPreferenceDataStore for PreferenceDataStore with fn as_preference_data_store(
  self,
) {
  self
}

///|
pub extend PreferenceDataStore with IsPreferenceDataStore::{
  as_preference_data_store,
}

///|
pub impl @JavaLang.IsObject for PreferenceDataStore with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceDataStore with @JavaLang.IsObject::{as_object}

///|
let m_preference_data_store__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"getBoolean", b"(Ljava/lang/String;Z)Z",
  false,
)

///|
/// Retrieves a `Boolean` value from the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#getBoolean(java.lang.String,%20boolean)>
pub fn PreferenceDataStore::get_boolean(
  self : PreferenceDataStore,
  key : String,
  def_value : Bool,
) -> Bool {
  let args = m_preference_data_store__get_boolean.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, def_value)
  let value = m_preference_data_store__get_boolean.invoke_bool(self.0, args)
  args.drop_locals()
  m_preference_data_store__get_boolean.release_args()
  value
}

///|
let m_preference_data_store__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"getFloat", b"(Ljava/lang/String;F)F",
  false,
)

///|
/// Retrieves a `Float` value from the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#getFloat(java.lang.String,%20float)>
pub fn PreferenceDataStore::get_float(
  self : PreferenceDataStore,
  key : String,
  def_value : Float,
) -> Float {
  let args = m_preference_data_store__get_float.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, def_value)
  let value = m_preference_data_store__get_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_preference_data_store__get_float.release_args()
  value
}

///|
let m_preference_data_store__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"getInt", b"(Ljava/lang/String;I)I",
  false,
)

///|
/// Retrieves an `Integer` value from the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#getInt(java.lang.String,%20int)>
pub fn PreferenceDataStore::get_int(
  self : PreferenceDataStore,
  key : String,
  def_value : Int32,
) -> Int32 {
  let args = m_preference_data_store__get_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, def_value)
  let value = m_preference_data_store__get_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_preference_data_store__get_int.release_args()
  value
}

///|
let m_preference_data_store__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"getLong", b"(Ljava/lang/String;J)J",
  false,
)

///|
/// Retrieves a `Long` value from the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#getLong(java.lang.String,%20long)>
pub fn PreferenceDataStore::get_long(
  self : PreferenceDataStore,
  key : String,
  def_value : Int64,
) -> Int64 {
  let args = m_preference_data_store__get_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, def_value)
  let value = m_preference_data_store__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_preference_data_store__get_long.release_args()
  value
}

///|
let m_preference_data_store__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"getString", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Retrieves a `String` value from the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#getString(java.lang.String,%20java.lang.String)>
pub fn PreferenceDataStore::get_string(
  self : PreferenceDataStore,
  key : String,
  def_value : String?,
) -> String? {
  let args = m_preference_data_store__get_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, def_value)
  let value = m_preference_data_store__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_preference_data_store__get_string.release_args()
  value
}

///|
let m_preference_data_store__get_string_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"getStringSet", b"(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;",
  false,
)

///|
/// Retrieves a set of Strings from the data store.
/// signature: (Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#getStringSet(java.lang.String,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceDataStore::get_string_set(
  self : PreferenceDataStore,
  key : String,
  def_values : T?,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let args = m_preference_data_store__get_string_set.borrow_args(2)
  args.set_string(0, key)
  let held1 = match def_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_set().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_preference_data_store__get_string_set.invoke_obj(self.0, args)
  args.drop_locals()
  m_preference_data_store__get_string_set.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_preference_data_store__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#PreferenceDataStore()>
pub fn PreferenceDataStore::new() -> PreferenceDataStore {
  let made = m_preference_data_store__new.invoke_new_0()
  match made {
    Some(obj) => PreferenceDataStore::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceDataStore::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_data_store__put_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"putBoolean", b"(Ljava/lang/String;Z)V",
  false,
)

///|
/// Sets a `Boolean` value to the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#putBoolean(java.lang.String,%20boolean)>
pub fn PreferenceDataStore::put_boolean(
  self : PreferenceDataStore,
  key : String,
  value : Bool,
) -> Unit {
  let args = m_preference_data_store__put_boolean.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, value)
  m_preference_data_store__put_boolean.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_data_store__put_boolean.release_args()
}

///|
let m_preference_data_store__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"putFloat", b"(Ljava/lang/String;F)V",
  false,
)

///|
/// Sets a `Float` value to the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#putFloat(java.lang.String,%20float)>
pub fn PreferenceDataStore::put_float(
  self : PreferenceDataStore,
  key : String,
  value : Float,
) -> Unit {
  let args = m_preference_data_store__put_float.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, value)
  m_preference_data_store__put_float.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_data_store__put_float.release_args()
}

///|
let m_preference_data_store__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"putInt", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Sets an `Integer` value to the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#putInt(java.lang.String,%20int)>
pub fn PreferenceDataStore::put_int(
  self : PreferenceDataStore,
  key : String,
  value : Int32,
) -> Unit {
  let args = m_preference_data_store__put_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, value)
  m_preference_data_store__put_int.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_data_store__put_int.release_args()
}

///|
let m_preference_data_store__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"putLong", b"(Ljava/lang/String;J)V",
  false,
)

///|
/// Sets a `Long` value to the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#putLong(java.lang.String,%20long)>
pub fn PreferenceDataStore::put_long(
  self : PreferenceDataStore,
  key : String,
  value : Int64,
) -> Unit {
  let args = m_preference_data_store__put_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, value)
  m_preference_data_store__put_long.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_data_store__put_long.release_args()
}

///|
let m_preference_data_store__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"putString", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Sets a `String` value to the data store.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#putString(java.lang.String,%20java.lang.String)>
pub fn PreferenceDataStore::put_string(
  self : PreferenceDataStore,
  key : String,
  value : String?,
) -> Unit {
  let args = m_preference_data_store__put_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, value)
  m_preference_data_store__put_string.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_data_store__put_string.release_args()
}

///|
let m_preference_data_store__put_string_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDataStore", b"putStringSet", b"(Ljava/lang/String;Ljava/util/Set;)V",
  false,
)

///|
/// Sets a set of `String`s to the data store.
/// signature: (Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDataStore#putStringSet(java.lang.String,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceDataStore::put_string_set(
  self : PreferenceDataStore,
  key : String,
  values : T?,
) -> Unit {
  let args = m_preference_data_store__put_string_set.borrow_args(2)
  args.set_string(0, key)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_set().as_jobject()
  }
  args.set_obj(1, held1)
  m_preference_data_store__put_string_set.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_data_store__put_string_set.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceDataStore::cast(
  obj : T,
) -> PreferenceDataStore? {
  @JniRuntime.cast(obj.as_jobject())
}
