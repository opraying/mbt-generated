///|
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap>
/// java: androidx.lifecycle.FastSafeIterableMap
pub struct FastSafeIterableMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for FastSafeIterableMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for FastSafeIterableMap[K, V] with fn from_jobject(
  obj,
) {
  FastSafeIterableMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for FastSafeIterableMap[K, V] with fn static_class_name() {
  Some(b"androidx/lifecycle/FastSafeIterableMap")
}

///|
pub impl[K, V] Eq for FastSafeIterableMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for FastSafeIterableMap[K, V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for FastSafeIterableMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FastSafeIterableMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FastSafeIterableMap with Eq::{equal, not_equal}

///|
pub extend FastSafeIterableMap with Hash::{hash_combine, hash}

///|
pub extend FastSafeIterableMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for FastSafeIterableMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FastSafeIterableMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FastSafeIterableMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsFastSafeIterableMap {
  fn as_fast_safe_iterable_map(Self) -> FastSafeIterableMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsFastSafeIterableMap for FastSafeIterableMap[K, V] with fn as_fast_safe_iterable_map(
  self,
) {
  FastSafeIterableMap::from_jobject(self.0)
}

///|
pub extend FastSafeIterableMap with IsFastSafeIterableMap::{
  as_fast_safe_iterable_map,
}

///|
pub impl[K, V] @JavaLang.IsObject for FastSafeIterableMap[K, V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FastSafeIterableMap with @JavaLang.IsObject::{as_object}

///|
let m_fast_safe_iterable_map__ceil : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"ceil", b"(Ljava/lang/Object;)Ljava/util/Map$Entry;",
  false,
)

///|
/// signature: (TK;)Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#ceil(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] FastSafeIterableMap::ceil(
  self : FastSafeIterableMap[K, V],
  key : K,
) -> @JavaUtil.Map_Entry[K, V]? {
  let value = m_fast_safe_iterable_map__ceil.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map_Entry::from_jobject(obj))
  }
}

///|
let m_fast_safe_iterable_map__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"contains", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// signature: (TK;)Z
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#contains(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V] FastSafeIterableMap::contains(
  self : FastSafeIterableMap[K, V],
  key : K,
) -> Bool {
  let value = m_fast_safe_iterable_map__contains.invoke_bool_obj(
    self.0,
    key.as_jobject(),
  )
  value
}

///|
let m_fast_safe_iterable_map__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"first", b"()Ljava/util/Map$Entry;",
  false,
)

///|
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#first()>
pub fn[K, V] FastSafeIterableMap::first(
  self : FastSafeIterableMap[K, V],
) -> @JavaUtil.Map_Entry[K, V] {
  let value = m_fast_safe_iterable_map__first.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map_Entry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map_Entry::from_jobject(obj)
  }
}

///|
let m_fast_safe_iterable_map__for_each_reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"forEachReversed", b"(Lkotlin/jvm/functions/Function1;)V",
  false,
)

///|
/// signature: (Lkotlin/jvm/functions/Function1<-Ljava/util/Map$Entry<+TK;+TV;>;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#forEachReversed(kotlin.jvm.functions.Function1)>
pub fn[K, V, T : @KotlinJvmFunctions.IsFunction1] FastSafeIterableMap::for_each_reversed(
  self : FastSafeIterableMap[K, V],
  action : T,
) -> Unit {
  m_fast_safe_iterable_map__for_each_reversed.invoke_void_obj(
    self.0,
    action.as_function1().as_jobject(),
  )
}

///|
let m_fast_safe_iterable_map__for_each_with_additions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"forEachWithAdditions", b"(Lkotlin/jvm/functions/Function1;)V",
  false,
)

///|
/// signature: (Lkotlin/jvm/functions/Function1<-Ljava/util/Map$Entry<+TK;+TV;>;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#forEachWithAdditions(kotlin.jvm.functions.Function1)>
pub fn[K, V, T : @KotlinJvmFunctions.IsFunction1] FastSafeIterableMap::for_each_with_additions(
  self : FastSafeIterableMap[K, V],
  action : T,
) -> Unit {
  m_fast_safe_iterable_map__for_each_with_additions.invoke_void_obj(
    self.0,
    action.as_function1().as_jobject(),
  )
}

///|
let m_fast_safe_iterable_map__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"last", b"()Ljava/util/Map$Entry;",
  false,
)

///|
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#last()>
pub fn[K, V] FastSafeIterableMap::last(
  self : FastSafeIterableMap[K, V],
) -> @JavaUtil.Map_Entry[K, V] {
  let value = m_fast_safe_iterable_map__last.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map_Entry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map_Entry::from_jobject(obj)
  }
}

///|
let m_fast_safe_iterable_map__last_or_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"lastOrNull", b"()Ljava/util/Map$Entry;",
  false,
)

///|
/// signature: ()Ljava/util/Map$Entry<TK;TV;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#lastOrNull()>
pub fn[K, V] FastSafeIterableMap::last_or_null(
  self : FastSafeIterableMap[K, V],
) -> @JavaUtil.Map_Entry[K, V]? {
  let value = m_fast_safe_iterable_map__last_or_null.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map_Entry::from_jobject(obj))
  }
}

///|
let m_fast_safe_iterable_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#FastSafeIterableMap()>
pub fn[K, V] FastSafeIterableMap::new() -> FastSafeIterableMap[K, V] {
  let made = m_fast_safe_iterable_map__new.invoke_new_0()
  match made {
    Some(obj) => FastSafeIterableMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FastSafeIterableMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fast_safe_iterable_map__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"putIfAbsent", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (TK;TV;)TV;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] FastSafeIterableMap::put_if_absent(
  self : FastSafeIterableMap[K, V],
  key : K,
  value : V,
) -> V? {
  let value = m_fast_safe_iterable_map__put_if_absent.invoke_obj_obj_obj(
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
let m_fast_safe_iterable_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (TK;)TV;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#remove(java.lang.Object)>
pub fn[K : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] FastSafeIterableMap::remove(
  self : FastSafeIterableMap[K, V],
  key : K,
) -> V? {
  let value = m_fast_safe_iterable_map__remove.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_fast_safe_iterable_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FastSafeIterableMap", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FastSafeIterableMap#size()>
pub fn[K, V] FastSafeIterableMap::size(
  self : FastSafeIterableMap[K, V],
) -> Int32 {
  let value = m_fast_safe_iterable_map__size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, K, V] FastSafeIterableMap::cast(
  obj : T,
) -> FastSafeIterableMap[K, V]? {
  @JniRuntime.cast(obj.as_jobject())
}
