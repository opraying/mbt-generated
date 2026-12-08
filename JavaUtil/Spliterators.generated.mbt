///|
/// Static classes and methods for operating on or creating instances of `Spliterator` and its primitive specializations `Spliterator.OfInt`, `Spliterator.OfLong`, and `Spliterator.OfDouble`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators>
/// java: java.util.Spliterators
pub struct Spliterators(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spliterators with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spliterators with fn from_jobject(obj) {
  Spliterators(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spliterators with fn static_class_name() {
  Some(b"java/util/Spliterators")
}

///|
pub impl Eq for Spliterators with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spliterators with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spliterators with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterators with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterators with Eq::{equal, not_equal}

///|
pub extend Spliterators with Hash::{hash_combine, hash}

///|
pub extend Spliterators with Show::{output, to_string}

///|
pub impl @debug.Debug for Spliterators with fn to_repr(self) {
  @debug.Repr::opaque_("Spliterators", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Spliterators with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterators {
  fn as_spliterators(Self) -> Spliterators
}

///|
pub impl IsSpliterators for Spliterators with fn as_spliterators(self) {
  self
}

///|
pub extend Spliterators with IsSpliterators::{as_spliterators}

///|
pub impl @JavaLang.IsObject for Spliterators with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterators with @JavaLang.IsObject::{as_object}

///|
let m_spliterators__empty_double_spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"emptyDoubleSpliterator", b"()Ljava/util/Spliterator$OfDouble;",
  true,
)

///|
/// Creates an empty `Spliterator.OfDouble`
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#emptyDoubleSpliterator()>
pub fn Spliterators::empty_double_spliterator() -> Spliterator_OfDouble? {
  let value = m_spliterators__empty_double_spliterator.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfDouble::from_jobject(obj))
  }
}

///|
let m_spliterators__empty_int_spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"emptyIntSpliterator", b"()Ljava/util/Spliterator$OfInt;",
  true,
)

///|
/// Creates an empty `Spliterator.OfInt`
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#emptyIntSpliterator()>
pub fn Spliterators::empty_int_spliterator() -> Spliterator_OfInt? {
  let value = m_spliterators__empty_int_spliterator.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfInt::from_jobject(obj))
  }
}

///|
let m_spliterators__empty_long_spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"emptyLongSpliterator", b"()Ljava/util/Spliterator$OfLong;",
  true,
)

///|
/// Creates an empty `Spliterator.OfLong`
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#emptyLongSpliterator()>
pub fn Spliterators::empty_long_spliterator() -> Spliterator_OfLong? {
  let value = m_spliterators__empty_long_spliterator.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfLong::from_jobject(obj))
  }
}

///|
let m_spliterators__empty_spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"emptySpliterator", b"()Ljava/util/Spliterator;", true,
)

///|
/// Creates an empty `Spliterator`
/// signature: <T:Ljava/lang/Object;>()Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#emptySpliterator()>
pub fn[T] Spliterators::empty_spliterator() -> Spliterator[T]? {
  let value = m_spliterators__empty_spliterator.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_spliterators__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"iterator", b"(Ljava/util/Spliterator$OfDouble;)Ljava/util/PrimitiveIterator$OfDouble;",
  true,
)

///|
/// Creates an `PrimitiveIterator.OfDouble` from a `Spliterator.OfDouble`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#iterator(java.util.Spliterator.OfDouble)>
pub fn[T : IsSpliterator_OfDouble] Spliterators::iterator(
  spliterator : T,
) -> PrimitiveIterator_OfDouble? {
  let value = m_spliterators__iterator.invoke_static_obj_obj(
    spliterator.as_spliterator_of_double().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PrimitiveIterator_OfDouble::from_jobject(obj))
  }
}

///|
let m_spliterators__iterator_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"iterator", b"(Ljava/util/Spliterator$OfInt;)Ljava/util/PrimitiveIterator$OfInt;",
  true,
)

///|
/// Creates an `PrimitiveIterator.OfInt` from a `Spliterator.OfInt`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#iterator(java.util.Spliterator.OfInt)>
pub fn[T : IsSpliterator_OfInt] Spliterators::iterator_of_int(
  spliterator : T,
) -> PrimitiveIterator_OfInt? {
  let value = m_spliterators__iterator_of_int.invoke_static_obj_obj(
    spliterator.as_spliterator_of_int().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PrimitiveIterator_OfInt::from_jobject(obj))
  }
}

///|
let m_spliterators__iterator_of_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"iterator", b"(Ljava/util/Spliterator$OfLong;)Ljava/util/PrimitiveIterator$OfLong;",
  true,
)

///|
/// Creates an `PrimitiveIterator.OfLong` from a `Spliterator.OfLong`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#iterator(java.util.Spliterator.OfLong)>
pub fn[T : IsSpliterator_OfLong] Spliterators::iterator_of_long(
  spliterator : T,
) -> PrimitiveIterator_OfLong? {
  let value = m_spliterators__iterator_of_long.invoke_static_obj_obj(
    spliterator.as_spliterator_of_long().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PrimitiveIterator_OfLong::from_jobject(obj))
  }
}

///|
let m_spliterators__iterator_spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"iterator", b"(Ljava/util/Spliterator;)Ljava/util/Iterator;",
  true,
)

///|
/// Creates an `Iterator` from a `Spliterator`.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Spliterator<+TT;>;)Ljava/util/Iterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#iterator(java.util.Spliterator)>
pub fn[W : IsSpliterator] Spliterators::iterator_spliterator(
  spliterator : W,
) -> Iterator[@JniRuntime.JObject]? {
  let value = m_spliterators__iterator_spliterator.invoke_static_obj_obj(
    spliterator.as_spliterator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"(Ljava/util/Collection;I)Ljava/util/Spliterator;",
  true,
)

///|
/// Creates a `Spliterator` using the given collection's `java.util.Collection#iterator()` as the source of elements, and reporting its `java.util.Collection#size()` as its initial size.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Collection<+TT;>;I)Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(java.util.Collection,%20int)>
pub fn[W : IsCollection] Spliterators::spliterator(
  c : W,
  characteristics : Int32,
) -> Spliterator[@JniRuntime.JObject]? {
  let args = m_spliterators__spliterator.borrow_args(2)
  let held0 = c.as_collection().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, characteristics)
  let value = m_spliterators__spliterator.invoke_static_obj(args)
  m_spliterators__spliterator.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_double_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([DI)Ljava/util/Spliterator$OfDouble;",
  true,
)

///|
/// Creates a `Spliterator.OfDouble` covering the elements of a given array, using a customized set of spliterator characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(double[],%20int)>
pub fn Spliterators::spliterator_array_double_int(
  array : @JniRuntime.JDoubleArray,
  additional_characteristics : Int32,
) -> Spliterator_OfDouble? {
  let args = m_spliterators__spliterator_array_double_int.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, additional_characteristics)
  let value = m_spliterators__spliterator_array_double_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_array_double_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfDouble::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_double_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([DIII)Ljava/util/Spliterator$OfDouble;",
  true,
)

///|
/// Creates a `Spliterator.OfDouble` covering a range of elements of a given array, using a customized set of spliterator characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(double[],%20int,%20int,%20int)>
pub fn Spliterators::spliterator_array_double_int_int_int(
  array : @JniRuntime.JDoubleArray,
  from_index : Int32,
  to_index : Int32,
  additional_characteristics : Int32,
) -> Spliterator_OfDouble? {
  let args = m_spliterators__spliterator_array_double_int_int_int.borrow_args(4)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i32(3, additional_characteristics)
  let value = m_spliterators__spliterator_array_double_int_int_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_array_double_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfDouble::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([II)Ljava/util/Spliterator$OfInt;",
  true,
)

///|
/// Creates a `Spliterator.OfInt` covering the elements of a given array, using a customized set of spliterator characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(int[],%20int)>
pub fn Spliterators::spliterator_array_int_int(
  array : @JniRuntime.JIntArray,
  additional_characteristics : Int32,
) -> Spliterator_OfInt? {
  let args = m_spliterators__spliterator_array_int_int.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, additional_characteristics)
  let value = m_spliterators__spliterator_array_int_int.invoke_static_obj(args)
  m_spliterators__spliterator_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfInt::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([IIII)Ljava/util/Spliterator$OfInt;",
  true,
)

///|
/// Creates a `Spliterator.OfInt` covering a range of elements of a given array, using a customized set of spliterator characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(int[],%20int,%20int,%20int)>
pub fn Spliterators::spliterator_array_int_int_int_int(
  array : @JniRuntime.JIntArray,
  from_index : Int32,
  to_index : Int32,
  additional_characteristics : Int32,
) -> Spliterator_OfInt? {
  let args = m_spliterators__spliterator_array_int_int_int_int.borrow_args(4)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i32(3, additional_characteristics)
  let value = m_spliterators__spliterator_array_int_int_int_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_array_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfInt::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([JI)Ljava/util/Spliterator$OfLong;",
  true,
)

///|
/// Creates a `Spliterator.OfLong` covering the elements of a given array, using a customized set of spliterator characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(long[],%20int)>
pub fn Spliterators::spliterator_array_long_int(
  array : @JniRuntime.JLongArray,
  additional_characteristics : Int32,
) -> Spliterator_OfLong? {
  let args = m_spliterators__spliterator_array_long_int.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, additional_characteristics)
  let value = m_spliterators__spliterator_array_long_int.invoke_static_obj(args)
  m_spliterators__spliterator_array_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfLong::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_long_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([JIII)Ljava/util/Spliterator$OfLong;",
  true,
)

///|
/// Creates a `Spliterator.OfLong` covering a range of elements of a given array, using a customized set of spliterator characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(long[],%20int,%20int,%20int)>
pub fn Spliterators::spliterator_array_long_int_int_int(
  array : @JniRuntime.JLongArray,
  from_index : Int32,
  to_index : Int32,
  additional_characteristics : Int32,
) -> Spliterator_OfLong? {
  let args = m_spliterators__spliterator_array_long_int_int_int.borrow_args(4)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i32(3, additional_characteristics)
  let value = m_spliterators__spliterator_array_long_int_int_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_array_long_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfLong::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_object_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([Ljava/lang/Object;I)Ljava/util/Spliterator;",
  true,
)

///|
/// Creates a `Spliterator` covering the elements of a given array, using a customized set of spliterator characteristics.
/// signature: <T:Ljava/lang/Object;>([Ljava/lang/Object;I)Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(java.lang.Object[],%20int)>
pub fn Spliterators::spliterator_array_object_int(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  additional_characteristics : Int32,
) -> Spliterator[@JniRuntime.JObject]? {
  let args = m_spliterators__spliterator_array_object_int.borrow_args(2)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, additional_characteristics)
  let value = m_spliterators__spliterator_array_object_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_array_object_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_array_object_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"([Ljava/lang/Object;III)Ljava/util/Spliterator;",
  true,
)

///|
/// Creates a `Spliterator` covering a range of elements of a given array, using a customized set of spliterator characteristics.
/// signature: <T:Ljava/lang/Object;>([Ljava/lang/Object;III)Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(java.lang.Object[],%20int,%20int,%20int)>
pub fn Spliterators::spliterator_array_object_int_int_int(
  array : @JniRuntime.JObjectArray[@JavaLang.Object],
  from_index : Int32,
  to_index : Int32,
  additional_characteristics : Int32,
) -> Spliterator[@JniRuntime.JObject]? {
  let args = m_spliterators__spliterator_array_object_int_int_int.borrow_args(4)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  args.set_i32(3, additional_characteristics)
  let value = m_spliterators__spliterator_array_object_int_int_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_array_object_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_iterator_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"(Ljava/util/Iterator;JI)Ljava/util/Spliterator;",
  true,
)

///|
/// Creates a `Spliterator` using a given `Iterator` as the source of elements, and with a given initially reported size.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Iterator<+TT;>;JI)Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(java.util.Iterator,%20long,%20int)>
pub fn[W : IsIterator] Spliterators::spliterator_iterator_long_int(
  iterator : W,
  size : Int64,
  characteristics : Int32,
) -> Spliterator[@JniRuntime.JObject]? {
  let args = m_spliterators__spliterator_iterator_long_int.borrow_args(3)
  let held0 = iterator.as_iterator().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, size)
  args.set_i32(2, characteristics)
  let value = m_spliterators__spliterator_iterator_long_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_iterator_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_of_double_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"(Ljava/util/PrimitiveIterator$OfDouble;JI)Ljava/util/Spliterator$OfDouble;",
  true,
)

///|
/// Creates a `Spliterator.OfDouble` using a given `DoubleStream.DoubleIterator` as the source of elements, and with a given initially reported size.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(java.util.PrimitiveIterator.OfDouble,%20long,%20int)>
pub fn[T : IsPrimitiveIterator_OfDouble] Spliterators::spliterator_of_double_long_int(
  iterator : T,
  size : Int64,
  characteristics : Int32,
) -> Spliterator_OfDouble? {
  let args = m_spliterators__spliterator_of_double_long_int.borrow_args(3)
  let held0 = iterator.as_primitive_iterator_of_double().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, size)
  args.set_i32(2, characteristics)
  let value = m_spliterators__spliterator_of_double_long_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_of_double_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfDouble::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_of_int_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"(Ljava/util/PrimitiveIterator$OfInt;JI)Ljava/util/Spliterator$OfInt;",
  true,
)

///|
/// Creates a `Spliterator.OfInt` using a given `IntStream.IntIterator` as the source of elements, and with a given initially reported size.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(java.util.PrimitiveIterator.OfInt,%20long,%20int)>
pub fn[T : IsPrimitiveIterator_OfInt] Spliterators::spliterator_of_int_long_int(
  iterator : T,
  size : Int64,
  characteristics : Int32,
) -> Spliterator_OfInt? {
  let args = m_spliterators__spliterator_of_int_long_int.borrow_args(3)
  let held0 = iterator.as_primitive_iterator_of_int().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, size)
  args.set_i32(2, characteristics)
  let value = m_spliterators__spliterator_of_int_long_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_of_int_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfInt::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_of_long_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliterator", b"(Ljava/util/PrimitiveIterator$OfLong;JI)Ljava/util/Spliterator$OfLong;",
  true,
)

///|
/// Creates a `Spliterator.OfLong` using a given `LongStream.LongIterator` as the source of elements, and with a given initially reported size.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliterator(java.util.PrimitiveIterator.OfLong,%20long,%20int)>
pub fn[T : IsPrimitiveIterator_OfLong] Spliterators::spliterator_of_long_long_int(
  iterator : T,
  size : Int64,
  characteristics : Int32,
) -> Spliterator_OfLong? {
  let args = m_spliterators__spliterator_of_long_long_int.borrow_args(3)
  let held0 = iterator.as_primitive_iterator_of_long().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, size)
  args.set_i32(2, characteristics)
  let value = m_spliterators__spliterator_of_long_long_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_of_long_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfLong::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_unknown_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliteratorUnknownSize", b"(Ljava/util/Iterator;I)Ljava/util/Spliterator;",
  true,
)

///|
/// Creates a `Spliterator` using a given `Iterator` as the source of elements, with no initial size estimate.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Iterator<+TT;>;I)Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliteratorUnknownSize(java.util.Iterator,%20int)>
pub fn[W : IsIterator] Spliterators::spliterator_unknown_size(
  iterator : W,
  characteristics : Int32,
) -> Spliterator[@JniRuntime.JObject]? {
  let args = m_spliterators__spliterator_unknown_size.borrow_args(2)
  let held0 = iterator.as_iterator().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, characteristics)
  let value = m_spliterators__spliterator_unknown_size.invoke_static_obj(args)
  m_spliterators__spliterator_unknown_size.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_unknown_size_of_double_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliteratorUnknownSize", b"(Ljava/util/PrimitiveIterator$OfDouble;I)Ljava/util/Spliterator$OfDouble;",
  true,
)

///|
/// Creates a `Spliterator.OfDouble` using a given `DoubleStream.DoubleIterator` as the source of elements, with no initial size estimate.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliteratorUnknownSize(java.util.PrimitiveIterator.OfDouble,%20int)>
pub fn[T : IsPrimitiveIterator_OfDouble] Spliterators::spliterator_unknown_size_of_double_int(
  iterator : T,
  characteristics : Int32,
) -> Spliterator_OfDouble? {
  let args = m_spliterators__spliterator_unknown_size_of_double_int.borrow_args(
    2,
  )
  let held0 = iterator.as_primitive_iterator_of_double().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, characteristics)
  let value = m_spliterators__spliterator_unknown_size_of_double_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_unknown_size_of_double_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfDouble::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_unknown_size_of_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliteratorUnknownSize", b"(Ljava/util/PrimitiveIterator$OfInt;I)Ljava/util/Spliterator$OfInt;",
  true,
)

///|
/// Creates a `Spliterator.OfInt` using a given `IntStream.IntIterator` as the source of elements, with no initial size estimate.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliteratorUnknownSize(java.util.PrimitiveIterator.OfInt,%20int)>
pub fn[T : IsPrimitiveIterator_OfInt] Spliterators::spliterator_unknown_size_of_int_int(
  iterator : T,
  characteristics : Int32,
) -> Spliterator_OfInt? {
  let args = m_spliterators__spliterator_unknown_size_of_int_int.borrow_args(2)
  let held0 = iterator.as_primitive_iterator_of_int().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, characteristics)
  let value = m_spliterators__spliterator_unknown_size_of_int_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_unknown_size_of_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfInt::from_jobject(obj))
  }
}

///|
let m_spliterators__spliterator_unknown_size_of_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators", b"spliteratorUnknownSize", b"(Ljava/util/PrimitiveIterator$OfLong;I)Ljava/util/Spliterator$OfLong;",
  true,
)

///|
/// Creates a `Spliterator.OfLong` using a given `LongStream.LongIterator` as the source of elements, with no initial size estimate.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators#spliteratorUnknownSize(java.util.PrimitiveIterator.OfLong,%20int)>
pub fn[T : IsPrimitiveIterator_OfLong] Spliterators::spliterator_unknown_size_of_long_int(
  iterator : T,
  characteristics : Int32,
) -> Spliterator_OfLong? {
  let args = m_spliterators__spliterator_unknown_size_of_long_int.borrow_args(2)
  let held0 = iterator.as_primitive_iterator_of_long().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, characteristics)
  let value = m_spliterators__spliterator_unknown_size_of_long_int.invoke_static_obj(
    args,
  )
  m_spliterators__spliterator_unknown_size_of_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfLong::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spliterators::cast(obj : T) -> Spliterators? {
  @JniRuntime.cast(obj.as_jobject())
}
