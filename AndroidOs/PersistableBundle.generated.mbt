///|
/// A mapping from String keys to values of various types.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle>
/// java: android.os.PersistableBundle
pub struct PersistableBundle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PersistableBundle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PersistableBundle with fn from_jobject(obj) {
  PersistableBundle(obj)
}

///|
pub impl @JniRuntime.JavaObject for PersistableBundle with fn static_class_name() {
  Some(b"android/os/PersistableBundle")
}

///|
pub impl Eq for PersistableBundle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PersistableBundle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PersistableBundle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PersistableBundle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PersistableBundle with Eq::{equal, not_equal}

///|
pub extend PersistableBundle with Hash::{hash_combine, hash}

///|
pub extend PersistableBundle with Show::{output, to_string}

///|
pub impl @debug.Debug for PersistableBundle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PersistableBundle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PersistableBundle with @debug.Debug::{to_repr}

///|
pub(open) trait IsPersistableBundle {
  fn as_persistable_bundle(Self) -> PersistableBundle
}

///|
pub impl IsPersistableBundle for PersistableBundle with fn as_persistable_bundle(
  self,
) {
  self
}

///|
pub extend PersistableBundle with IsPersistableBundle::{as_persistable_bundle}

///|
pub impl IsBaseBundle for PersistableBundle with fn as_base_bundle(self) {
  BaseBundle::from_jobject(self.0)
}

///|
pub extend PersistableBundle with IsBaseBundle::{as_base_bundle}

///|
pub impl IsParcelable for PersistableBundle with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend PersistableBundle with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsCloneable for PersistableBundle with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend PersistableBundle with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for PersistableBundle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PersistableBundle with @JavaLang.IsObject::{as_object}

///|
let f_persistable_bundle__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/PersistableBundle", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/PersistableBundle;>;
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#CREATOR>
pub fn PersistableBundle::get_creator() -> Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_persistable_bundle__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_persistable_bundle__empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/PersistableBundle", b"EMPTY", b"Landroid/os/PersistableBundle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#EMPTY>
pub fn PersistableBundle::get_empty() -> PersistableBundle? {
  match f_persistable_bundle__empty.get_static_obj() {
    None => None
    Some(obj) => Some(PersistableBundle::from_jobject(obj))
  }
}

///|
let m_persistable_bundle__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Clones the current PersistableBundle.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#clone()>
pub fn PersistableBundle::clone(self : PersistableBundle) -> @JavaLang.Object? {
  let value = m_persistable_bundle__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_persistable_bundle__deep_copy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"deepCopy", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Make a deep copy of the given bundle.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#deepCopy()>
pub fn PersistableBundle::deep_copy(
  self : PersistableBundle,
) -> PersistableBundle? {
  let value = m_persistable_bundle__deep_copy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PersistableBundle::from_jobject(obj))
  }
}

///|
let m_persistable_bundle__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"describeContents", b"()I", false,
)

///|
/// Report the nature of this Parcelable's contents
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#describeContents()>
pub fn PersistableBundle::describe_contents(self : PersistableBundle) -> Int32 {
  let value = m_persistable_bundle__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_persistable_bundle__get_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"getPersistableBundle", b"(Ljava/lang/String;)Landroid/os/PersistableBundle;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#getPersistableBundle(java.lang.String)>
pub fn PersistableBundle::get_persistable_bundle(
  self : PersistableBundle,
  key : String?,
) -> PersistableBundle? {
  let args = m_persistable_bundle__get_persistable_bundle.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_persistable_bundle__get_persistable_bundle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_persistable_bundle__get_persistable_bundle.release_args()
  match value {
    None => None
    Some(obj) => Some(PersistableBundle::from_jobject(obj))
  }
}

///|
let m_persistable_bundle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"<init>", b"()V", false,
)

///|
/// Constructs a new, empty PersistableBundle.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#PersistableBundle()>
pub fn PersistableBundle::new() -> PersistableBundle {
  let made = m_persistable_bundle__new.invoke_new_0()
  match made {
    Some(obj) => PersistableBundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_persistable_bundle__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new, empty PersistableBundle sized to hold the given number of elements.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#PersistableBundle(int)>
pub fn PersistableBundle::new_int(capacity : Int32) -> PersistableBundle {
  let made = m_persistable_bundle__new_int.invoke_new_i32(capacity)
  match made {
    Some(obj) => PersistableBundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_persistable_bundle__new_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"<init>", b"(Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Constructs a PersistableBundle containing a copy of the mappings from the given PersistableBundle.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#PersistableBundle(android.os.PersistableBundle)>
pub fn[T : IsPersistableBundle] PersistableBundle::new_persistable_bundle(
  b : T,
) -> PersistableBundle {
  let made = m_persistable_bundle__new_persistable_bundle.invoke_new_obj(
    b.as_persistable_bundle().as_jobject(),
  )
  match made {
    Some(obj) => PersistableBundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_persistable_bundle__put_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"putPersistableBundle", b"(Ljava/lang/String;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Inserts a PersistableBundle value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#putPersistableBundle(java.lang.String,%20android.os.PersistableBundle)>
pub fn[T : IsPersistableBundle] PersistableBundle::put_persistable_bundle(
  self : PersistableBundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_persistable_bundle__put_persistable_bundle.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_persistable_bundle__put_persistable_bundle.invoke_void(self.0, args)
  args.drop_locals()
  m_persistable_bundle__put_persistable_bundle.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_persistable_bundle__read_from_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"readFromStream", b"(Ljava/io/InputStream;)Landroid/os/PersistableBundle;",
  true,
)

///|
/// Reads a `PersistableBundle` from an `InputStream`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#readFromStream(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] PersistableBundle::read_from_stream(
  input_stream : T,
) -> PersistableBundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_persistable_bundle__read_from_stream.invoke_static_obj_obj(
    input_stream.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PersistableBundle::from_jobject(obj)
  }
}

///|
pub fn PersistableBundle::read_from_stream_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_persistable_bundle__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the `PersistableBundle` that may be suitable for debugging.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#toString()>
pub fn PersistableBundle::to_string_(self : PersistableBundle) -> String? {
  let value = m_persistable_bundle__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_persistable_bundle__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Writes the PersistableBundle contents to a Parcel, typically in order for it to be passed through an IBinder connection.
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] PersistableBundle::write_to_parcel(
  self : PersistableBundle,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_persistable_bundle__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
let m_persistable_bundle__write_to_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PersistableBundle", b"writeToStream", b"(Ljava/io/OutputStream;)V",
  false,
)

///|
/// Writes the content of the `PersistableBundle` to a `OutputStream`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PersistableBundle#writeToStream(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] PersistableBundle::write_to_stream(
  self : PersistableBundle,
  output_stream : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_persistable_bundle__write_to_stream.invoke_void_obj(
    self.0,
    output_stream.as_output_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn PersistableBundle::write_to_stream_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] PersistableBundle::cast(
  obj : T,
) -> PersistableBundle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the number of mappings contained in this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#size()>
pub fn PersistableBundle::size(self : PersistableBundle) -> Int32 {
  self.as_base_bundle().size()
}

///|
/// Returns true if the mapping of this Bundle is empty, false otherwise.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#isEmpty()>
pub fn PersistableBundle::is_empty(self : PersistableBundle) -> Bool {
  self.as_base_bundle().is_empty()
}

///|
/// Removes all elements from the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#clear()>
pub fn PersistableBundle::clear(self : PersistableBundle) -> Unit {
  self.as_base_bundle().clear()
}

///|
/// Returns true if the given key is contained in the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#containsKey(java.lang.String)>
pub fn PersistableBundle::contains_key(
  self : PersistableBundle,
  key : String,
) -> Bool {
  self.as_base_bundle().contains_key(key)
}

///|
/// Returns the entry with the given key as an object.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#get(java.lang.String)>
pub fn PersistableBundle::get(
  self : PersistableBundle,
  key : String,
) -> @JavaLang.Object? {
  self.as_base_bundle().get(key)
}

///|
/// Removes any entry with the given key from the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#remove(java.lang.String)>
pub fn PersistableBundle::remove(
  self : PersistableBundle,
  key : String,
) -> Unit {
  self.as_base_bundle().remove(key)
}

///|
/// Inserts all mappings from the given PersistableBundle into this BaseBundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putAll(android.os.PersistableBundle)>
pub fn[T : IsPersistableBundle] PersistableBundle::put_all(
  self : PersistableBundle,
  bundle : T,
) -> Unit {
  self.as_base_bundle().put_all(bundle)
}

///|
/// Returns a Set containing the Strings used as keys in this Bundle.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#keySet()>
pub fn PersistableBundle::key_set(
  self : PersistableBundle,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_base_bundle().key_set()
}

///|
/// Inserts a Boolean value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putBoolean(java.lang.String,%20boolean)>
pub fn PersistableBundle::put_boolean(
  self : PersistableBundle,
  key : String?,
  value : Bool,
) -> Unit {
  self.as_base_bundle().put_boolean(key, value)
}

///|
/// Inserts an int value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putInt(java.lang.String,%20int)>
pub fn PersistableBundle::put_int(
  self : PersistableBundle,
  key : String?,
  value : Int32,
) -> Unit {
  self.as_base_bundle().put_int(key, value)
}

///|
/// Inserts a long value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putLong(java.lang.String,%20long)>
pub fn PersistableBundle::put_long(
  self : PersistableBundle,
  key : String?,
  value : Int64,
) -> Unit {
  self.as_base_bundle().put_long(key, value)
}

///|
/// Inserts a double value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putDouble(java.lang.String,%20double)>
pub fn PersistableBundle::put_double(
  self : PersistableBundle,
  key : String?,
  value : Double,
) -> Unit {
  self.as_base_bundle().put_double(key, value)
}

///|
/// Inserts a String value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putString(java.lang.String,%20java.lang.String)>
pub fn PersistableBundle::put_string(
  self : PersistableBundle,
  key : String?,
  value : String?,
) -> Unit {
  self.as_base_bundle().put_string(key, value)
}

///|
/// Inserts a boolean array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putBooleanArray(java.lang.String,%20boolean[])>
pub fn PersistableBundle::put_boolean_array(
  self : PersistableBundle,
  key : String?,
  value : @JniRuntime.JBooleanArray?,
) -> Unit {
  self.as_base_bundle().put_boolean_array(key, value)
}

///|
/// Inserts an int array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putIntArray(java.lang.String,%20int[])>
pub fn PersistableBundle::put_int_array(
  self : PersistableBundle,
  key : String?,
  value : @JniRuntime.JIntArray?,
) -> Unit {
  self.as_base_bundle().put_int_array(key, value)
}

///|
/// Inserts a long array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putLongArray(java.lang.String,%20long[])>
pub fn PersistableBundle::put_long_array(
  self : PersistableBundle,
  key : String?,
  value : @JniRuntime.JLongArray?,
) -> Unit {
  self.as_base_bundle().put_long_array(key, value)
}

///|
/// Inserts a double array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putDoubleArray(java.lang.String,%20double[])>
pub fn PersistableBundle::put_double_array(
  self : PersistableBundle,
  key : String?,
  value : @JniRuntime.JDoubleArray?,
) -> Unit {
  self.as_base_bundle().put_double_array(key, value)
}

///|
/// Inserts a String array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putStringArray(java.lang.String,%20java.lang.String[])>
pub fn PersistableBundle::put_string_array(
  self : PersistableBundle,
  key : String?,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_base_bundle().put_string_array(key, value)
}

///|
/// Returns the value associated with the given key, or false if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBoolean(java.lang.String)>
pub fn PersistableBundle::get_boolean(
  self : PersistableBundle,
  key : String,
) -> Bool {
  self.as_base_bundle().get_boolean(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBoolean(java.lang.String,%20boolean)>
pub fn PersistableBundle::get_boolean_bool(
  self : PersistableBundle,
  key : String,
  default_value : Bool,
) -> Bool {
  self.as_base_bundle().get_boolean_bool(key, default_value)
}

///|
/// Returns the value associated with the given key, or 0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getInt(java.lang.String)>
pub fn PersistableBundle::get_int(
  self : PersistableBundle,
  key : String,
) -> Int32 {
  self.as_base_bundle().get_int(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getInt(java.lang.String,%20int)>
pub fn PersistableBundle::get_int_int(
  self : PersistableBundle,
  key : String,
  default_value : Int32,
) -> Int32 {
  self.as_base_bundle().get_int_int(key, default_value)
}

///|
/// Returns the value associated with the given key, or 0L if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLong(java.lang.String)>
pub fn PersistableBundle::get_long(
  self : PersistableBundle,
  key : String,
) -> Int64 {
  self.as_base_bundle().get_long(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLong(java.lang.String,%20long)>
pub fn PersistableBundle::get_long_long(
  self : PersistableBundle,
  key : String,
  default_value : Int64,
) -> Int64 {
  self.as_base_bundle().get_long_long(key, default_value)
}

///|
/// Returns the value associated with the given key, or 0.0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDouble(java.lang.String)>
pub fn PersistableBundle::get_double(
  self : PersistableBundle,
  key : String,
) -> Double {
  self.as_base_bundle().get_double(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDouble(java.lang.String,%20double)>
pub fn PersistableBundle::get_double_double(
  self : PersistableBundle,
  key : String,
  default_value : Double,
) -> Double {
  self.as_base_bundle().get_double_double(key, default_value)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getString(java.lang.String)>
pub fn PersistableBundle::get_string(
  self : PersistableBundle,
  key : String?,
) -> String? {
  self.as_base_bundle().get_string(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key or if a null value is explicitly associated with the given
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getString(java.lang.String,%20java.lang.String)>
pub fn PersistableBundle::get_string_string(
  self : PersistableBundle,
  key : String?,
  default_value : String,
) -> String? {
  self.as_base_bundle().get_string_string(key, default_value)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBooleanArray(java.lang.String)>
pub fn PersistableBundle::get_boolean_array(
  self : PersistableBundle,
  key : String?,
) -> @JniRuntime.JBooleanArray? {
  self.as_base_bundle().get_boolean_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getIntArray(java.lang.String)>
pub fn PersistableBundle::get_int_array(
  self : PersistableBundle,
  key : String?,
) -> @JniRuntime.JIntArray? {
  self.as_base_bundle().get_int_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLongArray(java.lang.String)>
pub fn PersistableBundle::get_long_array(
  self : PersistableBundle,
  key : String?,
) -> @JniRuntime.JLongArray? {
  self.as_base_bundle().get_long_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDoubleArray(java.lang.String)>
pub fn PersistableBundle::get_double_array(
  self : PersistableBundle,
  key : String?,
) -> @JniRuntime.JDoubleArray? {
  self.as_base_bundle().get_double_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getStringArray(java.lang.String)>
pub fn PersistableBundle::get_string_array(
  self : PersistableBundle,
  key : String?,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_base_bundle().get_string_array(key)
}
