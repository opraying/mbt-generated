///|
/// A Spliterator specialized for `double` values.
/// signature: Ljava/lang/Object;Ljava/util/Spliterator$OfPrimitive<Ljava/lang/Double;Ljava/util/function/DoubleConsumer;Ljava/util/Spliterator$OfDouble;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble>
/// java: java.util.Spliterator$OfDouble
pub struct Spliterator_OfDouble(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfDouble with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfDouble with fn from_jobject(
  obj,
) {
  Spliterator_OfDouble(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfDouble with fn static_class_name() {
  Some(b"java/util/Spliterator$OfDouble")
}

///|
pub impl Eq for Spliterator_OfDouble with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spliterator_OfDouble with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spliterator_OfDouble with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterator_OfDouble with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterator_OfDouble with Eq::{equal, not_equal}

///|
pub extend Spliterator_OfDouble with Hash::{hash_combine, hash}

///|
pub extend Spliterator_OfDouble with Show::{output, to_string}

///|
pub impl @debug.Debug for Spliterator_OfDouble with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Spliterator_OfDouble",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterator_OfDouble with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterator_OfDouble {
  fn as_spliterator_of_double(Self) -> Spliterator_OfDouble
}

///|
pub impl IsSpliterator_OfDouble for Spliterator_OfDouble with fn as_spliterator_of_double(
  self,
) {
  self
}

///|
pub extend Spliterator_OfDouble with IsSpliterator_OfDouble::{
  as_spliterator_of_double,
}

///|
pub impl @JavaLang.IsObject for Spliterator_OfDouble with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterator_OfDouble with @JavaLang.IsObject::{as_object}

///|
pub impl IsSpliterator for Spliterator_OfDouble with fn as_spliterator(self) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterator_OfDouble with IsSpliterator::{as_spliterator}

///|
pub impl IsSpliterator_OfPrimitive for Spliterator_OfDouble with fn as_spliterator_of_primitive(
  self,
) {
  Spliterator_OfPrimitive::from_jobject(self.0)
}

///|
pub extend Spliterator_OfDouble with IsSpliterator_OfPrimitive::{
  as_spliterator_of_primitive,
}

///|
let m_spliterator_of_double__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfDouble", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Double;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterator_OfDouble::for_each_remaining(
  self : Spliterator_OfDouble,
  action : T,
) -> Unit {
  m_spliterator_of_double__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_spliterator_of_double__for_each_remaining_double_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfDouble", b"forEachRemaining", b"(Ljava/util/function/DoubleConsumer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#forEachRemaining(java.util.function.DoubleConsumer)>
pub fn[T : @JavaUtilFunction.IsDoubleConsumer] Spliterator_OfDouble::for_each_remaining_double_consumer(
  self : Spliterator_OfDouble,
  action : T,
) -> Unit {
  m_spliterator_of_double__for_each_remaining_double_consumer.invoke_void_obj(
    self.0,
    action.as_double_consumer().as_jobject(),
  )
}

///|
let m_spliterator_of_double__try_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfDouble", b"tryAdvance", b"(Ljava/util/function/Consumer;)Z",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Double;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#tryAdvance(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterator_OfDouble::try_advance(
  self : Spliterator_OfDouble,
  action : T,
) -> Bool {
  let value = m_spliterator_of_double__try_advance.invoke_bool_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
  value
}

///|
let m_spliterator_of_double__try_advance_double_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfDouble", b"tryAdvance", b"(Ljava/util/function/DoubleConsumer;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#tryAdvance(java.util.function.DoubleConsumer)>
pub fn[T : @JavaUtilFunction.IsDoubleConsumer] Spliterator_OfDouble::try_advance_double_consumer(
  self : Spliterator_OfDouble,
  action : T,
) -> Bool {
  let value = m_spliterator_of_double__try_advance_double_consumer.invoke_bool_obj(
    self.0,
    action.as_double_consumer().as_jobject(),
  )
  value
}

///|
let m_spliterator_of_double__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfDouble", b"trySplit", b"()Ljava/util/Spliterator$OfDouble;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#trySplit()>
pub fn Spliterator_OfDouble::try_split(
  self : Spliterator_OfDouble,
) -> Spliterator_OfDouble? {
  let value = m_spliterator_of_double__try_split.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfDouble::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spliterator_OfDouble::cast(
  obj : T,
) -> Spliterator_OfDouble? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an estimate of the number of elements that would be encountered by a `#forEachRemaining` traversal, or returns Long#MAX_VALUE} if infinite, unknown, or too expensive to compute.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#estimateSize()>
pub fn Spliterator_OfDouble::estimate_size(
  self : Spliterator_OfDouble,
) -> Int64 {
  let super_ : Spliterator[@JavaLang.JDouble] = Spliterator::from_jobject(
    self.0,
  )
  super_.estimate_size()
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn Spliterator_OfDouble::exact_size_if_known(
  self : Spliterator_OfDouble,
) -> Int64 {
  let super_ : Spliterator[@JavaLang.JDouble] = Spliterator::from_jobject(
    self.0,
  )
  super_.exact_size_if_known()
}

///|
/// Returns a set of characteristics of this Spliterator and its elements.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#characteristics()>
pub fn Spliterator_OfDouble::characteristics(
  self : Spliterator_OfDouble,
) -> Int32 {
  let super_ : Spliterator[@JavaLang.JDouble] = Spliterator::from_jobject(
    self.0,
  )
  super_.characteristics()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn Spliterator_OfDouble::has_characteristics(
  self : Spliterator_OfDouble,
  characteristics : Int32,
) -> Bool {
  let super_ : Spliterator[@JavaLang.JDouble] = Spliterator::from_jobject(
    self.0,
  )
  super_.has_characteristics(characteristics)
}

///|
/// If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
/// signature: ()Ljava/util/Comparator<-TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getComparator()>
pub fn Spliterator_OfDouble::comparator(
  self : Spliterator_OfDouble,
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[@JavaLang.JDouble] = Spliterator::from_jobject(
    self.0,
  )
  super_.comparator()
}

///|
/// Proxy implementing `java.util.Spliterator$OfDouble`.
pub fn Spliterator_OfDouble::implement(
  try_split? : () -> Spliterator_OfDouble? raise?,
  try_advance_double_consumer? : (@JavaUtilFunction.DoubleConsumer?) -> Bool raise?,
  estimate_size? : () -> Int64 raise?,
  characteristics? : () -> Int32 raise?,
) -> Spliterator_OfDouble raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Spliterator$OfDouble"], (
    __sig,
    __args,
  ) => {
    if __sig == "trySplit()Ljava/util/Spliterator$OfDouble;" {
      match try_split {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "tryAdvance(Ljava/util/function/DoubleConsumer;)Z" &&
      __args.length() >= 1 {
      match try_advance_double_consumer {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 : @JavaUtilFunction.DoubleConsumer? = match __args[0] {
            None => None
            Some(obj) =>
              Some(@JavaUtilFunction.DoubleConsumer::from_jobject(obj))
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
  Spliterator_OfDouble::from_jobject(__proxy)
}
