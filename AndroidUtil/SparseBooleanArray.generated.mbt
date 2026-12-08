///|
/// SparseBooleanArrays map integers to booleans.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray>
/// java: android.util.SparseBooleanArray
pub struct SparseBooleanArray(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SparseBooleanArray with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SparseBooleanArray with fn from_jobject(obj) {
  SparseBooleanArray(obj)
}

///|
pub impl @JniRuntime.JavaObject for SparseBooleanArray with fn static_class_name() {
  Some(b"android/util/SparseBooleanArray")
}

///|
pub impl Eq for SparseBooleanArray with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SparseBooleanArray with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SparseBooleanArray with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SparseBooleanArray with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SparseBooleanArray with Eq::{equal, not_equal}

///|
pub extend SparseBooleanArray with Hash::{hash_combine, hash}

///|
pub extend SparseBooleanArray with Show::{output, to_string}

///|
pub impl @debug.Debug for SparseBooleanArray with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SparseBooleanArray",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SparseBooleanArray with @debug.Debug::{to_repr}

///|
pub(open) trait IsSparseBooleanArray {
  fn as_sparse_boolean_array(Self) -> SparseBooleanArray
}

///|
pub impl IsSparseBooleanArray for SparseBooleanArray with fn as_sparse_boolean_array(
  self,
) {
  self
}

///|
pub extend SparseBooleanArray with IsSparseBooleanArray::{
  as_sparse_boolean_array,
}

///|
pub impl @JavaLang.IsCloneable for SparseBooleanArray with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend SparseBooleanArray with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for SparseBooleanArray with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SparseBooleanArray with @JavaLang.IsObject::{as_object}

///|
let m_sparse_boolean_array__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"append", b"(IZ)V", false,
)

///|
/// Puts a key/value pair into the array, optimizing for the case where the key is greater than all existing keys in the array.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#append(int,%20boolean)>
pub fn SparseBooleanArray::append(
  self : SparseBooleanArray,
  key : Int32,
  value : Bool,
) -> Unit {
  let args = m_sparse_boolean_array__append.borrow_args(2)
  args.set_i32(0, key)
  args.set_bool(1, value)
  m_sparse_boolean_array__append.invoke_void(self.0, args)
  m_sparse_boolean_array__append.release_args()
}

///|
let m_sparse_boolean_array__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"clear", b"()V", false,
)

///|
/// Removes all key-value mappings from this SparseBooleanArray.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#clear()>
pub fn SparseBooleanArray::clear(self : SparseBooleanArray) -> Unit {
  m_sparse_boolean_array__clear.invoke_void_0(self.0)
}

///|
let m_sparse_boolean_array__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"clone", b"()Landroid/util/SparseBooleanArray;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#clone()>
pub fn SparseBooleanArray::clone(
  self : SparseBooleanArray,
) -> SparseBooleanArray? {
  let value = m_sparse_boolean_array__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SparseBooleanArray::from_jobject(obj))
  }
}

///|
let m_sparse_boolean_array__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"delete", b"(I)V", false,
)

///|
/// Removes the mapping from the specified key, if there was any.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#delete(int)>
pub fn SparseBooleanArray::delete(
  self : SparseBooleanArray,
  key : Int32,
) -> Unit {
  m_sparse_boolean_array__delete.invoke_void_i32(self.0, key)
}

///|
let m_sparse_boolean_array__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SparseBooleanArray::equals(
  self : SparseBooleanArray,
  that : T?,
) -> Bool {
  let held0 = match that {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_sparse_boolean_array__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_sparse_boolean_array__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"get", b"(I)Z", false,
)

///|
/// Gets the boolean mapped from the specified key, or false if no such mapping has been made.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#get(int)>
pub fn SparseBooleanArray::get(self : SparseBooleanArray, key : Int32) -> Bool {
  let value = m_sparse_boolean_array__get.invoke_bool_i32(self.0, key)
  value
}

///|
let m_sparse_boolean_array__get_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"get", b"(IZ)Z", false,
)

///|
/// Gets the boolean mapped from the specified key, or the specified value if no such mapping has been made.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#get(int,%20boolean)>
pub fn SparseBooleanArray::get_bool(
  self : SparseBooleanArray,
  key : Int32,
  value_if_key_not_found : Bool,
) -> Bool {
  let args = m_sparse_boolean_array__get_bool.borrow_args(2)
  args.set_i32(0, key)
  args.set_bool(1, value_if_key_not_found)
  let value = m_sparse_boolean_array__get_bool.invoke_bool(self.0, args)
  m_sparse_boolean_array__get_bool.release_args()
  value
}

///|
let m_sparse_boolean_array__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#hashCode()>
pub fn SparseBooleanArray::hash_code(self : SparseBooleanArray) -> Int32 {
  let value = m_sparse_boolean_array__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_sparse_boolean_array__index_of_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"indexOfKey", b"(I)I", false,
)

///|
/// Returns the index for which `#keyAt` would return the specified key, or a negative number if the specified key is not mapped.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#indexOfKey(int)>
pub fn SparseBooleanArray::index_of_key(
  self : SparseBooleanArray,
  key : Int32,
) -> Int32 {
  let value = m_sparse_boolean_array__index_of_key.invoke_i32_i32(self.0, key)
  value
}

///|
let m_sparse_boolean_array__index_of_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"indexOfValue", b"(Z)I", false,
)

///|
/// Returns an index for which `#valueAt` would return the specified key, or a negative number if no keys map to the specified value.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#indexOfValue(boolean)>
pub fn SparseBooleanArray::index_of_value(
  self : SparseBooleanArray,
  value : Bool,
) -> Int32 {
  let args = m_sparse_boolean_array__index_of_value.borrow_args(1)
  args.set_bool(0, value)
  let value = m_sparse_boolean_array__index_of_value.invoke_i32(self.0, args)
  m_sparse_boolean_array__index_of_value.release_args()
  value
}

///|
let m_sparse_boolean_array__key_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"keyAt", b"(I)I", false,
)

///|
/// Given an index in the range 0...size()-1, returns the key from the indexth key-value mapping that this SparseBooleanArray stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#keyAt(int)>
pub fn SparseBooleanArray::key_at(
  self : SparseBooleanArray,
  index : Int32,
) -> Int32 {
  let value = m_sparse_boolean_array__key_at.invoke_i32_i32(self.0, index)
  value
}

///|
let m_sparse_boolean_array__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"<init>", b"()V", false,
)

///|
/// Creates a new SparseBooleanArray containing no mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#SparseBooleanArray()>
pub fn SparseBooleanArray::new() -> SparseBooleanArray {
  let made = m_sparse_boolean_array__new.invoke_new_0()
  match made {
    Some(obj) => SparseBooleanArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseBooleanArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sparse_boolean_array__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"<init>", b"(I)V", false,
)

///|
/// Creates a new SparseBooleanArray containing no mappings that will not require any additional memory allocation to store the specified number of mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#SparseBooleanArray(int)>
pub fn SparseBooleanArray::new_int(
  initial_capacity : Int32,
) -> SparseBooleanArray {
  let made = m_sparse_boolean_array__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => SparseBooleanArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseBooleanArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sparse_boolean_array__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"put", b"(IZ)V", false,
)

///|
/// Adds a mapping from the specified key to the specified value, replacing the previous mapping from the specified key if there was one.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#put(int,%20boolean)>
pub fn SparseBooleanArray::put(
  self : SparseBooleanArray,
  key : Int32,
  value : Bool,
) -> Unit {
  let args = m_sparse_boolean_array__put.borrow_args(2)
  args.set_i32(0, key)
  args.set_bool(1, value)
  m_sparse_boolean_array__put.invoke_void(self.0, args)
  m_sparse_boolean_array__put.release_args()
}

///|
let m_sparse_boolean_array__remove_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"removeAt", b"(I)V", false,
)

///|
/// Removes the mapping at the specified index.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#removeAt(int)>
pub fn SparseBooleanArray::remove_at(
  self : SparseBooleanArray,
  index : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_sparse_boolean_array__remove_at.invoke_void_i32(self.0, index)
}

///|
pub fn SparseBooleanArray::remove_at_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_sparse_boolean_array__set_value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"setValueAt", b"(IZ)V", false,
)

///|
/// Directly set the value at a particular index.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#setValueAt(int,%20boolean)>
pub fn SparseBooleanArray::set_value_at(
  self : SparseBooleanArray,
  index : Int32,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_sparse_boolean_array__set_value_at.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, value)
  m_sparse_boolean_array__set_value_at.invoke_void(self.0, args)
  m_sparse_boolean_array__set_value_at.release_args()
}

///|
pub fn SparseBooleanArray::set_value_at_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sparse_boolean_array__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings that this SparseBooleanArray currently stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#size()>
pub fn SparseBooleanArray::size(self : SparseBooleanArray) -> Int32 {
  let value = m_sparse_boolean_array__size.invoke_i32_0(self.0)
  value
}

///|
let m_sparse_boolean_array__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// This implementation composes a string by iterating over its mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#toString()>
pub fn SparseBooleanArray::to_string_(self : SparseBooleanArray) -> String? {
  let value = m_sparse_boolean_array__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_sparse_boolean_array__value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseBooleanArray", b"valueAt", b"(I)Z", false,
)

///|
/// Given an index in the range 0...size()-1, returns the value from the indexth key-value mapping that this SparseBooleanArray stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseBooleanArray#valueAt(int)>
pub fn SparseBooleanArray::value_at(
  self : SparseBooleanArray,
  index : Int32,
) -> Bool {
  let value = m_sparse_boolean_array__value_at.invoke_bool_i32(self.0, index)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SparseBooleanArray::cast(
  obj : T,
) -> SparseBooleanArray? {
  @JniRuntime.cast(obj.as_jobject())
}
