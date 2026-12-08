///|
/// An Entry maintaining a key and a value.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Map$Entry<TK;TV;>;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry>
/// java: java.util.AbstractMap$SimpleEntry
pub struct AbstractMap_SimpleEntry[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for AbstractMap_SimpleEntry[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for AbstractMap_SimpleEntry[K, V] with fn from_jobject(
  obj,
) {
  AbstractMap_SimpleEntry(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for AbstractMap_SimpleEntry[K, V] with fn static_class_name() {
  Some(b"java/util/AbstractMap$SimpleEntry")
}

///|
pub impl[K, V] Eq for AbstractMap_SimpleEntry[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for AbstractMap_SimpleEntry[K, V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for AbstractMap_SimpleEntry[K, V] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractMap_SimpleEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractMap_SimpleEntry with Eq::{equal, not_equal}

///|
pub extend AbstractMap_SimpleEntry with Hash::{hash_combine, hash}

///|
pub extend AbstractMap_SimpleEntry with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for AbstractMap_SimpleEntry[K, V] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AbstractMap_SimpleEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractMap_SimpleEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractMap_SimpleEntry {
  fn as_abstract_map_simple_entry(Self) -> AbstractMap_SimpleEntry[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsAbstractMap_SimpleEntry for AbstractMap_SimpleEntry[K, V] with fn as_abstract_map_simple_entry(
  self,
) {
  AbstractMap_SimpleEntry::from_jobject(self.0)
}

///|
pub extend AbstractMap_SimpleEntry with IsAbstractMap_SimpleEntry::{
  as_abstract_map_simple_entry,
}

///|
pub impl[K, V] @JavaIo.IsSerializable for AbstractMap_SimpleEntry[K, V] with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AbstractMap_SimpleEntry with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl[K, V] @JavaLang.IsObject for AbstractMap_SimpleEntry[K, V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractMap_SimpleEntry with @JavaLang.IsObject::{as_object}

///|
pub impl[K, V] IsMap_Entry for AbstractMap_SimpleEntry[K, V] with fn as_map_entry(
  self,
) {
  Map_Entry::from_jobject(self.0)
}

///|
pub extend AbstractMap_SimpleEntry with IsMap_Entry::{as_map_entry}

///|
let m_abstract_map_simple_entry__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this entry for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] AbstractMap_SimpleEntry::equals(
  self : AbstractMap_SimpleEntry[K, V],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_abstract_map_simple_entry__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_abstract_map_simple_entry__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this map entry.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#hashCode()>
pub fn[K, V] AbstractMap_SimpleEntry::hash_code(
  self : AbstractMap_SimpleEntry[K, V],
) -> Int32 {
  let value = m_abstract_map_simple_entry__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_map_simple_entry__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"getKey", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the key corresponding to this entry.
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#getKey()>
pub fn[K : @JniRuntime.JavaObject, V] AbstractMap_SimpleEntry::key(
  self : AbstractMap_SimpleEntry[K, V],
) -> K? {
  let value = m_abstract_map_simple_entry__key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_abstract_map_simple_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"<init>", b"(Ljava/util/Map$Entry;)V", false,
)

///|
/// Creates an entry representing the same mapping as the specified entry.
/// signature: (Ljava/util/Map$Entry<+TK;+TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#SimpleEntry(java.util.Map.Entry)>
pub fn[K, V, T : IsMap_Entry] AbstractMap_SimpleEntry::new(
  entry : T,
) -> AbstractMap_SimpleEntry[K, V] {
  let made = m_abstract_map_simple_entry__new.invoke_new_obj(
    entry.as_map_entry().as_jobject(),
  )
  match made {
    Some(obj) => AbstractMap_SimpleEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractMap_SimpleEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_map_simple_entry__new_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"<init>", b"(Ljava/lang/Object;Ljava/lang/Object;)V",
  false,
)

///|
/// Creates an entry representing a mapping from the specified key to the specified value.
/// signature: (TK;TV;)V
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#SimpleEntry(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] AbstractMap_SimpleEntry::new_object_object(
  key : K,
  value : V,
) -> AbstractMap_SimpleEntry[K, V] {
  let args = m_abstract_map_simple_entry__new_object_object.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let made = m_abstract_map_simple_entry__new_object_object.invoke_new(args)
  m_abstract_map_simple_entry__new_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AbstractMap_SimpleEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractMap_SimpleEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_map_simple_entry__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"setValue", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Replaces the value corresponding to this entry with the specified value.
/// signature: (TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#setValue(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject] AbstractMap_SimpleEntry::set_value(
  self : AbstractMap_SimpleEntry[K, V],
  value : V,
) -> V? {
  let value = m_abstract_map_simple_entry__set_value.invoke_obj_obj(
    self.0,
    value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_abstract_map_simple_entry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a String representation of this map entry.
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#toString()>
pub fn[K, V] AbstractMap_SimpleEntry::to_string_(
  self : AbstractMap_SimpleEntry[K, V],
) -> String {
  let value = m_abstract_map_simple_entry__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_abstract_map_simple_entry__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/AbstractMap$SimpleEntry", b"getValue", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the value corresponding to this entry.
/// signature: ()TV;
/// Docs: <https://developer.android.com/reference/java/util/AbstractMap.SimpleEntry#getValue()>
pub fn[K, V : @JniRuntime.JavaObject] AbstractMap_SimpleEntry::value(
  self : AbstractMap_SimpleEntry[K, V],
) -> V? {
  let value = m_abstract_map_simple_entry__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] AbstractMap_SimpleEntry::cast(
  obj : T,
) -> AbstractMap_SimpleEntry[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}
