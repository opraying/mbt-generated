///|
/// SparseIntArrays map integers to integers.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray>
/// java: android.util.SparseIntArray
pub struct SparseIntArray(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SparseIntArray with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SparseIntArray with fn from_jobject(obj) {
  SparseIntArray(obj)
}

///|
pub impl @JniRuntime.JavaObject for SparseIntArray with fn static_class_name() {
  Some(b"android/util/SparseIntArray")
}

///|
pub impl Eq for SparseIntArray with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SparseIntArray with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SparseIntArray with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SparseIntArray with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SparseIntArray with Eq::{equal, not_equal}

///|
pub extend SparseIntArray with Hash::{hash_combine, hash}

///|
pub extend SparseIntArray with Show::{output, to_string}

///|
pub impl @debug.Debug for SparseIntArray with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SparseIntArray",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SparseIntArray with @debug.Debug::{to_repr}

///|
pub(open) trait IsSparseIntArray {
  fn as_sparse_int_array(Self) -> SparseIntArray
}

///|
pub impl IsSparseIntArray for SparseIntArray with fn as_sparse_int_array(self) {
  self
}

///|
pub extend SparseIntArray with IsSparseIntArray::{as_sparse_int_array}

///|
pub impl @JavaLang.IsCloneable for SparseIntArray with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend SparseIntArray with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for SparseIntArray with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SparseIntArray with @JavaLang.IsObject::{as_object}

///|
let m_sparse_int_array__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"append", b"(II)V", false,
)

///|
/// Puts a key/value pair into the array, optimizing for the case where the key is greater than all existing keys in the array.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#append(int,%20int)>
pub fn SparseIntArray::append(
  self : SparseIntArray,
  key : Int32,
  value : Int32,
) -> Unit {
  m_sparse_int_array__append.invoke_void_i32_i32(self.0, key, value)
}

///|
let m_sparse_int_array__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"clear", b"()V", false,
)

///|
/// Removes all key-value mappings from this SparseIntArray.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#clear()>
pub fn SparseIntArray::clear(self : SparseIntArray) -> Unit {
  m_sparse_int_array__clear.invoke_void_0(self.0)
}

///|
let m_sparse_int_array__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"clone", b"()Landroid/util/SparseIntArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#clone()>
pub fn SparseIntArray::clone(self : SparseIntArray) -> SparseIntArray? {
  let value = m_sparse_int_array__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SparseIntArray::from_jobject(obj))
  }
}

///|
let m_sparse_int_array__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"delete", b"(I)V", false,
)

///|
/// Removes the mapping from the specified key, if there was any.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#delete(int)>
pub fn SparseIntArray::delete(self : SparseIntArray, key : Int32) -> Unit {
  m_sparse_int_array__delete.invoke_void_i32(self.0, key)
}

///|
let m_sparse_int_array__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"get", b"(I)I", false,
)

///|
/// Gets the int mapped from the specified key, or 0 if no such mapping has been made.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#get(int)>
pub fn SparseIntArray::get(self : SparseIntArray, key : Int32) -> Int32 {
  let value = m_sparse_int_array__get.invoke_i32_i32(self.0, key)
  value
}

///|
let m_sparse_int_array__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"get", b"(II)I", false,
)

///|
/// Gets the int mapped from the specified key, or the specified value if no such mapping has been made.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#get(int,%20int)>
pub fn SparseIntArray::get_int(
  self : SparseIntArray,
  key : Int32,
  value_if_key_not_found : Int32,
) -> Int32 {
  let value = m_sparse_int_array__get_int.invoke_i32_i32_i32(
    self.0,
    key,
    value_if_key_not_found,
  )
  value
}

///|
let m_sparse_int_array__index_of_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"indexOfKey", b"(I)I", false,
)

///|
/// Returns the index for which `#keyAt` would return the specified key, or a negative number if the specified key is not mapped.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#indexOfKey(int)>
pub fn SparseIntArray::index_of_key(
  self : SparseIntArray,
  key : Int32,
) -> Int32 {
  let value = m_sparse_int_array__index_of_key.invoke_i32_i32(self.0, key)
  value
}

///|
let m_sparse_int_array__index_of_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"indexOfValue", b"(I)I", false,
)

///|
/// Returns an index for which `#valueAt` would return the specified key, or a negative number if no keys map to the specified value.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#indexOfValue(int)>
pub fn SparseIntArray::index_of_value(
  self : SparseIntArray,
  value : Int32,
) -> Int32 {
  let value = m_sparse_int_array__index_of_value.invoke_i32_i32(self.0, value)
  value
}

///|
let m_sparse_int_array__key_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"keyAt", b"(I)I", false,
)

///|
/// Given an index in the range 0...size()-1, returns the key from the indexth key-value mapping that this SparseIntArray stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#keyAt(int)>
pub fn SparseIntArray::key_at(self : SparseIntArray, index : Int32) -> Int32 {
  let value = m_sparse_int_array__key_at.invoke_i32_i32(self.0, index)
  value
}

///|
let m_sparse_int_array__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"<init>", b"()V", false,
)

///|
/// Creates a new SparseIntArray containing no mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#SparseIntArray()>
pub fn SparseIntArray::new() -> SparseIntArray {
  let made = m_sparse_int_array__new.invoke_new_0()
  match made {
    Some(obj) => SparseIntArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseIntArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sparse_int_array__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"<init>", b"(I)V", false,
)

///|
/// Creates a new SparseIntArray containing no mappings that will not require any additional memory allocation to store the specified number of mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#SparseIntArray(int)>
pub fn SparseIntArray::new_int(initial_capacity : Int32) -> SparseIntArray {
  let made = m_sparse_int_array__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => SparseIntArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseIntArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sparse_int_array__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"put", b"(II)V", false,
)

///|
/// Adds a mapping from the specified key to the specified value, replacing the previous mapping from the specified key if there was one.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#put(int,%20int)>
pub fn SparseIntArray::put(
  self : SparseIntArray,
  key : Int32,
  value : Int32,
) -> Unit {
  m_sparse_int_array__put.invoke_void_i32_i32(self.0, key, value)
}

///|
let m_sparse_int_array__remove_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"removeAt", b"(I)V", false,
)

///|
/// Removes the mapping at the given index.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#removeAt(int)>
pub fn SparseIntArray::remove_at(self : SparseIntArray, index : Int32) -> Unit {
  m_sparse_int_array__remove_at.invoke_void_i32(self.0, index)
}

///|
let m_sparse_int_array__set_value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"setValueAt", b"(II)V", false,
)

///|
/// Directly set the value at a particular index.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#setValueAt(int,%20int)>
pub fn SparseIntArray::set_value_at(
  self : SparseIntArray,
  index : Int32,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_sparse_int_array__set_value_at.invoke_void_i32_i32(self.0, index, value)
}

///|
pub fn SparseIntArray::set_value_at_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sparse_int_array__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings that this SparseIntArray currently stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#size()>
pub fn SparseIntArray::size(self : SparseIntArray) -> Int32 {
  let value = m_sparse_int_array__size.invoke_i32_0(self.0)
  value
}

///|
let m_sparse_int_array__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// This implementation composes a string by iterating over its mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#toString()>
pub fn SparseIntArray::to_string_(self : SparseIntArray) -> String? {
  let value = m_sparse_int_array__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_sparse_int_array__value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseIntArray", b"valueAt", b"(I)I", false,
)

///|
/// Given an index in the range 0...size()-1, returns the value from the indexth key-value mapping that this SparseIntArray stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseIntArray#valueAt(int)>
pub fn SparseIntArray::value_at(self : SparseIntArray, index : Int32) -> Int32 {
  let value = m_sparse_int_array__value_at.invoke_i32_i32(self.0, index)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SparseIntArray::cast(
  obj : T,
) -> SparseIntArray? {
  @JniRuntime.cast(obj.as_jobject())
}
