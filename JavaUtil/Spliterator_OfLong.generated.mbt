///|
/// A Spliterator specialized for `long` values.
/// signature: Ljava/lang/Object;Ljava/util/Spliterator$OfPrimitive<Ljava/lang/Long;Ljava/util/function/LongConsumer;Ljava/util/Spliterator$OfLong;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong>
/// java: java.util.Spliterator$OfLong
pub struct Spliterator_OfLong(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfLong with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfLong with fn from_jobject(obj) {
  Spliterator_OfLong(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spliterator_OfLong with fn static_class_name() {
  Some(b"java/util/Spliterator$OfLong")
}

///|
pub impl Eq for Spliterator_OfLong with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spliterator_OfLong with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spliterator_OfLong with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterator_OfLong with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterator_OfLong with Eq::{equal, not_equal}

///|
pub extend Spliterator_OfLong with Hash::{hash_combine, hash}

///|
pub extend Spliterator_OfLong with Show::{output, to_string}

///|
pub impl @debug.Debug for Spliterator_OfLong with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Spliterator_OfLong",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterator_OfLong with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterator_OfLong {
  fn as_spliterator_of_long(Self) -> Spliterator_OfLong
}

///|
pub impl IsSpliterator_OfLong for Spliterator_OfLong with fn as_spliterator_of_long(
  self,
) {
  self
}

///|
pub extend Spliterator_OfLong with IsSpliterator_OfLong::{
  as_spliterator_of_long,
}

///|
pub impl @JavaLang.IsObject for Spliterator_OfLong with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterator_OfLong with @JavaLang.IsObject::{as_object}

///|
pub impl IsSpliterator for Spliterator_OfLong with fn as_spliterator(self) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterator_OfLong with IsSpliterator::{as_spliterator}

///|
pub impl IsSpliterator_OfPrimitive for Spliterator_OfLong with fn as_spliterator_of_primitive(
  self,
) {
  Spliterator_OfPrimitive::from_jobject(self.0)
}

///|
pub extend Spliterator_OfLong with IsSpliterator_OfPrimitive::{
  as_spliterator_of_primitive,
}

///|
let m_spliterator_of_long__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfLong", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Long;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterator_OfLong::for_each_remaining(
  self : Spliterator_OfLong,
  action : T,
) -> Unit {
  m_spliterator_of_long__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_spliterator_of_long__for_each_remaining_long_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfLong", b"forEachRemaining", b"(Ljava/util/function/LongConsumer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#forEachRemaining(java.util.function.LongConsumer)>
pub fn[T : @JavaUtilFunction.IsLongConsumer] Spliterator_OfLong::for_each_remaining_long_consumer(
  self : Spliterator_OfLong,
  action : T,
) -> Unit {
  m_spliterator_of_long__for_each_remaining_long_consumer.invoke_void_obj(
    self.0,
    action.as_long_consumer().as_jobject(),
  )
}

///|
let m_spliterator_of_long__try_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfLong", b"tryAdvance", b"(Ljava/util/function/Consumer;)Z",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Long;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#tryAdvance(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterator_OfLong::try_advance(
  self : Spliterator_OfLong,
  action : T,
) -> Bool {
  let value = m_spliterator_of_long__try_advance.invoke_bool_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
  value
}

///|
let m_spliterator_of_long__try_advance_long_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfLong", b"tryAdvance", b"(Ljava/util/function/LongConsumer;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#tryAdvance(java.util.function.LongConsumer)>
pub fn[T : @JavaUtilFunction.IsLongConsumer] Spliterator_OfLong::try_advance_long_consumer(
  self : Spliterator_OfLong,
  action : T,
) -> Bool {
  let value = m_spliterator_of_long__try_advance_long_consumer.invoke_bool_obj(
    self.0,
    action.as_long_consumer().as_jobject(),
  )
  value
}

///|
let m_spliterator_of_long__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfLong", b"trySplit", b"()Ljava/util/Spliterator$OfLong;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#trySplit()>
pub fn Spliterator_OfLong::try_split(
  self : Spliterator_OfLong,
) -> Spliterator_OfLong? {
  let value = m_spliterator_of_long__try_split.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfLong::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spliterator_OfLong::cast(
  obj : T,
) -> Spliterator_OfLong? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an estimate of the number of elements that would be encountered by a `#forEachRemaining` traversal, or returns Long#MAX_VALUE} if infinite, unknown, or too expensive to compute.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#estimateSize()>
pub fn Spliterator_OfLong::estimate_size(self : Spliterator_OfLong) -> Int64 {
  let super_ : Spliterator[@JavaLang.Long] = Spliterator::from_jobject(self.0)
  super_.estimate_size()
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn Spliterator_OfLong::exact_size_if_known(
  self : Spliterator_OfLong,
) -> Int64 {
  let super_ : Spliterator[@JavaLang.Long] = Spliterator::from_jobject(self.0)
  super_.exact_size_if_known()
}

///|
/// Returns a set of characteristics of this Spliterator and its elements.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#characteristics()>
pub fn Spliterator_OfLong::characteristics(self : Spliterator_OfLong) -> Int32 {
  let super_ : Spliterator[@JavaLang.Long] = Spliterator::from_jobject(self.0)
  super_.characteristics()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn Spliterator_OfLong::has_characteristics(
  self : Spliterator_OfLong,
  characteristics : Int32,
) -> Bool {
  let super_ : Spliterator[@JavaLang.Long] = Spliterator::from_jobject(self.0)
  super_.has_characteristics(characteristics)
}

///|
/// If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
/// signature: ()Ljava/util/Comparator<-TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getComparator()>
pub fn Spliterator_OfLong::comparator(
  self : Spliterator_OfLong,
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[@JavaLang.Long] = Spliterator::from_jobject(self.0)
  super_.comparator()
}

///|
/// Proxy implementing `java.util.Spliterator$OfLong`.
pub fn Spliterator_OfLong::implement(
  try_split? : () -> Spliterator_OfLong? raise?,
  try_advance_long_consumer? : (@JavaUtilFunction.LongConsumer?) -> Bool raise?,
  estimate_size? : () -> Int64 raise?,
  characteristics? : () -> Int32 raise?,
) -> Spliterator_OfLong raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Spliterator$OfLong"], (
    __sig,
    __args,
  ) => {
    if __sig == "trySplit()Ljava/util/Spliterator$OfLong;" {
      match try_split {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "tryAdvance(Ljava/util/function/LongConsumer;)Z" &&
      __args.length() >= 1 {
      match try_advance_long_consumer {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 : @JavaUtilFunction.LongConsumer? = match __args[0] {
            None => None
            Some(obj) => Some(@JavaUtilFunction.LongConsumer::from_jobject(obj))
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
  Spliterator_OfLong::from_jobject(__proxy)
}
