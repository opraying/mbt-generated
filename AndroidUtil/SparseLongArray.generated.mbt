///|
/// SparseLongArrays map integers to longs.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray>
/// java: android.util.SparseLongArray
pub struct SparseLongArray(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SparseLongArray with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SparseLongArray with fn from_jobject(obj) {
  SparseLongArray(obj)
}

///|
pub impl @JniRuntime.JavaObject for SparseLongArray with fn static_class_name() {
  Some(b"android/util/SparseLongArray")
}

///|
pub impl Eq for SparseLongArray with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SparseLongArray with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SparseLongArray with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SparseLongArray with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SparseLongArray with Eq::{equal, not_equal}

///|
pub extend SparseLongArray with Hash::{hash_combine, hash}

///|
pub extend SparseLongArray with Show::{output, to_string}

///|
pub impl @debug.Debug for SparseLongArray with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SparseLongArray",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SparseLongArray with @debug.Debug::{to_repr}

///|
pub(open) trait IsSparseLongArray {
  fn as_sparse_long_array(Self) -> SparseLongArray
}

///|
pub impl IsSparseLongArray for SparseLongArray with fn as_sparse_long_array(
  self,
) {
  self
}

///|
pub extend SparseLongArray with IsSparseLongArray::{as_sparse_long_array}

///|
pub impl @JavaLang.IsCloneable for SparseLongArray with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend SparseLongArray with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for SparseLongArray with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SparseLongArray with @JavaLang.IsObject::{as_object}

///|
let m_sparse_long_array__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"append", b"(IJ)V", false,
)

///|
/// Puts a key/value pair into the array, optimizing for the case where the key is greater than all existing keys in the array.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#append(int,%20long)>
pub fn SparseLongArray::append(
  self : SparseLongArray,
  key : Int32,
  value : Int64,
) -> Unit {
  let args = m_sparse_long_array__append.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, value)
  m_sparse_long_array__append.invoke_void(self.0, args)
  m_sparse_long_array__append.release_args()
}

///|
let m_sparse_long_array__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"clear", b"()V", false,
)

///|
/// Removes all key-value mappings from this SparseLongArray.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#clear()>
pub fn SparseLongArray::clear(self : SparseLongArray) -> Unit {
  m_sparse_long_array__clear.invoke_void_0(self.0)
}

///|
let m_sparse_long_array__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"clone", b"()Landroid/util/SparseLongArray;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#clone()>
pub fn SparseLongArray::clone(self : SparseLongArray) -> SparseLongArray? {
  let value = m_sparse_long_array__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SparseLongArray::from_jobject(obj))
  }
}

///|
let m_sparse_long_array__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"delete", b"(I)V", false,
)

///|
/// Removes the mapping from the specified key, if there was any.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#delete(int)>
pub fn SparseLongArray::delete(self : SparseLongArray, key : Int32) -> Unit {
  m_sparse_long_array__delete.invoke_void_i32(self.0, key)
}

///|
let m_sparse_long_array__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"get", b"(I)J", false,
)

///|
/// Gets the long mapped from the specified key, or 0 if no such mapping has been made.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#get(int)>
pub fn SparseLongArray::get(self : SparseLongArray, key : Int32) -> Int64 {
  let value = m_sparse_long_array__get.invoke_i64_i32(self.0, key)
  value
}

///|
let m_sparse_long_array__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"get", b"(IJ)J", false,
)

///|
/// Gets the long mapped from the specified key, or the specified value if no such mapping has been made.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#get(int,%20long)>
pub fn SparseLongArray::get_long(
  self : SparseLongArray,
  key : Int32,
  value_if_key_not_found : Int64,
) -> Int64 {
  let args = m_sparse_long_array__get_long.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, value_if_key_not_found)
  let value = m_sparse_long_array__get_long.invoke_i64(self.0, args)
  m_sparse_long_array__get_long.release_args()
  value
}

///|
let m_sparse_long_array__index_of_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"indexOfKey", b"(I)I", false,
)

///|
/// Returns the index for which `#keyAt` would return the specified key, or a negative number if the specified key is not mapped.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#indexOfKey(int)>
pub fn SparseLongArray::index_of_key(
  self : SparseLongArray,
  key : Int32,
) -> Int32 {
  let value = m_sparse_long_array__index_of_key.invoke_i32_i32(self.0, key)
  value
}

///|
let m_sparse_long_array__index_of_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"indexOfValue", b"(J)I", false,
)

///|
/// Returns an index for which `#valueAt` would return the specified key, or a negative number if no keys map to the specified value.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#indexOfValue(long)>
pub fn SparseLongArray::index_of_value(
  self : SparseLongArray,
  value : Int64,
) -> Int32 {
  let args = m_sparse_long_array__index_of_value.borrow_args(1)
  args.set_i64(0, value)
  let value = m_sparse_long_array__index_of_value.invoke_i32(self.0, args)
  m_sparse_long_array__index_of_value.release_args()
  value
}

///|
let m_sparse_long_array__key_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"keyAt", b"(I)I", false,
)

///|
/// Given an index in the range 0...size()-1, returns the key from the indexth key-value mapping that this SparseLongArray stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#keyAt(int)>
pub fn SparseLongArray::key_at(self : SparseLongArray, index : Int32) -> Int32 {
  let value = m_sparse_long_array__key_at.invoke_i32_i32(self.0, index)
  value
}

///|
let m_sparse_long_array__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"<init>", b"()V", false,
)

///|
/// Creates a new SparseLongArray containing no mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#SparseLongArray()>
pub fn SparseLongArray::new() -> SparseLongArray {
  let made = m_sparse_long_array__new.invoke_new_0()
  match made {
    Some(obj) => SparseLongArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseLongArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sparse_long_array__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"<init>", b"(I)V", false,
)

///|
/// Creates a new SparseLongArray containing no mappings that will not require any additional memory allocation to store the specified number of mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#SparseLongArray(int)>
pub fn SparseLongArray::new_int(initial_capacity : Int32) -> SparseLongArray {
  let made = m_sparse_long_array__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => SparseLongArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseLongArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sparse_long_array__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"put", b"(IJ)V", false,
)

///|
/// Adds a mapping from the specified key to the specified value, replacing the previous mapping from the specified key if there was one.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#put(int,%20long)>
pub fn SparseLongArray::put(
  self : SparseLongArray,
  key : Int32,
  value : Int64,
) -> Unit {
  let args = m_sparse_long_array__put.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, value)
  m_sparse_long_array__put.invoke_void(self.0, args)
  m_sparse_long_array__put.release_args()
}

///|
let m_sparse_long_array__remove_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"removeAt", b"(I)V", false,
)

///|
/// Removes the mapping at the given index.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#removeAt(int)>
pub fn SparseLongArray::remove_at(
  self : SparseLongArray,
  index : Int32,
) -> Unit {
  m_sparse_long_array__remove_at.invoke_void_i32(self.0, index)
}

///|
let m_sparse_long_array__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings that this SparseLongArray currently stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#size()>
pub fn SparseLongArray::size(self : SparseLongArray) -> Int32 {
  let value = m_sparse_long_array__size.invoke_i32_0(self.0)
  value
}

///|
let m_sparse_long_array__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// This implementation composes a string by iterating over its mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#toString()>
pub fn SparseLongArray::to_string_(self : SparseLongArray) -> String? {
  let value = m_sparse_long_array__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_sparse_long_array__value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SparseLongArray", b"valueAt", b"(I)J", false,
)

///|
/// Given an index in the range 0...size()-1, returns the value from the indexth key-value mapping that this SparseLongArray stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseLongArray#valueAt(int)>
pub fn SparseLongArray::value_at(
  self : SparseLongArray,
  index : Int32,
) -> Int64 {
  let value = m_sparse_long_array__value_at.invoke_i64_i32(self.0, index)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SparseLongArray::cast(
  obj : T,
) -> SparseLongArray? {
  @JniRuntime.cast(obj.as_jobject())
}
