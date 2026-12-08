///|
/// A specialized `Set` implementation for use with enum types.
/// signature: <E:Ljava/lang/Enum<TE;>;>Ljava/util/AbstractSet<TE;>;Ljava/lang/Cloneable;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet>
/// java: java.util.EnumSet
pub struct EnumSet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for EnumSet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for EnumSet[E] with fn from_jobject(obj) {
  EnumSet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for EnumSet[E] with fn static_class_name() {
  Some(b"java/util/EnumSet")
}

///|
pub impl[E] Eq for EnumSet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for EnumSet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for EnumSet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EnumSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EnumSet with Eq::{equal, not_equal}

///|
pub extend EnumSet with Hash::{hash_combine, hash}

///|
pub extend EnumSet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for EnumSet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("EnumSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EnumSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnumSet {
  fn as_enum_set(Self) -> EnumSet[@JniRuntime.JObject]
}

///|
pub impl[E] IsEnumSet for EnumSet[E] with fn as_enum_set(self) {
  EnumSet::from_jobject(self.0)
}

///|
pub extend EnumSet with IsEnumSet::{as_enum_set}

///|
pub impl[E] @JavaIo.IsSerializable for EnumSet[E] with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend EnumSet with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl[E] @JavaLang.IsCloneable for EnumSet[E] with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend EnumSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl[E] @JavaLang.IsIterable for EnumSet[E] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend EnumSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[E] @JavaLang.IsObject for EnumSet[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EnumSet with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsAbstractCollection for EnumSet[E] with fn as_abstract_collection(
  self,
) {
  AbstractCollection::from_jobject(self.0)
}

///|
pub extend EnumSet with IsAbstractCollection::{as_abstract_collection}

///|
pub impl[E] IsAbstractSet for EnumSet[E] with fn as_abstract_set(self) {
  AbstractSet::from_jobject(self.0)
}

///|
pub extend EnumSet with IsAbstractSet::{as_abstract_set}

///|
pub impl[E] IsCollection for EnumSet[E] with fn as_collection(self) {
  Collection::from_jobject(self.0)
}

///|
pub extend EnumSet with IsCollection::{as_collection}

///|
pub impl[E] IsSet for EnumSet[E] with fn as_set(self) {
  Set::from_jobject(self.0)
}

///|
pub extend EnumSet with IsSet::{as_set}

///|
let m_enum_set__all_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"allOf", b"(Ljava/lang/Class;)Ljava/util/EnumSet;", true,
)

///|
/// Creates an enum set containing all of the elements in the specified element type.
/// signature: <E:Ljava/lang/Enum<TE;>;>(Ljava/lang/Class<TE;>;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#allOf(java.lang.Class)>
pub fn[E] EnumSet::all_of(element_type : @JavaLang.Class[E]) -> EnumSet[E]? {
  let value = m_enum_set__all_of.invoke_static_obj_obj(
    element_type.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"clone", b"()Ljava/util/EnumSet;", false,
)

///|
/// Returns a copy of this set.
/// signature: ()Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#clone()>
pub fn[E] EnumSet::clone(self : EnumSet[E]) -> EnumSet[E]? {
  let value = m_enum_set__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__complement_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"complementOf", b"(Ljava/util/EnumSet;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set with the same element type as the specified enum set, initially containing all the elements of this type that are not contained in the specified set.
/// signature: <E:Ljava/lang/Enum<TE;>;>(Ljava/util/EnumSet<TE;>;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#complementOf(java.util.EnumSet)>
pub fn[E] EnumSet::complement_of(s : EnumSet[E]) -> EnumSet[E]? {
  let value = m_enum_set__complement_of.invoke_static_obj_obj(s.as_jobject())
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__copy_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"copyOf", b"(Ljava/util/Collection;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set initialized from the specified collection.
/// signature: <E:Ljava/lang/Enum<TE;>;>(Ljava/util/Collection<TE;>;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#copyOf(java.util.Collection)>
pub fn[E] EnumSet::copy_of(c : Collection[E]) -> EnumSet[E]? {
  let value = m_enum_set__copy_of.invoke_static_obj_obj(c.as_jobject())
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__copy_of_enum_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"copyOf", b"(Ljava/util/EnumSet;)Ljava/util/EnumSet;", true,
)

///|
/// Creates an enum set with the same element type as the specified enum set, initially containing the same elements (if any).
/// signature: <E:Ljava/lang/Enum<TE;>;>(Ljava/util/EnumSet<TE;>;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#copyOf(java.util.EnumSet)>
pub fn[E] EnumSet::copy_of_enum_set(s : EnumSet[E]) -> EnumSet[E]? {
  let value = m_enum_set__copy_of_enum_set.invoke_static_obj_obj(s.as_jobject())
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__none_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"noneOf", b"(Ljava/lang/Class;)Ljava/util/EnumSet;", true,
)

///|
/// Creates an empty enum set with the specified element type.
/// signature: <E:Ljava/lang/Enum<TE;>;>(Ljava/lang/Class<TE;>;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#noneOf(java.lang.Class)>
pub fn[E] EnumSet::none_of(element_type : @JavaLang.Class[E]) -> EnumSet[E]? {
  let value = m_enum_set__none_of.invoke_static_obj_obj(
    element_type.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"of", b"(Ljava/lang/Enum;)Ljava/util/EnumSet;", true,
)

///|
/// Creates an enum set initially containing the specified element.
/// signature: <E:Ljava/lang/Enum<TE;>;>(TE;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#of(java.lang.Enum)>
pub fn[E : @JniRuntime.JavaObject] EnumSet::of(e : E) -> EnumSet[E]? {
  let value = m_enum_set__of.invoke_static_obj_obj(e.as_jobject())
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__of_array_enum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"of", b"(Ljava/lang/Enum;[Ljava/lang/Enum;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set initially containing the specified elements.
/// signature: <E:Ljava/lang/Enum<TE;>;>(TE;[TE;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#of(java.lang.Enum,%20java.lang.Enum[])>
pub fn[E : @JniRuntime.JavaObject] EnumSet::of_array_enum(
  first : E,
  rest : @JniRuntime.JObjectArray[@JavaLang.Enum[@JniRuntime.JObject]],
) -> EnumSet[E]? {
  let args = m_enum_set__of_array_enum.borrow_args(2)
  let held0 = first.as_jobject()
  args.set_obj(0, held0)
  let held1 = rest.as_jobject()
  args.set_obj(1, held1)
  let value = m_enum_set__of_array_enum.invoke_static_obj(args)
  m_enum_set__of_array_enum.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__of_enum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"of", b"(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set initially containing the specified elements.
/// signature: <E:Ljava/lang/Enum<TE;>;>(TE;TE;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#of(java.lang.Enum,%20java.lang.Enum)>
pub fn[E : @JniRuntime.JavaObject] EnumSet::of_enum(
  e1 : E,
  e2 : E,
) -> EnumSet[E]? {
  let args = m_enum_set__of_enum.borrow_args(2)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let value = m_enum_set__of_enum.invoke_static_obj(args)
  m_enum_set__of_enum.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__of_enum_enum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"of", b"(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set initially containing the specified elements.
/// signature: <E:Ljava/lang/Enum<TE;>;>(TE;TE;TE;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#of(java.lang.Enum,%20java.lang.Enum,%20java.lang.Enum)>
pub fn[E : @JniRuntime.JavaObject] EnumSet::of_enum_enum(
  e1 : E,
  e2 : E,
  e3 : E,
) -> EnumSet[E]? {
  let args = m_enum_set__of_enum_enum.borrow_args(3)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let value = m_enum_set__of_enum_enum.invoke_static_obj(args)
  m_enum_set__of_enum_enum.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__of_enum_enum_enum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"of", b"(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set initially containing the specified elements.
/// signature: <E:Ljava/lang/Enum<TE;>;>(TE;TE;TE;TE;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#of(java.lang.Enum,%20java.lang.Enum,%20java.lang.Enum,%20java.lang.Enum)>
pub fn[E : @JniRuntime.JavaObject] EnumSet::of_enum_enum_enum(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
) -> EnumSet[E]? {
  let args = m_enum_set__of_enum_enum_enum.borrow_args(4)
  let held0 = e1.as_jobject()
  args.set_obj(0, held0)
  let held1 = e2.as_jobject()
  args.set_obj(1, held1)
  let held2 = e3.as_jobject()
  args.set_obj(2, held2)
  let held3 = e4.as_jobject()
  args.set_obj(3, held3)
  let value = m_enum_set__of_enum_enum_enum.invoke_static_obj(args)
  m_enum_set__of_enum_enum_enum.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__of_enum_enum_enum_enum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"of", b"(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set initially containing the specified elements.
/// signature: <E:Ljava/lang/Enum<TE;>;>(TE;TE;TE;TE;TE;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#of(java.lang.Enum,%20java.lang.Enum,%20java.lang.Enum,%20java.lang.Enum,%20java.lang.Enum)>
pub fn[E : @JniRuntime.JavaObject] EnumSet::of_enum_enum_enum_enum(
  e1 : E,
  e2 : E,
  e3 : E,
  e4 : E,
  e5 : E,
) -> EnumSet[E]? {
  let args = m_enum_set__of_enum_enum_enum_enum.borrow_args(5)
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
  let value = m_enum_set__of_enum_enum_enum_enum.invoke_static_obj(args)
  m_enum_set__of_enum_enum_enum_enum.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
let m_enum_set__range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EnumSet", b"range", b"(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;",
  true,
)

///|
/// Creates an enum set initially containing all of the elements in the range defined by the two specified endpoints.
/// signature: <E:Ljava/lang/Enum<TE;>;>(TE;TE;)Ljava/util/EnumSet<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/EnumSet#range(java.lang.Enum,%20java.lang.Enum)>
pub fn[E : @JniRuntime.JavaObject] EnumSet::range(
  from : E,
  to : E,
) -> EnumSet[E]? {
  let args = m_enum_set__range.borrow_args(2)
  let held0 = from.as_jobject()
  args.set_obj(0, held0)
  let held1 = to.as_jobject()
  args.set_obj(1, held1)
  let value = m_enum_set__range.invoke_static_obj(args)
  m_enum_set__range.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(EnumSet::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] EnumSet::cast(obj : T) -> EnumSet[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Compares the specified object with this set for equality.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#equals(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] EnumSet::equals(
  self : EnumSet[E],
  o : T?,
) -> Bool {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.equals(o)
}

///|
/// Returns the hash code value for this set.
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#hashCode()>
pub fn[E] EnumSet::hash_code(self : EnumSet[E]) -> Int32 {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Removes from this set all of its elements that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/AbstractSet#removeAll(java.util.Collection)>
pub fn[E, T : IsCollection] EnumSet::remove_all(
  self : EnumSet[E],
  c : T,
) -> Bool {
  let super_ : AbstractSet[E] = AbstractSet::from_jobject(self.0)
  super_.remove_all(c)
}

///|
/// Returns the number of elements in this set (its cardinality).
/// Docs: <https://developer.android.com/reference/java/util/Set#size()>
pub fn[E] EnumSet::size(self : EnumSet[E]) -> Int32 {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.size()
}

///|
/// Returns `true` if this set contains no elements.
/// Docs: <https://developer.android.com/reference/java/util/Set#isEmpty()>
pub fn[E] EnumSet::is_empty(self : EnumSet[E]) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.is_empty()
}

///|
/// Returns `true` if this set contains the specified element.
/// Docs: <https://developer.android.com/reference/java/util/Set#contains(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] EnumSet::contains(
  self : EnumSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains(o)
}

///|
/// Returns an iterator over the elements in this set.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Set#iterator()>
pub fn[E] EnumSet::iterator(self : EnumSet[E]) -> Iterator[E] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.iterator()
}

///|
/// Returns an array containing all of the elements in this set.
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray()>
pub fn[E] EnumSet::to_array(
  self : EnumSet[E],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array()
}

///|
/// Returns an array containing all of the elements in this set; the runtime type of the returned array is that of the specified array.
/// signature: <T:Ljava/lang/Object;>([TT;)[TT;
/// Docs: <https://developer.android.com/reference/java/util/Set#toArray(java.lang.Object[])>
pub fn[E] EnumSet::to_array_array_object(
  self : EnumSet[E],
  a : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.to_array_array_object(a)
}

///|
/// Adds the specified element to this set if it is not already present (optional operation).
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] EnumSet::add(
  self : EnumSet[E],
  e : E,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add(e)
}

///|
/// Removes the specified element from this set if it is present (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#remove(java.lang.Object)>
pub fn[E, T : @JavaLang.IsObject] EnumSet::remove(
  self : EnumSet[E],
  o : T?,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.remove(o)
}

///|
/// Returns `true` if this set contains all of the elements of the specified collection.
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#containsAll(java.util.Collection)>
pub fn[E, T : IsCollection] EnumSet::contains_all(
  self : EnumSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.contains_all(c)
}

///|
/// Adds all of the elements in the specified collection to this set if they're not already present (optional operation).
/// signature: (Ljava/util/Collection<+TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#addAll(java.util.Collection)>
pub fn[E, T : IsCollection] EnumSet::add_all(self : EnumSet[E], c : T) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.add_all(c)
}

///|
/// Retains only the elements in this set that are contained in the specified collection (optional operation).
/// signature: (Ljava/util/Collection<*>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Set#retainAll(java.util.Collection)>
pub fn[E, T : IsCollection] EnumSet::retain_all(
  self : EnumSet[E],
  c : T,
) -> Bool {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.retain_all(c)
}

///|
/// Removes all of the elements from this set (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Set#clear()>
pub fn[E] EnumSet::clear(self : EnumSet[E]) -> Unit {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.clear()
}

///|
/// Creates a `Spliterator` over the elements in this set.
/// signature: ()Ljava/util/Spliterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Set#spliterator()>
pub fn[E] EnumSet::spliterator(self : EnumSet[E]) -> Spliterator[E] {
  let super_ : Set[E] = Set::from_jobject(self.0)
  super_.spliterator()
}

///|
/// Returns an array containing all of the elements in this collection, using the provided `generator` function to allocate the returned array.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/IntFunction<[TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Collection#toArray(java.util.function.IntFunction)>
pub fn[E] EnumSet::to_array_int_function(
  self : EnumSet[E],
  generator : @JavaUtilFunction.IntFunction[@JniRuntime.JObject],
) -> @JniRuntime.JObjectArray[@JavaLang.Object] raise @JniRuntime.JniError {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.to_array_int_function(generator)
}

///|
/// Removes all of the elements of this collection that satisfy the given predicate.
/// signature: (Ljava/util/function/Predicate<-TE;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Collection#removeIf(java.util.function.Predicate)>
pub fn[E, T : @JavaUtilFunction.IsPredicate] EnumSet::remove_if(
  self : EnumSet[E],
  filter : T,
) -> Bool {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.remove_if(filter)
}

///|
/// Returns a sequential `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#stream()>
pub fn[E] EnumSet::stream(self : EnumSet[E]) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.stream()
}

///|
/// Returns a possibly parallel `Stream` with this collection as its source.
/// signature: ()Ljava/util/stream/Stream<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/Collection#parallelStream()>
pub fn[E] EnumSet::parallel_stream(
  self : EnumSet[E],
) -> @JavaUtilStream.Stream[E] {
  let super_ : Collection[E] = Collection::from_jobject(self.0)
  super_.parallel_stream()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] EnumSet::for_each(
  self : EnumSet[E],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[E] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Returns a string representation of this collection.
/// Docs: <https://developer.android.com/reference/java/util/AbstractCollection#toString()>
pub fn[E] EnumSet::to_string_(self : EnumSet[E]) -> String {
  let super_ : AbstractCollection[E] = AbstractCollection::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] EnumSet::iter(self : EnumSet[E]) -> Iter[E?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}
