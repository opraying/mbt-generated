///|
/// A mapping from String keys to values of various types.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle>
/// java: android.os.BaseBundle
pub struct BaseBundle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseBundle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseBundle with fn from_jobject(obj) {
  BaseBundle(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseBundle with fn static_class_name() {
  Some(b"android/os/BaseBundle")
}

///|
pub impl Eq for BaseBundle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseBundle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseBundle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseBundle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseBundle with Eq::{equal, not_equal}

///|
pub extend BaseBundle with Hash::{hash_combine, hash}

///|
pub extend BaseBundle with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseBundle with fn to_repr(self) {
  @debug.Repr::opaque_("BaseBundle", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BaseBundle with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseBundle {
  fn as_base_bundle(Self) -> BaseBundle
}

///|
pub impl IsBaseBundle for BaseBundle with fn as_base_bundle(self) {
  self
}

///|
pub extend BaseBundle with IsBaseBundle::{as_base_bundle}

///|
pub impl @JavaLang.IsObject for BaseBundle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseBundle with @JavaLang.IsObject::{as_object}

///|
let m_base_bundle__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"clear", b"()V", false,
)

///|
/// Removes all elements from the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#clear()>
pub fn BaseBundle::clear(self : BaseBundle) -> Unit {
  m_base_bundle__clear.invoke_void_0(self.0)
}

///|
let m_base_bundle__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"containsKey", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true if the given key is contained in the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#containsKey(java.lang.String)>
pub fn BaseBundle::contains_key(self : BaseBundle, key : String) -> Bool {
  let args = m_base_bundle__contains_key.borrow_args(1)
  args.set_string(0, key)
  let value = m_base_bundle__contains_key.invoke_bool(self.0, args)
  args.drop_locals()
  m_base_bundle__contains_key.release_args()
  value
}

///|
let m_base_bundle__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"get", b"(Ljava/lang/String;)Ljava/lang/Object;", false,
)

///|
/// Returns the entry with the given key as an object.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#get(java.lang.String)>
pub fn BaseBundle::get(self : BaseBundle, key : String) -> @JavaLang.Object? {
  let args = m_base_bundle__get.borrow_args(1)
  args.set_string(0, key)
  let value = m_base_bundle__get.invoke_obj(self.0, args)
  args.drop_locals()
  m_base_bundle__get.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_base_bundle__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getBoolean", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns the value associated with the given key, or false if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBoolean(java.lang.String)>
pub fn BaseBundle::get_boolean(self : BaseBundle, key : String) -> Bool {
  let args = m_base_bundle__get_boolean.borrow_args(1)
  args.set_string(0, key)
  let value = m_base_bundle__get_boolean.invoke_bool(self.0, args)
  args.drop_locals()
  m_base_bundle__get_boolean.release_args()
  value
}

///|
let m_base_bundle__get_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getBooleanArray", b"(Ljava/lang/String;)[Z", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBooleanArray(java.lang.String)>
pub fn BaseBundle::get_boolean_array(
  self : BaseBundle,
  key : String?,
) -> @JniRuntime.JBooleanArray? {
  let args = m_base_bundle__get_boolean_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_base_bundle__get_boolean_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_base_bundle__get_boolean_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

///|
let m_base_bundle__get_boolean_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getBoolean", b"(Ljava/lang/String;Z)Z", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBoolean(java.lang.String,%20boolean)>
pub fn BaseBundle::get_boolean_bool(
  self : BaseBundle,
  key : String,
  default_value : Bool,
) -> Bool {
  let args = m_base_bundle__get_boolean_bool.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, default_value)
  let value = m_base_bundle__get_boolean_bool.invoke_bool(self.0, args)
  args.drop_locals()
  m_base_bundle__get_boolean_bool.release_args()
  value
}

///|
let m_base_bundle__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getDouble", b"(Ljava/lang/String;)D", false,
)

///|
/// Returns the value associated with the given key, or 0.0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDouble(java.lang.String)>
pub fn BaseBundle::get_double(self : BaseBundle, key : String) -> Double {
  let args = m_base_bundle__get_double.borrow_args(1)
  args.set_string(0, key)
  let value = m_base_bundle__get_double.invoke_f64(self.0, args)
  args.drop_locals()
  m_base_bundle__get_double.release_args()
  value
}

///|
let m_base_bundle__get_double_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getDoubleArray", b"(Ljava/lang/String;)[D", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDoubleArray(java.lang.String)>
pub fn BaseBundle::get_double_array(
  self : BaseBundle,
  key : String?,
) -> @JniRuntime.JDoubleArray? {
  let args = m_base_bundle__get_double_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_base_bundle__get_double_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_base_bundle__get_double_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JDoubleArray::from_jobject(obj))
  }
}

///|
let m_base_bundle__get_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getDouble", b"(Ljava/lang/String;D)D", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDouble(java.lang.String,%20double)>
pub fn BaseBundle::get_double_double(
  self : BaseBundle,
  key : String,
  default_value : Double,
) -> Double {
  let args = m_base_bundle__get_double_double.borrow_args(2)
  args.set_string(0, key)
  args.set_f64(1, default_value)
  let value = m_base_bundle__get_double_double.invoke_f64(self.0, args)
  args.drop_locals()
  m_base_bundle__get_double_double.release_args()
  value
}

///|
let m_base_bundle__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getInt", b"(Ljava/lang/String;)I", false,
)

///|
/// Returns the value associated with the given key, or 0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getInt(java.lang.String)>
pub fn BaseBundle::get_int(self : BaseBundle, key : String) -> Int32 {
  let args = m_base_bundle__get_int.borrow_args(1)
  args.set_string(0, key)
  let value = m_base_bundle__get_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_base_bundle__get_int.release_args()
  value
}

///|
let m_base_bundle__get_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getIntArray", b"(Ljava/lang/String;)[I", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getIntArray(java.lang.String)>
pub fn BaseBundle::get_int_array(
  self : BaseBundle,
  key : String?,
) -> @JniRuntime.JIntArray? {
  let args = m_base_bundle__get_int_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_base_bundle__get_int_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_base_bundle__get_int_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_base_bundle__get_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getInt", b"(Ljava/lang/String;I)I", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getInt(java.lang.String,%20int)>
pub fn BaseBundle::get_int_int(
  self : BaseBundle,
  key : String,
  default_value : Int32,
) -> Int32 {
  let args = m_base_bundle__get_int_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, default_value)
  let value = m_base_bundle__get_int_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_base_bundle__get_int_int.release_args()
  value
}

///|
let m_base_bundle__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getLong", b"(Ljava/lang/String;)J", false,
)

///|
/// Returns the value associated with the given key, or 0L if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLong(java.lang.String)>
pub fn BaseBundle::get_long(self : BaseBundle, key : String) -> Int64 {
  let args = m_base_bundle__get_long.borrow_args(1)
  args.set_string(0, key)
  let value = m_base_bundle__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_base_bundle__get_long.release_args()
  value
}

///|
let m_base_bundle__get_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getLongArray", b"(Ljava/lang/String;)[J", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLongArray(java.lang.String)>
pub fn BaseBundle::get_long_array(
  self : BaseBundle,
  key : String?,
) -> @JniRuntime.JLongArray? {
  let args = m_base_bundle__get_long_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_base_bundle__get_long_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_base_bundle__get_long_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
let m_base_bundle__get_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getLong", b"(Ljava/lang/String;J)J", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLong(java.lang.String,%20long)>
pub fn BaseBundle::get_long_long(
  self : BaseBundle,
  key : String,
  default_value : Int64,
) -> Int64 {
  let args = m_base_bundle__get_long_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, default_value)
  let value = m_base_bundle__get_long_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_base_bundle__get_long_long.release_args()
  value
}

///|
let m_base_bundle__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getString(java.lang.String)>
pub fn BaseBundle::get_string(self : BaseBundle, key : String?) -> String? {
  let args = m_base_bundle__get_string.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_base_bundle__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_base_bundle__get_string.release_args()
  value
}

///|
let m_base_bundle__get_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getStringArray", b"(Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getStringArray(java.lang.String)>
pub fn BaseBundle::get_string_array(
  self : BaseBundle,
  key : String?,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_base_bundle__get_string_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_base_bundle__get_string_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_base_bundle__get_string_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_base_bundle__get_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"getString", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key or if a null value is explicitly associated with the given
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getString(java.lang.String,%20java.lang.String)>
pub fn BaseBundle::get_string_string(
  self : BaseBundle,
  key : String?,
  default_value : String,
) -> String? {
  let args = m_base_bundle__get_string_string.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_string(1, default_value)
  let value = m_base_bundle__get_string_string.invoke_string(self.0, args)
  args.drop_locals()
  m_base_bundle__get_string_string.release_args()
  value
}

///|
let m_base_bundle__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"isEmpty", b"()Z", false,
)

///|
/// Returns true if the mapping of this Bundle is empty, false otherwise.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#isEmpty()>
pub fn BaseBundle::is_empty(self : BaseBundle) -> Bool {
  let value = m_base_bundle__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_base_bundle__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a Set containing the Strings used as keys in this Bundle.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#keySet()>
pub fn BaseBundle::key_set(
  self : BaseBundle,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_base_bundle__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_base_bundle__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putAll", b"(Landroid/os/PersistableBundle;)V", false,
)

///|
/// Inserts all mappings from the given PersistableBundle into this BaseBundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putAll(android.os.PersistableBundle)>
pub fn[T : IsPersistableBundle] BaseBundle::put_all(
  self : BaseBundle,
  bundle : T,
) -> Unit {
  m_base_bundle__put_all.invoke_void_obj(
    self.0,
    bundle.as_persistable_bundle().as_jobject(),
  )
}

///|
let m_base_bundle__put_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putBoolean", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Inserts a Boolean value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putBoolean(java.lang.String,%20boolean)>
pub fn BaseBundle::put_boolean(
  self : BaseBundle,
  key : String?,
  value : Bool,
) -> Unit {
  let args = m_base_bundle__put_boolean.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_bool(1, value)
  m_base_bundle__put_boolean.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_boolean.release_args()
}

///|
let m_base_bundle__put_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putBooleanArray", b"(Ljava/lang/String;[Z)V", false,
)

///|
/// Inserts a boolean array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putBooleanArray(java.lang.String,%20boolean[])>
pub fn BaseBundle::put_boolean_array(
  self : BaseBundle,
  key : String?,
  value : @JniRuntime.JBooleanArray?,
) -> Unit {
  let args = m_base_bundle__put_boolean_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_base_bundle__put_boolean_array.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_boolean_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_base_bundle__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putDouble", b"(Ljava/lang/String;D)V", false,
)

///|
/// Inserts a double value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putDouble(java.lang.String,%20double)>
pub fn BaseBundle::put_double(
  self : BaseBundle,
  key : String?,
  value : Double,
) -> Unit {
  let args = m_base_bundle__put_double.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_f64(1, value)
  m_base_bundle__put_double.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_double.release_args()
}

///|
let m_base_bundle__put_double_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putDoubleArray", b"(Ljava/lang/String;[D)V", false,
)

///|
/// Inserts a double array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putDoubleArray(java.lang.String,%20double[])>
pub fn BaseBundle::put_double_array(
  self : BaseBundle,
  key : String?,
  value : @JniRuntime.JDoubleArray?,
) -> Unit {
  let args = m_base_bundle__put_double_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_base_bundle__put_double_array.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_double_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_base_bundle__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putInt", b"(Ljava/lang/String;I)V", false,
)

///|
/// Inserts an int value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putInt(java.lang.String,%20int)>
pub fn BaseBundle::put_int(
  self : BaseBundle,
  key : String?,
  value : Int32,
) -> Unit {
  let args = m_base_bundle__put_int.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_i32(1, value)
  m_base_bundle__put_int.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_int.release_args()
}

///|
let m_base_bundle__put_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putIntArray", b"(Ljava/lang/String;[I)V", false,
)

///|
/// Inserts an int array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putIntArray(java.lang.String,%20int[])>
pub fn BaseBundle::put_int_array(
  self : BaseBundle,
  key : String?,
  value : @JniRuntime.JIntArray?,
) -> Unit {
  let args = m_base_bundle__put_int_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_base_bundle__put_int_array.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_int_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_base_bundle__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putLong", b"(Ljava/lang/String;J)V", false,
)

///|
/// Inserts a long value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putLong(java.lang.String,%20long)>
pub fn BaseBundle::put_long(
  self : BaseBundle,
  key : String?,
  value : Int64,
) -> Unit {
  let args = m_base_bundle__put_long.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_i64(1, value)
  m_base_bundle__put_long.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_long.release_args()
}

///|
let m_base_bundle__put_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putLongArray", b"(Ljava/lang/String;[J)V", false,
)

///|
/// Inserts a long array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putLongArray(java.lang.String,%20long[])>
pub fn BaseBundle::put_long_array(
  self : BaseBundle,
  key : String?,
  value : @JniRuntime.JLongArray?,
) -> Unit {
  let args = m_base_bundle__put_long_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_base_bundle__put_long_array.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_long_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_base_bundle__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putString", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Inserts a String value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putString(java.lang.String,%20java.lang.String)>
pub fn BaseBundle::put_string(
  self : BaseBundle,
  key : String?,
  value : String?,
) -> Unit {
  let args = m_base_bundle__put_string.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_string_opt(1, value)
  m_base_bundle__put_string.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_string.release_args()
}

///|
let m_base_bundle__put_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"putStringArray", b"(Ljava/lang/String;[Ljava/lang/String;)V",
  false,
)

///|
/// Inserts a String array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putStringArray(java.lang.String,%20java.lang.String[])>
pub fn BaseBundle::put_string_array(
  self : BaseBundle,
  key : String?,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let args = m_base_bundle__put_string_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_base_bundle__put_string_array.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__put_string_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_base_bundle__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"remove", b"(Ljava/lang/String;)V", false,
)

///|
/// Removes any entry with the given key from the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#remove(java.lang.String)>
pub fn BaseBundle::remove(self : BaseBundle, key : String) -> Unit {
  let args = m_base_bundle__remove.borrow_args(1)
  args.set_string(0, key)
  m_base_bundle__remove.invoke_void(self.0, args)
  args.drop_locals()
  m_base_bundle__remove.release_args()
}

///|
let m_base_bundle__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BaseBundle", b"size", b"()I", false,
)

///|
/// Returns the number of mappings contained in this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#size()>
pub fn BaseBundle::size(self : BaseBundle) -> Int32 {
  let value = m_base_bundle__size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseBundle::cast(obj : T) -> BaseBundle? {
  @JniRuntime.cast(obj.as_jobject())
}
