///|
/// ArraySet is a generic set data structure that is designed to be more memory efficient than a traditional `java.util.HashSet`.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Collection<TE;>;Ljava/util/Set<TE;>;
/// Docs: <https://developer.android.com/reference/android/util/ArraySet>
/// java: android.util.ArraySet
pub struct ArraySet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for ArraySet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for ArraySet[E] with fn from_jobject(obj) {
  ArraySet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for ArraySet[E] with fn static_class_name() {
  Some(b"android/util/ArraySet")
}

///|
pub impl[E] Eq for ArraySet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for ArraySet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for ArraySet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArraySet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArraySet with Eq::{equal, not_equal}

///|
pub extend ArraySet with Hash::{hash_combine, hash}

///|
pub extend ArraySet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for ArraySet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("ArraySet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ArraySet with @debug.Debug::{to_repr}

///|
pub(open) trait IsArraySet {
  fn as_array_set(Self) -> ArraySet[@JniRuntime.JObject]
}

///|
pub impl[E] IsArraySet for ArraySet[E] with fn as_array_set(self) {
  ArraySet::from_jobject(self.0)
}

///|
pub extend ArraySet with IsArraySet::{as_array_set}

///|
pub impl[E] @JavaLang.IsIterable for ArraySet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend ArraySet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for ArraySet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArraySet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] @JavaUtil.IsCollection for ArraySet[E] with fn as_collection(self) {
  @JavaUtil.Collection::from_jobject(self.0)
}

///|
pub extend ArraySet with @JavaUtil.IsCollection::{as_collection}

///|
pub impl[E] @JavaUtil.IsSet for ArraySet[E] with fn as_set(self) {
  @JavaUtil.Set::from_jobject(self.0)
}

///|
pub extend ArraySet with @JavaUtil.IsSet::{as_set}

///|
let m_array_set__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Adds the specified object to this set.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ArraySet::add(
  self : ArraySet[E],
  value : E,
) -> Bool {
  let value = m_array_set__add.invoke_bool_obj(self.0, value.as_jobject())
  value
}

///|
let m_array_set__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"addAll", b"(Landroid/util/ArraySet;)V", false,
)

///|
/// Perform a `#add(Object)` of all values in array
/// signature: (Landroid/util/ArraySet<+TE;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#addAll(android.util.ArraySet)>
pub fn[E, T : IsArraySet] ArraySet::add_all(
  self : ArraySet[E],
  array : T,
) -> Unit {
  m_array_set__add_all.invoke_void_obj(
    self.0,
    array.as_array_set().as_jobject(),
  )
}

///|
let m_array_set__add_all_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Perform an `#add(Object)` of all values in collection
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#addAll(java.util.Collection)>
pub fn[E, T : @JavaUtil.IsCollection] ArraySet::add_all_collection(
  self : ArraySet[E],
  collection : T,
) -> Bool {
  let value = m_array_set__add_all_collection.invoke_bool_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_set__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"clear", b"()V", false,
)

///|
/// Make the array map empty.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#clear()>
pub fn[E] ArraySet::clear(self : ArraySet[E]) -> Unit {
  m_array_set__clear.invoke_void_0(self.0)
}

///|
let m_array_set__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Check whether a value exists in the set.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArraySet::contains(
  self : ArraySet[E],
  key : T,
) -> Bool {
  let value = m_array_set__contains.invoke_bool_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  value
}

///|
let m_array_set__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"containsAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Determine if the array set contains all of the values in the given collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#containsAll(java.util.Collection)>
pub fn[E, T : @JavaUtil.IsCollection] ArraySet::contains_all(
  self : ArraySet[E],
  collection : T,
) -> Bool {
  let value = m_array_set__contains_all.invoke_bool_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_set__ensure_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"ensureCapacity", b"(I)V", false,
)

///|
/// Ensure the array map can hold at least minimumCapacity items.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#ensureCapacity(int)>
pub fn[E] ArraySet::ensure_capacity(
  self : ArraySet[E],
  minimum_capacity : Int32,
) -> Unit {
  m_array_set__ensure_capacity.invoke_void_i32(self.0, minimum_capacity)
}

///|
let m_array_set__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// This implementation returns false if the object is not a set, or if the sets have different sizes.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArraySet::equals(
  self : ArraySet[E],
  object : T?,
) -> Bool {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_array_set__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_array_set__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"forEach", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// Performs the given action for all elements in the stored order.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] ArraySet::for_each(
  self : ArraySet[E],
  action : T,
) -> Unit {
  m_array_set__for_each.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_array_set__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#hashCode()>
pub fn[E] ArraySet::hash_code(self : ArraySet[E]) -> Int32 {
  let value = m_array_set__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_array_set__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"indexOf", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the index of a value in the set.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#indexOf(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArraySet::index_of(
  self : ArraySet[E],
  key : T,
) -> Int32 {
  let value = m_array_set__index_of.invoke_i32_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  value
}

///|
let m_array_set__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"isEmpty", b"()Z", false,
)

///|
/// Return true if the array map contains no items.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#isEmpty()>
pub fn[E] ArraySet::is_empty(self : ArraySet[E]) -> Bool {
  let value = m_array_set__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_array_set__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Return an `java.util.Iterator` over all values in the set.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#iterator()>
pub fn[E] ArraySet::iterator(self : ArraySet[E]) -> @JavaUtil.Iterator[E]? {
  let value = m_array_set__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_array_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"<init>", b"()V", false,
)

///|
/// Create a new empty ArraySet.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#ArraySet()>
pub fn[E] ArraySet::new() -> ArraySet[E] {
  let made = m_array_set__new.invoke_new_0()
  match made {
    Some(obj) => ArraySet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArraySet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_set__new_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"<init>", b"([Ljava/lang/Object;)V", false,
)

///|
/// Create a new ArraySet with items from the given array
/// signature: ([TE;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#ArraySet(java.lang.Object[])>
pub fn[E] ArraySet::new_array_object(
  array : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> ArraySet[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match array {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let made = m_array_set__new_array_object.invoke_new_obj(held0)
  match made {
    Some(obj) => ArraySet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArraySet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ArraySet::new_array_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_array_set__new_array_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"<init>", b"(Landroid/util/ArraySet;)V", false,
)

///|
/// Create a new ArraySet with the mappings from the given ArraySet.
/// signature: (Landroid/util/ArraySet<TE;>;)V
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#ArraySet(android.util.ArraySet)>
pub fn[E, T : IsArraySet] ArraySet::new_array_set(set : T) -> ArraySet[E] {
  let made = m_array_set__new_array_set.invoke_new_obj(
    set.as_array_set().as_jobject(),
  )
  match made {
    Some(obj) => ArraySet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArraySet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_set__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Create a new ArraySet with items from the given collection.
/// signature: (Ljava/util/Collection<+TE;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#ArraySet(java.util.Collection)>
pub fn[E, T : @JavaUtil.IsCollection] ArraySet::new_collection(
  set : T,
) -> ArraySet[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_array_set__new_collection.invoke_new_obj(
    set.as_collection().as_jobject(),
  )
  match made {
    Some(obj) => ArraySet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArraySet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ArraySet::new_collection_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_array_set__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"<init>", b"(I)V", false,
)

///|
/// Create a new ArraySet with a given initial capacity.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#ArraySet(int)>
pub fn[E] ArraySet::new_int(capacity : Int32) -> ArraySet[E] {
  let made = m_array_set__new_int.invoke_new_i32(capacity)
  match made {
    Some(obj) => ArraySet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArraySet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_set__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the specified object from this set.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] ArraySet::remove(
  self : ArraySet[E],
  object : T,
) -> Bool {
  let value = m_array_set__remove.invoke_bool_obj(
    self.0,
    object.as_object().as_jobject(),
  )
  value
}

///|
let m_array_set__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"removeAll", b"(Landroid/util/ArraySet;)Z", false,
)

///|
/// Perform a `#remove(Object)` of all values in array
/// signature: (Landroid/util/ArraySet<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#removeAll(android.util.ArraySet)>
pub fn[E, T : IsArraySet] ArraySet::remove_all(
  self : ArraySet[E],
  array : T,
) -> Bool {
  let value = m_array_set__remove_all.invoke_bool_obj(
    self.0,
    array.as_array_set().as_jobject(),
  )
  value
}

///|
let m_array_set__remove_all_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Remove all values in the array set that exist in the given collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#removeAll(java.util.Collection)>
pub fn[E, T : @JavaUtil.IsCollection] ArraySet::remove_all_collection(
  self : ArraySet[E],
  collection : T,
) -> Bool {
  let value = m_array_set__remove_all_collection.invoke_bool_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_set__remove_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"removeAt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Remove the key/value mapping at the given index.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#removeAt(int)>
pub fn[E : @JniRuntime.JavaObject] ArraySet::remove_at(
  self : ArraySet[E],
  index : Int32,
) -> E? {
  let value = m_array_set__remove_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_array_set__remove_if : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"removeIf", b"(Ljava/util/function/Predicate;)Z", false,
)

///|
/// Removes all values that satisfy the predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] ArraySet::remove_if(
  self : ArraySet[E],
  filter : T,
) -> Bool {
  let value = m_array_set__remove_if.invoke_bool_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  value
}

///|
let m_array_set__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Remove all values in the array set that do not exist in the given collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#retainAll(java.util.Collection)>
pub fn[E, T : @JavaUtil.IsCollection] ArraySet::retain_all(
  self : ArraySet[E],
  collection : T,
) -> Bool {
  let value = m_array_set__retain_all.invoke_bool_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
  value
}

///|
let m_array_set__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"size", b"()I", false,
)

///|
/// Return the number of items in this array map.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#size()>
pub fn[E] ArraySet::size(self : ArraySet[E]) -> Int32 {
  let value = m_array_set__size.invoke_i32_0(self.0)
  value
}

///|
let m_array_set__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#toArray()>
pub fn[E] ArraySet::to_array(
  self : ArraySet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let value = m_array_set__to_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_array_set__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#toArray(java.lang.Object[])>
pub fn[E] ArraySet::to_array_array_object(
  self : ArraySet[E],
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let value = m_array_set__to_array_array_object.invoke_obj_obj(
    self.0,
    array.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_array_set__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// This implementation composes a string by iterating over its values.
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#toString()>
pub fn[E] ArraySet::to_string_(self : ArraySet[E]) -> String? {
  let value = m_array_set__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_array_set__value_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/ArraySet", b"valueAt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Return the value at the given index in the array.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/android/util/ArraySet#valueAt(int)>
pub fn[E : @JniRuntime.JavaObject] ArraySet::value_at(
  self : ArraySet[E],
  index : Int32,
) -> E? {
  let value = m_array_set__value_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] ArraySet::cast(obj : T) -> ArraySet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] ArraySet::to_array_int_function(
  self : ArraySet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : @JavaUtil.Collection[E] = @JavaUtil.Collection::from_jobject(
    self.0,
  )
  super_.to_array_int_function(generator)
}

///|
/// Creates a `Spliterator` over the elements in this collection.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#spliterator()>
pub fn[E] ArraySet::spliterator(self : ArraySet[E]) -> @JavaUtil.Spliterator[E] {
  let super_ : @JavaUtil.Collection[E] = @JavaUtil.Collection::from_jobject(
    self.0,
  )
  super_.spliterator()
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] ArraySet::stream(self : ArraySet[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : @JavaUtil.Collection[E] = @JavaUtil.Collection::from_jobject(
    self.0,
  )
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] ArraySet::parallel_stream(
  self : ArraySet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : @JavaUtil.Collection[E] = @JavaUtil.Collection::from_jobject(
    self.0,
  )
  super_.parallel_stream()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] ArraySet::iter(
  self : ArraySet[E],
) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
