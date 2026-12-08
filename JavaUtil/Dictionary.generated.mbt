///|
/// The `Dictionary` class is the abstract parent of any class, such as `Hashtable`, which maps keys to values.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Dictionary>
/// java: java.util.Dictionary
pub struct Dictionary[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for Dictionary[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for Dictionary[K, V] with fn from_jobject(
  obj,
) {
  Dictionary(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for Dictionary[K, V] with fn static_class_name() {
  Some(b"java/util/Dictionary")
}

///|
pub impl[K, V] Eq for Dictionary[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for Dictionary[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for Dictionary[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Dictionary with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Dictionary with Eq::{equal, not_equal}

///|
pub extend Dictionary with Hash::{hash_combine, hash}

///|
pub extend Dictionary with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for Dictionary[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("Dictionary", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Dictionary with @debug.Debug::{to_repr}

///|
pub(open) trait IsDictionary {
  fn as_dictionary(Self) -> Dictionary[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsDictionary for Dictionary[K, V] with fn as_dictionary(self) {
  Dictionary::from_jobject(self.0)
}

///|
pub extend Dictionary with IsDictionary::{as_dictionary}

///|
pub impl[K, V] @JavaLang.IsObject for Dictionary[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Dictionary with @JavaLang.IsObject::{as_object}

///|
let m_dictionary__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"elements", b"()Ljava/util/Enumeration;", false,
)

///|
/// Returns an enumeration of the values in this dictionary.
/// signature: ()Ljava/util/Enumeration<TV;>;
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#elements()>
pub fn[K, V] Dictionary::elements(self : Dictionary[K, V]) -> Enumeration[V]? {
  let value = m_dictionary__elements.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_dictionary__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Returns the value to which the key is mapped in this dictionary.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#get(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Dictionary::get(
  self : Dictionary[K, V],
  key : T,
) -> V? {
  let value = m_dictionary__get.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_dictionary__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"isEmpty", b"()Z", false,
)

///|
/// Tests if this dictionary maps no keys to value.
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#isEmpty()>
pub fn[K, V] Dictionary::is_empty(self : Dictionary[K, V]) -> Bool {
  let value = m_dictionary__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_dictionary__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"keys", b"()Ljava/util/Enumeration;", false,
)

///|
/// Returns an enumeration of the keys in this dictionary.
/// signature: ()Ljava/util/Enumeration<TK;>;
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#keys()>
pub fn[K, V] Dictionary::keys(self : Dictionary[K, V]) -> Enumeration[K]? {
  let value = m_dictionary__keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_dictionary__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#Dictionary()>
pub fn[K, V] Dictionary::new() -> Dictionary[K, V] {
  let made = m_dictionary__new.invoke_new_0()
  match made {
    Some(obj) => Dictionary::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Dictionary::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dictionary__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Maps the specified `key` to the specified `value` in this dictionary.
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#put(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Dictionary::put(
  self : Dictionary[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_dictionary__put.invoke_obj_obj_obj(
    self.0,
    key.as_jobject(),
    value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_dictionary__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Removes the `key` (and its corresponding `value`) from this dictionary.
/// signature: (Ljava/lang/Object;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#remove(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject, T : @JavaLang.IsObject] Dictionary::remove(
  self : Dictionary[K, V],
  key : T,
) -> V? {
  let value = m_dictionary__remove.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_dictionary__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Dictionary", b"size", b"()I", false,
)

///|
/// Returns the number of entries (distinct keys) in this dictionary.
/// Docs: <https://developer.android.com/reference/java/util/Dictionary#size()>
pub fn[K, V] Dictionary::size(self : Dictionary[K, V]) -> Int32 {
  let value = m_dictionary__size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] Dictionary::cast(
  obj : T,
) -> Dictionary[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}
