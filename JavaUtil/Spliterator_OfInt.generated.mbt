///|
/// A Spliterator specialized for `int` values.
/// signature: Ljava/lang/Object;Ljava/util/Spliterator$OfPrimitive<Ljava/lang/Integer;Ljava/util/function/IntConsumer;Ljava/util/Spliterator$OfInt;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt>
/// java: java.util.Spliterator$OfInt
pub struct Spliterator_OfInt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfInt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfInt with fn from_jobject(obj) {
  Spliterator_OfInt(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfInt with fn static_class_name() {
  Some(b"java/util/Spliterator$OfInt")
}

///|
pub impl Eq for Spliterator_OfInt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spliterator_OfInt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spliterator_OfInt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterator_OfInt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterator_OfInt with Eq::{equal, not_equal}

///|
pub extend Spliterator_OfInt with Hash::{hash_combine, hash}

///|
pub extend Spliterator_OfInt with Show::{output, to_string}

///|
pub impl @debug.Debug for Spliterator_OfInt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Spliterator_OfInt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterator_OfInt with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterator_OfInt {
  fn as_spliterator_of_int(Self) -> Spliterator_OfInt
}

///|
pub impl IsSpliterator_OfInt for Spliterator_OfInt with fn as_spliterator_of_int(
  self,
) {
  self
}

///|
pub extend Spliterator_OfInt with IsSpliterator_OfInt::{as_spliterator_of_int}

///|
pub impl @JavaLang.IsObject for Spliterator_OfInt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterator_OfInt with @JavaLang.IsObject::{as_object}

///|
pub impl IsSpliterator for Spliterator_OfInt with fn as_spliterator(self) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterator_OfInt with IsSpliterator::{as_spliterator}

///|
pub impl IsSpliterator_OfPrimitive for Spliterator_OfInt with fn as_spliterator_of_primitive(
  self,
) {
  Spliterator_OfPrimitive::from_jobject(self.0)
}

///|
pub extend Spliterator_OfInt with IsSpliterator_OfPrimitive::{
  as_spliterator_of_primitive,
}

///|
let m_spliterator_of_int__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfInt", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterator_OfInt::for_each_remaining(
  self : Spliterator_OfInt,
  action : T,
) -> Unit {
  m_spliterator_of_int__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_spliterator_of_int__for_each_remaining_int_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfInt", b"forEachRemaining", b"(Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#forEachRemaining(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] Spliterator_OfInt::for_each_remaining_int_consumer(
  self : Spliterator_OfInt,
  action : T,
) -> Unit {
  m_spliterator_of_int__for_each_remaining_int_consumer.invoke_void_obj(
    self.0,
    action.as_int_consumer().as_jobject(),
  )
}

///|
let m_spliterator_of_int__try_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfInt", b"tryAdvance", b"(Ljava/util/function/Consumer;)Z",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Integer;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#tryAdvance(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterator_OfInt::try_advance(
  self : Spliterator_OfInt,
  action : T,
) -> Bool {
  let value = m_spliterator_of_int__try_advance.invoke_bool_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
  value
}

///|
let m_spliterator_of_int__try_advance_int_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfInt", b"tryAdvance", b"(Ljava/util/function/IntConsumer;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#tryAdvance(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] Spliterator_OfInt::try_advance_int_consumer(
  self : Spliterator_OfInt,
  action : T,
) -> Bool {
  let value = m_spliterator_of_int__try_advance_int_consumer.invoke_bool_obj(
    self.0,
    action.as_int_consumer().as_jobject(),
  )
  value
}

///|
let m_spliterator_of_int__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfInt", b"trySplit", b"()Ljava/util/Spliterator$OfInt;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#trySplit()>
pub fn Spliterator_OfInt::try_split(
  self : Spliterator_OfInt,
) -> Spliterator_OfInt? {
  let value = m_spliterator_of_int__try_split.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfInt::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spliterator_OfInt::cast(
  obj : T,
) -> Spliterator_OfInt? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an estimate of the number of elements that would be encountered by a `#forEachRemaining` traversal, or returns Long#MAX_VALUE} if infinite, unknown, or too expensive to compute.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#estimateSize()>
pub fn Spliterator_OfInt::estimate_size(self : Spliterator_OfInt) -> Int64 {
  let super_ : Spliterator[@JavaLang.Integer] = Spliterator::from_jobject(
    self.0,
  )
  super_.estimate_size()
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn Spliterator_OfInt::exact_size_if_known(
  self : Spliterator_OfInt,
) -> Int64 {
  let super_ : Spliterator[@JavaLang.Integer] = Spliterator::from_jobject(
    self.0,
  )
  super_.exact_size_if_known()
}

///|
/// Returns a set of characteristics of this Spliterator and its elements.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#characteristics()>
pub fn Spliterator_OfInt::characteristics(self : Spliterator_OfInt) -> Int32 {
  let super_ : Spliterator[@JavaLang.Integer] = Spliterator::from_jobject(
    self.0,
  )
  super_.characteristics()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn Spliterator_OfInt::has_characteristics(
  self : Spliterator_OfInt,
  characteristics : Int32,
) -> Bool {
  let super_ : Spliterator[@JavaLang.Integer] = Spliterator::from_jobject(
    self.0,
  )
  super_.has_characteristics(characteristics)
}

///|
/// If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
/// signature: ()Ljava/util/Comparator<-TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getComparator()>
pub fn Spliterator_OfInt::comparator(
  self : Spliterator_OfInt,
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[@JavaLang.Integer] = Spliterator::from_jobject(
    self.0,
  )
  super_.comparator()
}

///|
/// Proxy implementing `java.util.Spliterator$OfInt`.
pub fn Spliterator_OfInt::implement(
  try_split? : () -> Spliterator_OfInt? raise?,
  try_advance_int_consumer? : (@JavaUtilFunction.IntConsumer?) -> Bool raise?,
  estimate_size? : () -> Int64 raise?,
  characteristics? : () -> Int32 raise?,
) -> Spliterator_OfInt raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Spliterator$OfInt"], (
    __sig,
    __args,
  ) => {
    if __sig == "trySplit()Ljava/util/Spliterator$OfInt;" {
      match try_split {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "tryAdvance(Ljava/util/function/IntConsumer;)Z" &&
      __args.length() >= 1 {
      match try_advance_int_consumer {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 : @JavaUtilFunction.IntConsumer? = match __args[0] {
            None => None
            Some(obj) => Some(@JavaUtilFunction.IntConsumer::from_jobject(obj))
          }
          Some(@JniRuntime.box_bool(__cb(__a0)))
        }
      }
    } else if __sig == "estimateSize()J" {
      match estimate_size {
        None => Some(@JniRuntime.box_long(0L))
        Some(__cb) => Some(@JniRuntime.box_long(__cb()))
      }
    } else if __sig == "characteristics()I" {
      match characteristics {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else {
      None
    }
  })
  Spliterator_OfInt::from_jobject(__proxy)
}
