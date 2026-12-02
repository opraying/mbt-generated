/// SparseArray maps integers to Objects and, unlike a normal array of Objects, its indices can contain gaps.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/lang/Cloneable;
/// Docs: <https://developer.android.com/reference/android/util/SparseArray>
/// java: android.util.SparseArray
pub struct SparseArray[E](@JniRuntime.JObject)

pub impl[E] @JniRuntime.JavaObject for SparseArray[E] with as_jobject(self) {
  self.0
}

pub impl[E] @JniRuntime.JavaObject for SparseArray[E] with from_jobject(obj) {
  SparseArray(obj)
}

pub impl[E] @JniRuntime.JavaObject for SparseArray[E] with static_class_name() {
  Some(b"android/util/SparseArray")
}

pub impl[E] Eq for SparseArray[E] with equal(self, other) {
  self.0 == other.0
}

pub impl[E] Hash for SparseArray[E] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[E] Show for SparseArray[E] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SparseArray with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SparseArray with Eq::{equal, not_equal}

pub extend SparseArray with Hash::{hash_combine, hash}

pub extend SparseArray with Show::{output, to_string}

pub impl[E] @debug.Debug for SparseArray[E] with to_repr(self) {
  @debug.Repr::opaque_("SparseArray", @debug.Repr::literal(self.0.to_string()))
}

pub extend SparseArray with @debug.Debug::{to_repr}

pub(open) trait IsSparseArray {
  as_sparse_array(Self) -> SparseArray[@JniRuntime.JObject]
}

pub impl[E] IsSparseArray for SparseArray[E] with as_sparse_array(self) {
  SparseArray::from_jobject(self.0)
}

pub extend SparseArray with IsSparseArray::{as_sparse_array}

pub impl[E] @JavaLang.IsCloneable for SparseArray[E] with as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

pub extend SparseArray with @JavaLang.IsCloneable::{as_cloneable}

pub impl[E] @JavaLang.IsObject for SparseArray[E] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SparseArray with @JavaLang.IsObject::{as_object}

let m_sparse_array__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"append", b"(ILjava/lang/Object;)V", false)
/// Puts a key/value pair into the array, optimizing for the case where the key is greater than all existing keys in the array.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#append(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::append(self : SparseArray[E], key : Int, value : E) -> Unit {
  let args = m_sparse_array__append.borrow_args(2)
  args.set_i32(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_sparse_array__append.invoke_void(self.0, args)
  m_sparse_array__append.release_args()
  @JniRuntime.keepalive(held1)
}

let m_sparse_array__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"clear", b"()V", false)
/// Removes all key-value mappings from this SparseArray.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#clear()>
pub fn[E] SparseArray::clear(self : SparseArray[E]) -> Unit {
  m_sparse_array__clear.invoke_void_0(self.0)
}

let m_sparse_array__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"clone", b"()Landroid/util/SparseArray;", false)
/// signature: ()Landroid/util/SparseArray<TE;>;
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#clone()>
pub fn[E] SparseArray::clone(self : SparseArray[E]) -> SparseArray[E]? {
  let value = m_sparse_array__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SparseArray::from_jobject(obj))
  }
}

let m_sparse_array__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"contains", b"(I)Z", false)
/// Returns true if the key exists in the array.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#contains(int)>
pub fn[E] SparseArray::contains(self : SparseArray[E], key : Int) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sparse_array__contains.invoke_bool_i32(self.0, key)
  value
}
pub fn SparseArray::contains_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_sparse_array__content_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"contentEquals", b"(Landroid/util/SparseArray;)Z", false)
/// Compares the contents of this `SparseArray` to the specified `SparseArray`.
/// signature: (Landroid/util/SparseArray<*>;)Z
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#contentEquals(android.util.SparseArray)>
pub fn[E, T : IsSparseArray] SparseArray::content_equals(self : SparseArray[E], other : T?) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sparse_array().as_jobject()
  }
  let value = m_sparse_array__content_equals.invoke_bool_obj(self.0, held0)
  value
}
pub fn SparseArray::content_equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_sparse_array__content_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"contentHashCode", b"()I", false)
/// Returns a hash code value for the contents of this `SparseArray`, combining the `Objects#hashCode(Object)` result of all its keys and values.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#contentHashCode()>
pub fn[E] SparseArray::content_hash_code(self : SparseArray[E]) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_sparse_array__content_hash_code.invoke_i32_0(self.0)
  value
}
pub fn SparseArray::content_hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_sparse_array__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"delete", b"(I)V", false)
/// Removes the mapping from the specified key, if there was any.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#delete(int)>
pub fn[E] SparseArray::delete(self : SparseArray[E], key : Int) -> Unit {
  m_sparse_array__delete.invoke_void_i32(self.0, key)
}

let m_sparse_array__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"get", b"(I)Ljava/lang/Object;", false)
/// Gets the Object mapped from the specified key, or null if no such mapping has been made.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#get(int)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::get(self : SparseArray[E], key : Int) -> E? {
  let value = m_sparse_array__get.invoke_obj_i32(self.0, key)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

let m_sparse_array__get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"get", b"(ILjava/lang/Object;)Ljava/lang/Object;", false)
/// Gets the Object mapped from the specified key, or the specified Object if no such mapping has been made.
/// signature: (ITE;)TE;
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#get(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::get_object(self : SparseArray[E], key : Int, value_if_key_not_found : E) -> E? {
  let args = m_sparse_array__get_object.borrow_args(2)
  args.set_i32(0, key)
  let held1 = value_if_key_not_found.as_jobject()
  args.set_obj(1, held1)
  let value = m_sparse_array__get_object.invoke_obj(self.0, args)
  m_sparse_array__get_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

let m_sparse_array__index_of_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"indexOfKey", b"(I)I", false)
/// Returns the index for which `#keyAt` would return the specified key, or a negative number if the specified key is not mapped.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#indexOfKey(int)>
pub fn[E] SparseArray::index_of_key(self : SparseArray[E], key : Int) -> Int {
  let value = m_sparse_array__index_of_key.invoke_i32_i32(self.0, key)
  value
}

let m_sparse_array__index_of_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"indexOfValue", b"(Ljava/lang/Object;)I", false)
/// Returns an index for which `#valueAt` would return the specified value, or a negative number if no keys map to the specified value.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#indexOfValue(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::index_of_value(self : SparseArray[E], value : E) -> Int {
  let value = m_sparse_array__index_of_value.invoke_i32_obj(self.0, value.as_jobject())
  value
}

let m_sparse_array__key_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"keyAt", b"(I)I", false)
/// Given an index in the range 0...size()-1, returns the key from the indexth key-value mapping that this SparseArray stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#keyAt(int)>
pub fn[E] SparseArray::key_at(self : SparseArray[E], index : Int) -> Int {
  let value = m_sparse_array__key_at.invoke_i32_i32(self.0, index)
  value
}

let m_sparse_array__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"<init>", b"()V", false)
/// Creates a new SparseArray containing no mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#SparseArray()>
pub fn[E] SparseArray::new() -> SparseArray[E] {
  let made = m_sparse_array__new.invoke_new_0()
  match made {
    Some(obj) => SparseArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_sparse_array__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"<init>", b"(I)V", false)
/// Creates a new SparseArray containing no mappings that will not require any additional memory allocation to store the specified number of mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#SparseArray(int)>
pub fn[E] SparseArray::new_int(initial_capacity : Int) -> SparseArray[E] {
  let made = m_sparse_array__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => SparseArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SparseArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_sparse_array__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"put", b"(ILjava/lang/Object;)V", false)
/// Adds a mapping from the specified key to the specified value, replacing the previous mapping from the specified key if there was one.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#put(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::put(self : SparseArray[E], key : Int, value : E) -> Unit {
  let args = m_sparse_array__put.borrow_args(2)
  args.set_i32(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_sparse_array__put.invoke_void(self.0, args)
  m_sparse_array__put.release_args()
  @JniRuntime.keepalive(held1)
}

let m_sparse_array__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"remove", b"(I)V", false)
/// Alias for `#delete(int)`.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#remove(int)>
pub fn[E] SparseArray::remove(self : SparseArray[E], key : Int) -> Unit {
  m_sparse_array__remove.invoke_void_i32(self.0, key)
}

let m_sparse_array__remove_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"removeAt", b"(I)V", false)
/// Removes the mapping at the specified index.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#removeAt(int)>
pub fn[E] SparseArray::remove_at(self : SparseArray[E], index : Int) -> Unit {
  m_sparse_array__remove_at.invoke_void_i32(self.0, index)
}

let m_sparse_array__remove_at_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"removeAtRange", b"(II)V", false)
/// Remove a range of mappings as a batch.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#removeAtRange(int,%20int)>
pub fn[E] SparseArray::remove_at_range(self : SparseArray[E], index : Int, size : Int) -> Unit {
  let args = m_sparse_array__remove_at_range.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, size)
  m_sparse_array__remove_at_range.invoke_void(self.0, args)
  m_sparse_array__remove_at_range.release_args()
}

let m_sparse_array__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"set", b"(ILjava/lang/Object;)V", false)
/// Alias for `#put(int, Object)` to support Kotlin [index]= operator.
/// signature: (ITE;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#set(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::set(self : SparseArray[E], key : Int, value : E) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_sparse_array__set.borrow_args(2)
  args.set_i32(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_sparse_array__set.invoke_void(self.0, args)
  m_sparse_array__set.release_args()
  @JniRuntime.keepalive(held1)
}
pub fn SparseArray::set_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_sparse_array__set_value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"setValueAt", b"(ILjava/lang/Object;)V", false)
/// Given an index in the range 0...size()-1, sets a new value for the indexth key-value mapping that this SparseArray stores.
/// signature: (ITE;)V
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#setValueAt(int,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::set_value_at(self : SparseArray[E], index : Int, value : E) -> Unit {
  let args = m_sparse_array__set_value_at.borrow_args(2)
  args.set_i32(0, index)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_sparse_array__set_value_at.invoke_void(self.0, args)
  m_sparse_array__set_value_at.release_args()
  @JniRuntime.keepalive(held1)
}

let m_sparse_array__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"size", b"()I", false)
/// Returns the number of key-value mappings that this SparseArray currently stores.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#size()>
pub fn[E] SparseArray::size(self : SparseArray[E]) -> Int {
  let value = m_sparse_array__size.invoke_i32_0(self.0)
  value
}

let m_sparse_array__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"toString", b"()Ljava/lang/String;", false)
/// This implementation composes a string by iterating over its mappings.
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#toString()>
pub fn[E] SparseArray::to_string_(self : SparseArray[E]) -> String? {
  let value = m_sparse_array__to_string_.invoke_string_0(self.0)
  value
}

let m_sparse_array__value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/SparseArray", b"valueAt", b"(I)Ljava/lang/Object;", false)
/// Given an index in the range 0...size()-1, returns the value from the indexth key-value mapping that this SparseArray stores.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/android/util/SparseArray#valueAt(int)>
pub fn[E : @JniRuntime.JavaObject] SparseArray::value_at(self : SparseArray[E], index : Int) -> E? {
  let value = m_sparse_array__value_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject, E] SparseArray::cast(obj : T) -> SparseArray[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

