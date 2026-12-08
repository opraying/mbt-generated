///|
/// SparseArray mapping longs to Objects.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/lang/Cloneable;
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray>
/// java: android.util.LongSparseArray
pub struct LongSparseArray[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for LongSparseArray[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for LongSparseArray[E] with fn from_jobject(
  obj,
) {
  LongSparseArray(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for LongSparseArray[E] with fn static_class_name() {
  Some(b"android/util/LongSparseArray")
}

///|
pub impl[E] Eq for LongSparseArray[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for LongSparseArray[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for LongSparseArray[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongSparseArray with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongSparseArray with Eq::{equal, not_equal}

///|
pub extend LongSparseArray with Hash::{hash_combine, hash}

///|
pub extend LongSparseArray with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for LongSparseArray[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LongSparseArray",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LongSparseArray with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongSparseArray {
  fn as_long_sparse_array(Self) -> LongSparseArray[@JniRuntime.JObject]
}

///|
pub impl[E] IsLongSparseArray for LongSparseArray[E] with fn as_long_sparse_array(
  self,
) {
  LongSparseArray::from_jobject(self.0)
}

///|
pub extend LongSparseArray with IsLongSparseArray::{as_long_sparse_array}

///|
pub impl[E] @JavaLang.IsCloneable for LongSparseArray[E] with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend LongSparseArray with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsObject for LongSparseArray[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LongSparseArray with @JavaLang.IsObject::{as_object}

///|
let m_long_sparse_array__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"append", b"(JLjava/lang/Object;)V", false,
)

///|
/// Puts a key/value pair into the array, optimizing for the case where the key is greater than all existing keys in the array.
/// signature: (JTE;)V
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#append(long,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LongSparseArray::append(
  self : LongSparseArray[E],
  key : Int64,
  value : E,
) -> Unit {
  let args = m_long_sparse_array__append.borrow_args(2)
  args.set_i64(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_long_sparse_array__append.invoke_void(self.0, args)
  m_long_sparse_array__append.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_long_sparse_array__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"clear", b"()V", false,
)

///|
/// Removes all key-value mappings from this LongSparseArray.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#clear()>
pub fn[E] LongSparseArray::clear(self : LongSparseArray[E]) -> Unit {
  m_long_sparse_array__clear.invoke_void_0(self.0)
}

///|
let m_long_sparse_array__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"clone", b"()Landroid/util/LongSparseArray;",
  false,
)

///|
/// signature: ()Landroid/util/LongSparseArray<TE;>;
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#clone()>
pub fn[E] LongSparseArray::clone(
  self : LongSparseArray[E],
) -> LongSparseArray[E]? {
  let value = m_long_sparse_array__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LongSparseArray::from_jobject(obj))
  }
}

///|
let m_long_sparse_array__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"delete", b"(J)V", false,
)

///|
/// Removes the mapping from the specified key, if there was any.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#delete(long)>
pub fn[E] LongSparseArray::delete(
  self : LongSparseArray[E],
  key : Int64,
) -> Unit {
  m_long_sparse_array__delete.invoke_void_i64(self.0, key)
}

///|
let m_long_sparse_array__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"get", b"(J)Ljava/lang/Object;", false,
)

///|
/// Gets the Object mapped from the specified key, or null if no such mapping has been made.
/// signature: (J)TE;
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#get(long)>
pub fn[E : @JniRuntime.JavaObject] LongSparseArray::get(
  self : LongSparseArray[E],
  key : Int64,
) -> E? {
  let value = m_long_sparse_array__get.invoke_obj_i64(self.0, key)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_long_sparse_array__get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"get", b"(JLjava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Gets the Object mapped from the specified key, or the specified Object if no such mapping has been made.
/// signature: (JTE;)TE;
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#get(long,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LongSparseArray::get_object(
  self : LongSparseArray[E],
  key : Int64,
  value_if_key_not_found : E,
) -> E? {
  let args = m_long_sparse_array__get_object.borrow_args(2)
  args.set_i64(0, key)
  let held1 = value_if_key_not_found.as_jobject()
  args.set_obj(1, held1)
  let value = m_long_sparse_array__get_object.invoke_obj(self.0, args)
  m_long_sparse_array__get_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_long_sparse_array__index_of_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"indexOfKey", b"(J)I", false,
)

///|
/// Returns the index for which `#keyAt` would return the specified key, or a negative number if the specified key is not mapped.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#indexOfKey(long)>
pub fn[E] LongSparseArray::index_of_key(
  self : LongSparseArray[E],
  key : Int64,
) -> Int32 {
  let args = m_long_sparse_array__index_of_key.borrow_args(1)
  args.set_i64(0, key)
  let value = m_long_sparse_array__index_of_key.invoke_i32(self.0, args)
  m_long_sparse_array__index_of_key.release_args()
  value
}

///|
let m_long_sparse_array__index_of_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"indexOfValue", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns an index for which `#valueAt` would return the specified key, or a negative number if no keys map to the specified value.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#indexOfValue(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LongSparseArray::index_of_value(
  self : LongSparseArray[E],
  value : E,
) -> Int32 {
  let value = m_long_sparse_array__index_of_value.invoke_i32_obj(
    self.0,
    value.as_jobject(),
  )
  value
}

///|
let m_long_sparse_array__key_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"keyAt", b"(I)J", false,
)

///|
/// Given an index in the range 0...size()-1, returns the key from the indexth key-value mapping that this LongSparseArray stores.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#keyAt(int)>
pub fn[E] LongSparseArray::key_at(
  self : LongSparseArray[E],
  index : Int32,
) -> Int64 {
  let value = m_long_sparse_array__key_at.invoke_i64_i32(self.0, index)
  value
}

///|
let m_long_sparse_array__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"<init>", b"()V", false,
)

///|
/// Creates a new LongSparseArray containing no mappings.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#LongSparseArray()>
pub fn[E] LongSparseArray::new() -> LongSparseArray[E] {
  let made = m_long_sparse_array__new.invoke_new_0()
  match made {
    Some(obj) => LongSparseArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LongSparseArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_long_sparse_array__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"<init>", b"(I)V", false,
)

///|
/// Creates a new LongSparseArray containing no mappings that will not require any additional memory allocation to store the specified number of mappings.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#LongSparseArray(int)>
pub fn[E] LongSparseArray::new_int(
  initial_capacity : Int32,
) -> LongSparseArray[E] {
  let made = m_long_sparse_array__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => LongSparseArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LongSparseArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_long_sparse_array__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"put", b"(JLjava/lang/Object;)V", false,
)

///|
/// Adds a mapping from the specified key to the specified value, replacing the previous mapping from the specified key if there was one.
/// signature: (JTE;)V
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#put(long,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LongSparseArray::put(
  self : LongSparseArray[E],
  key : Int64,
  value : E,
) -> Unit {
  let args = m_long_sparse_array__put.borrow_args(2)
  args.set_i64(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_long_sparse_array__put.invoke_void(self.0, args)
  m_long_sparse_array__put.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_long_sparse_array__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"remove", b"(J)V", false,
)

///|
/// Alias for `#delete(long)`.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#remove(long)>
pub fn[E] LongSparseArray::remove(
  self : LongSparseArray[E],
  key : Int64,
) -> Unit {
  m_long_sparse_array__remove.invoke_void_i64(self.0, key)
}

///|
let m_long_sparse_array__remove_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"removeAt", b"(I)V", false,
)

///|
/// Removes the mapping at the specified index.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#removeAt(int)>
pub fn[E] LongSparseArray::remove_at(
  self : LongSparseArray[E],
  index : Int32,
) -> Unit {
  m_long_sparse_array__remove_at.invoke_void_i32(self.0, index)
}

///|
let m_long_sparse_array__set_value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"setValueAt", b"(ILjava/lang/Object;)V", false,
)

///|
/// Given an index in the range 0...size()-1, sets a new value for the indexth key-value mapping that this LongSparseArray stores.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#setValueAt(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] LongSparseArray::set_value_at(
  self : LongSparseArray[E],
  index : Int32,
  value : E,
) -> Unit {
  m_long_sparse_array__set_value_at.invoke_void_i32_obj(
    self.0,
    index,
    value.as_jobject(),
  )
}

///|
let m_long_sparse_array__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"size", b"()I", false,
)

///|
/// Returns the number of key-value mappings that this LongSparseArray currently stores.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#size()>
pub fn[E] LongSparseArray::size(self : LongSparseArray[E]) -> Int32 {
  let value = m_long_sparse_array__size.invoke_i32_0(self.0)
  value
}

///|
let m_long_sparse_array__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// This implementation composes a string by iterating over its mappings.
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#toString()>
pub fn[E] LongSparseArray::to_string_(self : LongSparseArray[E]) -> String? {
  let value = m_long_sparse_array__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_long_sparse_array__value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/LongSparseArray", b"valueAt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Given an index in the range 0...size()-1, returns the value from the indexth key-value mapping that this LongSparseArray stores.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/android/util/LongSparseArray#valueAt(int)>
pub fn[E : @JniRuntime.JavaObject] LongSparseArray::value_at(
  self : LongSparseArray[E],
  index : Int32,
) -> E? {
  let value = m_long_sparse_array__value_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] LongSparseArray::cast(
  obj : T,
) -> LongSparseArray[E]? {
  @JniRuntime.cast(obj.as_jobject())
}
