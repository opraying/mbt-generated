///|
/// A collection that contains no duplicate elements.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Collection<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Set>
/// java: java.util.Set
pub struct Set[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Set[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Set[E] with fn from_jobject(obj) {
  Set(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Set[E] with fn static_class_name() {
  Some(b"java/util/Set")
}

///|
pub impl[E] Eq for Set[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Set[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Set[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Set with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Set with Eq::{equal, not_equal}

///|
pub extend Set with Hash::{hash_combine, hash}

///|
pub extend Set with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Set[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Set", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Set with @debug.Debug::{to_repr}

///|
pub(open) trait IsSet {
  fn as_set(Self) -> Set[@JniRuntime.JObject]
}

///|
pub impl[E] IsSet for Set[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend Set with IsSet::{as_set}

///|
pub impl[E] @JavaLang.IsIterable for Set[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend Set with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for Set[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Set with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsCollection for Set[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend Set with IsCollection::{as_collection}

///|
let m_set__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"add", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Adds the specified element to this set if it is not already present (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::add(self : Set[E], e : E) -> Bool {
  let value = m_set__add.invoke_bool_obj(self.0, e.as_jobject())
  value
}

///|
let m_set__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"addAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Adds all of the elements in the specified collection to this set if they're not already present (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] Set::add_all(self : Set[E], c : T) -> Bool {
  let value = m_set__add_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_set__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"clear", b"()V", false,
)

///|
/// Removes all of the elements from this set (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#clear()>
pub fn[E] Set::clear(self : Set[E]) -> Unit {
  m_set__clear.invoke_void_0(self.0)
}

///|
let m_set__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if this set contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Set#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Set::contains(self : Set[E], o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_set__contains.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_set__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"containsAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Returns `true` if this set contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] Set::contains_all(self : Set[E], c : T) -> Bool {
  let value = m_set__contains_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_set__copy_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"copyOf", b"(Ljava/util/Collection;)Ljava/util/Set;", true,
)

///|
/// Returns an unmodifiable Set containing the elements of the given Collection.
/// signature: <E:Ljava/lang/Object;>(Ljava/util/Collection<+TE;>;)Ljava/util/Set<TE;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#copyOf(java.util.Collection)>
pub fn[T : IsCollection] Set::copy_of(
  coll : T,
) -> Set[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_set__copy_of.invoke_static_obj_obj(
    coll.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::copy_of_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_set__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/Set#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Set::equals(self : Set[E], o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_set__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_set__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#hashCode()>
pub fn[E] Set::hash_code(self : Set[E]) -> Int32 {
  let value = m_set__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_set__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this set contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Set#isEmpty()>
pub fn[E] Set::is_empty(self : Set[E]) -> Bool {
  let value = m_set__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_set__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator over the elements in this set.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Set#iterator()>
pub fn[E] Set::iterator(self : Set[E]) -> Iterator[E] {
  let value = m_set__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Iterator::from_jobject(obj)
  }
}

///|
let m_set__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"()Ljava/util/Set;", true,
)

///|
/// Returns an unmodifiable set containing zero elements.
/// signature: <E:Ljava/lang/Object;>()Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of()>
pub fn[E] Set::of() -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_set__of.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"([Ljava/lang/Object;)Ljava/util/Set;", true,
)

///|
/// Returns an unmodifiable set containing an arbitrary number of elements.
/// signature: <E:Ljava/lang/Object;>([TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object[])>
pub fn Set::of_array_object(
  elements : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Set[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_set__of_array_object.invoke_static_obj_obj(
    elements.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_array_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;)Ljava/util/Set;", true,
)

///|
/// Returns an unmodifiable set containing one element.
/// signature: <E:Ljava/lang/Object;>(TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object(
  e1 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_set__of_object.invoke_static_obj_obj(e1.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing two elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object(
  e1 : E,
  e2 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object.borrow_args(2)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let value = m_set__of_object_object.invoke_static_obj(args)
  m_set__of_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing three elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object.borrow_args(3)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let value = m_set__of_object_object_object.invoke_static_obj(args)
  m_set__of_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing four elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object_object.borrow_args(4)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let value = m_set__of_object_object_object_object.invoke_static_obj(args)
  m_set__of_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing five elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object_object_object.borrow_args(5)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let value = m_set__of_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_set__of_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing six elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object_object_object_object.borrow_args(6)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let value = m_set__of_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_set__of_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing seven elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object_object_object_object_object.borrow_args(
    7,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let value = m_set__of_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_set__of_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing eight elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
  e8 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object_object_object_object_object_object.borrow_args(
    8,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let held7 = e8.as_jobject()
  args.set_obj(7, held7)
  let value = m_set__of_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_set__of_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing nine elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
  e8 : E,
  e9 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object_object_object_object_object_object_object.borrow_args(
    9,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let held7 = e8.as_jobject()
  args.set_obj(7, held7)
  let held8 = e9.as_jobject()
  args.set_obj(8, held8)
  let value = m_set__of_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_set__of_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__of_object_object_object_object_object_object_object_object_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"of", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;",
  true,
)

///|
/// Returns an unmodifiable set containing ten elements.
/// signature: <E:Ljava/lang/Object;>(TE;TE;TE;TE;TE;TE;TE;TE;TE;TE;)Ljava/util/Set<TE;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Set#of(java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] Set::of_object_object_object_object_object_object_object_object_object_object(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
  e6 : E,
  e7 : E,
  e8 : E,
  e9 : E,
  e10 : E,
) -> Set[E] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_set__of_object_object_object_object_object_object_object_object_object_object.borrow_args(
    10,
  )
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let held4 = e5.as_jobject()
  args.set_obj(4, held4)
  let held5 = e6.as_jobject()
  args.set_obj(5, held5)
  let held6 = e7.as_jobject()
  args.set_obj(6, held6)
  let held7 = e8.as_jobject()
  args.set_obj(7, held7)
  let held8 = e9.as_jobject()
  args.set_obj(8, held8)
  let held9 = e10.as_jobject()
  args.set_obj(9, held9)
  let value = m_set__of_object_object_object_object_object_object_object_object_object_object.invoke_static_obj(
    args,
  )
  m_set__of_object_object_object_object_object_object_object_object_object_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  match value {
    None => {
      @JniRuntime.abort_null()
      Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Set::from_jobject(obj)
  }
}

///|
pub fn Set::of_object_object_object_object_object_object_object_object_object_object_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_set__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"remove", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Removes the specified element from this set if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] Set::remove(self : Set[E], o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_set__remove.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_set__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"removeAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] Set::remove_all(self : Set[E], c : T) -> Bool {
  let value = m_set__remove_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_set__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"retainAll", b"(Ljava/util/Collection;)Z", false,
)

///|
/// Retains only the elements in this set that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] Set::retain_all(self : Set[E], c : T) -> Bool {
  let value = m_set__retain_all.invoke_bool_obj(
    self.0,
    c.as_collection().as_jobject(),
  )
  value
}

///|
let m_set__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"size", b"()I", false,
)

///|
/// Returns the number of elements in this set (its cardinality).
/// Docs: <https://developer.android.com/reference/java/util/Set#size()>
pub fn[E] Set::size(self : Set[E]) -> Int32 {
  let value = m_set__size.invoke_i32_0(self.0)
  value
}

///|
let m_set__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"spliterator", b"()Ljava/util/Spliterator;", false,
)

///|
/// Creates a `Spliterator` over the elements in this set.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Set#spliterator()>
pub fn[E] Set::spliterator(self : Set[E]) -> Spliterator[E] {
  let value = m_set__spliterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spliterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spliterator::from_jobject(obj)
  }
}

///|
let m_set__to_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"toArray", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray()>
pub fn[E] Set::to_array(
  self : Set[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_set__to_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_set__to_array_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Set", b"toArray", b"([Ljava/lang/Object;)[Ljava/lang/Object;", false,
)

///|
/// Returns an array containing all of the elements in this set; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray(java.lang.Object[])>
pub fn[E] Set::to_array_array_object(
  self : Set[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let value = m_set__to_array_array_object.invoke_obj_obj(
    self.0,
    a.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Set::cast(obj : T) -> Set[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] Set::to_array_int_function(
  self : Set[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] Set::remove_if(
  self : Set[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] Set::stream(self : Set[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] Set::parallel_stream(self : Set[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] Set::for_each(
  self : Set[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Set::iter(self : Set[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
