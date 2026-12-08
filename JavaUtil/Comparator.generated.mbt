///|
/// A comparison function, which imposes a total ordering on some collection of objects.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Comparator>
/// java: java.util.Comparator
pub struct Comparator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Comparator[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Comparator[T] with fn from_jobject(obj) {
  Comparator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Comparator[T] with fn static_class_name() {
  Some(b"java/util/Comparator")
}

///|
pub impl[T] Eq for Comparator[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Comparator[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Comparator[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Comparator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Comparator with Eq::{equal, not_equal}

///|
pub extend Comparator with Hash::{hash_combine, hash}

///|
pub extend Comparator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Comparator[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Comparator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Comparator with @debug.Debug::{to_repr}

///|
pub(open) trait IsComparator {
  fn as_comparator(Self) -> Comparator[@JniRuntime.JObject]
}

///|
pub impl[T] IsComparator for Comparator[T] with fn as_comparator(self) {
  Comparator::from_jobject(self.0)
}

///|
pub extend Comparator with IsComparator::{as_comparator}

///|
pub impl[T] @JavaLang.IsObject for Comparator[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Comparator with @JavaLang.IsObject::{as_object}

///|
let m_comparator__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"compare", b"(Ljava/lang/Object;Ljava/lang/Object;)I",
  false,
)

///|
/// Compares its two arguments for order.
/// signature: (TT;TT;)I
/// Docs: <https://developer.android.com/reference/java/util/Comparator#compare(java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Comparator::compare(
  self : Comparator[T],
  o1 : T,
  o2 : T,
) -> Int32 {
  let args = m_comparator__compare.borrow_args(2)
  let held0 = o1.as_jobject()
  args.set_obj(0, held0)
  let held1 = o2.as_jobject()
  args.set_obj(1, held1)
  let value = m_comparator__compare.invoke_i32(self.0, args)
  m_comparator__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_comparator__comparing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"comparing", b"(Ljava/util/function/Function;)Ljava/util/Comparator;",
  true,
)

///|
/// Accepts a function that extracts a `java.lang.Comparable` Comparable} sort key from a type `T`, and returns a Comparator} that compares by that sort key.
/// signature: <T:Ljava/lang/Object;U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#comparing(java.util.function.Function)>
pub fn[W : @JavaUtilFunction.IsFunction] Comparator::comparing(
  key_extractor : W,
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_comparator__comparing.invoke_static_obj_obj(
    key_extractor.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__comparing_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"comparing", b"(Ljava/util/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;",
  true,
)

///|
/// Accepts a function that extracts a sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key using the specified `Comparator`.
/// signature: <T:Ljava/lang/Object;U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#comparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T0 : @JavaUtilFunction.IsFunction, T1 : IsComparator] Comparator::comparing_comparator(
  key_extractor : T0,
  key_comparator : T1,
) -> Comparator[@JniRuntime.JObject]? {
  let args = m_comparator__comparing_comparator.borrow_args(2)
  let held0 = key_extractor.as_function().as_jobject()
  args.set_obj(0, held0)
  let held1 = key_comparator.as_comparator().as_jobject()
  args.set_obj(1, held1)
  let value = m_comparator__comparing_comparator.invoke_static_obj(args)
  m_comparator__comparing_comparator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__comparing_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"comparingDouble", b"(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;",
  true,
)

///|
/// Accepts a function that extracts a `double` sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#comparingDouble(java.util.function.ToDoubleFunction)>
pub fn[W : @JavaUtilFunction.IsToDoubleFunction] Comparator::comparing_double(
  key_extractor : W,
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_comparator__comparing_double.invoke_static_obj_obj(
    key_extractor.as_to_double_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__comparing_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"comparingInt", b"(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;",
  true,
)

///|
/// Accepts a function that extracts an `int` sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#comparingInt(java.util.function.ToIntFunction)>
pub fn[W : @JavaUtilFunction.IsToIntFunction] Comparator::comparing_int(
  key_extractor : W,
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_comparator__comparing_int.invoke_static_obj_obj(
    key_extractor.as_to_int_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__comparing_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"comparingLong", b"(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;",
  true,
)

///|
/// Accepts a function that extracts a `long` sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#comparingLong(java.util.function.ToLongFunction)>
pub fn[W : @JavaUtilFunction.IsToLongFunction] Comparator::comparing_long(
  key_extractor : W,
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_comparator__comparing_long.invoke_static_obj_obj(
    key_extractor.as_to_long_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Indicates whether some other object is &quot;equal to&quot; this comparator.
/// Docs: <https://developer.android.com/reference/java/util/Comparator#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] Comparator::equals(
  self : Comparator[T],
  obj : W,
) -> Bool {
  let value = m_comparator__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_comparator__natural_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"naturalOrder", b"()Ljava/util/Comparator;", true,
)

///|
/// Returns a comparator that compares `Comparable` objects in natural order.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#naturalOrder()>
pub fn[T] Comparator::natural_order() -> Comparator[T]? {
  let value = m_comparator__natural_order.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__nulls_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"nullsFirst", b"(Ljava/util/Comparator;)Ljava/util/Comparator;",
  true,
)

///|
/// Returns a null-friendly comparator that considers `null` to be less than non-null.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#nullsFirst(java.util.Comparator)>
pub fn[W : IsComparator] Comparator::nulls_first(
  comparator : W,
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_comparator__nulls_first.invoke_static_obj_obj(
    comparator.as_comparator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__nulls_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"nullsLast", b"(Ljava/util/Comparator;)Ljava/util/Comparator;",
  true,
)

///|
/// Returns a null-friendly comparator that considers `null` to be greater than non-null.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#nullsLast(java.util.Comparator)>
pub fn[W : IsComparator] Comparator::nulls_last(
  comparator : W,
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_comparator__nulls_last.invoke_static_obj_obj(
    comparator.as_comparator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__reverse_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"reverseOrder", b"()Ljava/util/Comparator;", true,
)

///|
/// Returns a comparator that imposes the reverse of the natural ordering.
/// signature: <T::Ljava/lang/Comparable<-TT;>;>()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reverseOrder()>
pub fn[T] Comparator::reverse_order() -> Comparator[T]? {
  let value = m_comparator__reverse_order.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"reversed", b"()Ljava/util/Comparator;", false,
)

///|
/// Returns a comparator that imposes the reverse ordering of this comparator.
/// signature: ()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reversed()>
pub fn[T] Comparator::reversed(self : Comparator[T]) -> Comparator[T]? {
  let value = m_comparator__reversed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__then_comparing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"thenComparing", b"(Ljava/util/Comparator;)Ljava/util/Comparator;",
  false,
)

///|
/// Returns a lexicographic-order comparator with another comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.Comparator)>
pub fn[T, W : IsComparator] Comparator::then_comparing(
  self : Comparator[T],
  other : W,
) -> Comparator[T]? {
  let value = m_comparator__then_comparing.invoke_obj_obj(
    self.0,
    other.as_comparator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__then_comparing_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"thenComparingDouble", b"(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;",
  false,
)

///|
/// Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
/// signature: (Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingDouble(java.util.function.ToDoubleFunction)>
pub fn[T, W : @JavaUtilFunction.IsToDoubleFunction] Comparator::then_comparing_double(
  self : Comparator[T],
  key_extractor : W,
) -> Comparator[T]? {
  let value = m_comparator__then_comparing_double.invoke_obj_obj(
    self.0,
    key_extractor.as_to_double_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__then_comparing_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"thenComparing", b"(Ljava/util/function/Function;)Ljava/util/Comparator;",
  false,
)

///|
/// Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
/// signature: <U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function)>
pub fn[T, W : @JavaUtilFunction.IsFunction] Comparator::then_comparing_function(
  self : Comparator[T],
  key_extractor : W,
) -> Comparator[T]? {
  let value = m_comparator__then_comparing_function.invoke_obj_obj(
    self.0,
    key_extractor.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__then_comparing_function_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"thenComparing", b"(Ljava/util/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;",
  false,
)

///|
/// Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T, T0 : @JavaUtilFunction.IsFunction, T1 : IsComparator] Comparator::then_comparing_function_comparator(
  self : Comparator[T],
  key_extractor : T0,
  key_comparator : T1,
) -> Comparator[T]? {
  let value = m_comparator__then_comparing_function_comparator.invoke_obj_obj_obj(
    self.0,
    key_extractor.as_function().as_jobject(),
    key_comparator.as_comparator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__then_comparing_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"thenComparingInt", b"(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;",
  false,
)

///|
/// Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
/// signature: (Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingInt(java.util.function.ToIntFunction)>
pub fn[T, W : @JavaUtilFunction.IsToIntFunction] Comparator::then_comparing_int(
  self : Comparator[T],
  key_extractor : W,
) -> Comparator[T]? {
  let value = m_comparator__then_comparing_int.invoke_obj_obj(
    self.0,
    key_extractor.as_to_int_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_comparator__then_comparing_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Comparator", b"thenComparingLong", b"(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;",
  false,
)

///|
/// Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
/// signature: (Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingLong(java.util.function.ToLongFunction)>
pub fn[T, W : @JavaUtilFunction.IsToLongFunction] Comparator::then_comparing_long(
  self : Comparator[T],
  key_extractor : W,
) -> Comparator[T]? {
  let value = m_comparator__then_comparing_long.invoke_obj_obj(
    self.0,
    key_extractor.as_to_long_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Comparator::cast(
  obj : W,
) -> Comparator[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.util.Comparator.compare`.
pub fn[T : @JniRuntime.JavaObject] Comparator::implement(
  compare : (T?, T?) -> Int32 raise?,
) -> Comparator[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Comparator"], (
    __sig,
    __args,
  ) => {
    if __sig == "compare(Ljava/lang/Object;Ljava/lang/Object;)I" &&
      __args.length() >= 2 {
      let __a0 : T? = match __args[0] {
        None => None
        Some(obj) => Some(T::from_jobject(obj))
      }
      let __a1 : T? = match __args[1] {
        None => None
        Some(obj) => Some(T::from_jobject(obj))
      }
      Some(@JniRuntime.box_int(compare(__a0, __a1)))
    } else {
      None
    }
  })
  Comparator::from_jobject(__proxy)
}
