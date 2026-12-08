///|
/// A map entry (key-value pair).
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry>
/// java: java.util.Map$Entry
pub struct Map_Entry[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for Map_Entry[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for Map_Entry[K, V] with fn from_jobject(
  obj,
) {
  Map_Entry(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for Map_Entry[K, V] with fn static_class_name() {
  Some(b"java/util/Map$Entry")
}

///|
pub impl[K, V] Eq for Map_Entry[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for Map_Entry[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for Map_Entry[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Map_Entry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Map_Entry with Eq::{equal, not_equal}

///|
pub extend Map_Entry with Hash::{hash_combine, hash}

///|
pub extend Map_Entry with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for Map_Entry[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("Map_Entry", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Map_Entry with @debug.Debug::{to_repr}

///|
pub(open) trait IsMap_Entry {
  fn as_map_entry(Self) -> Map_Entry[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsMap_Entry for Map_Entry[K, V] with fn as_map_entry(self) {
  Map_Entry::from_jobject(self.0)
}

///|
pub extend Map_Entry with IsMap_Entry::{as_map_entry}

///|
pub impl[K, V] @JavaLang.IsObject for Map_Entry[K, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Map_Entry with @JavaLang.IsObject::{as_object}

///|
let m_map_entry__comparing_by_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"comparingByKey", b"()Ljava/util/Comparator;", true,
)

///|
/// Returns a comparator that compares `Map.Entry` in natural order on key.
/// signature: <K::Ljava/lang/Comparable<-TK;>;V:Ljava/lang/Object;>()Ljava/util/Comparator<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#comparingByKey()>
pub fn[K, V] Map_Entry::comparing_by_key() -> Comparator[Map_Entry[K, V]] {
  let value = m_map_entry__comparing_by_key.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Comparator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Comparator::from_jobject(obj)
  }
}

///|
let m_map_entry__comparing_by_key_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"comparingByKey", b"(Ljava/util/Comparator;)Ljava/util/Comparator;",
  true,
)

///|
/// Returns a comparator that compares `Map.Entry` by key using the given `Comparator`.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Comparator<-TK;>;)Ljava/util/Comparator<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#comparingByKey(java.util.Comparator)>
pub fn[T : IsComparator] Map_Entry::comparing_by_key_comparator(
  cmp : T,
) -> Comparator[Map_Entry[@JniRuntime.JObject, @JniRuntime.JObject]] {
  let value = m_map_entry__comparing_by_key_comparator.invoke_static_obj_obj(
    cmp.as_comparator().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Comparator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Comparator::from_jobject(obj)
  }
}

///|
let m_map_entry__comparing_by_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"comparingByValue", b"()Ljava/util/Comparator;", true,
)

///|
/// Returns a comparator that compares `Map.Entry` in natural order on value.
/// signature: <K:Ljava/lang/Object;V::Ljava/lang/Comparable<-TV;>;>()Ljava/util/Comparator<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#comparingByValue()>
pub fn[K, V] Map_Entry::comparing_by_value() -> Comparator[Map_Entry[K, V]] {
  let value = m_map_entry__comparing_by_value.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Comparator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Comparator::from_jobject(obj)
  }
}

///|
let m_map_entry__comparing_by_value_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"comparingByValue", b"(Ljava/util/Comparator;)Ljava/util/Comparator;",
  true,
)

///|
/// Returns a comparator that compares `Map.Entry` by value using the given `Comparator`.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Comparator<-TV;>;)Ljava/util/Comparator<Ljava/util/Map$Entry<TK;TV;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#comparingByValue(java.util.Comparator)>
pub fn[T : IsComparator] Map_Entry::comparing_by_value_comparator(
  cmp : T,
) -> Comparator[Map_Entry[@JniRuntime.JObject, @JniRuntime.JObject]] {
  let value = m_map_entry__comparing_by_value_comparator.invoke_static_obj_obj(
    cmp.as_comparator().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Comparator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Comparator::from_jobject(obj)
  }
}

///|
let m_map_entry__copy_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"copyOf", b"(Ljava/util/Map$Entry;)Ljava/util/Map$Entry;",
  true,
)

///|
/// Returns a copy of the given `Map.Entry`.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Map$Entry<+TK;+TV;>;)Ljava/util/Map$Entry<TK;TV;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#copyOf(java.util.Map.Entry)>
pub fn[T : IsMap_Entry] Map_Entry::copy_of(
  e : T,
) -> Map_Entry[@JniRuntime.JObject, @JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_map_entry__copy_of.invoke_static_obj_obj(
    e.as_map_entry().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Map_Entry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Map_Entry::from_jobject(obj)
  }
}

///|
pub fn Map_Entry::copy_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_map_entry__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this entry for equality.
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#equals(java.lang.Object)>
pub fn[K, V, T : @JavaLang.IsObject] Map_Entry::equals(
  self : Map_Entry[K, V],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_map_entry__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_map_entry__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this map entry.
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#hashCode()>
pub fn[K, V] Map_Entry::hash_code(self : Map_Entry[K, V]) -> Int32 {
  let value = m_map_entry__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_map_entry__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"getKey", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the key corresponding to this entry.
/// signature: ()TK;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#getKey()>
pub fn[K : @JniRuntime.JavaObject, V] Map_Entry::key(
  self : Map_Entry[K, V],
) -> K? {
  let value = m_map_entry__key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(K::from_jobject(obj))
  }
}

///|
let m_map_entry__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"setValue", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Replaces the value corresponding to this entry with the specified value (optional operation).
/// signature: (TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#setValue(java.lang.Object)>
pub fn[K, V : @JniRuntime.JavaObject] Map_Entry::set_value(
  self : Map_Entry[K, V],
  value : V,
) -> V? {
  let value = m_map_entry__set_value.invoke_obj_obj(self.0, value.as_jobject())
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_map_entry__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Map$Entry", b"getValue", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the value corresponding to this entry.
/// signature: ()TV;
/// Docs: <https://developer.android.com/reference/java/util/Map.Entry#getValue()>
pub fn[K, V : @JniRuntime.JavaObject] Map_Entry::value(
  self : Map_Entry[K, V],
) -> V? {
  let value = m_map_entry__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] Map_Entry::cast(
  obj : T,
) -> Map_Entry[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.util.Map$Entry`.
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Map_Entry::implement(
  key? : () -> K? raise?,
  value? : () -> V? raise?,
  set_value? : (V?) -> V? raise?,
) -> Map_Entry[K, V] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Map$Entry"], (
    __sig,
    __args,
  ) => {
    if __sig == "getKey()Ljava/lang/Object;" {
      match key {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "getValue()Ljava/lang/Object;" {
      match value {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "setValue(Ljava/lang/Object;)Ljava/lang/Object;" &&
      __args.length() >= 1 {
      match set_value {
        None => None
        Some(__cb) => {
          let __a0 : V? = match __args[0] {
            None => None
            Some(obj) => Some(V::from_jobject(obj))
          }
          match __cb(__a0) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else {
      None
    }
  })
  Map_Entry::from_jobject(__proxy)
}
