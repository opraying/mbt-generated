///|
/// A container object which may or may not contain a non-`null` value.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Optional>
/// java: java.util.Optional
pub struct Optional[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Optional[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Optional[T] with fn from_jobject(obj) {
  Optional(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Optional[T] with fn static_class_name() {
  Some(b"java/util/Optional")
}

///|
pub impl[T] Eq for Optional[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Optional[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Optional[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Optional with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Optional with Eq::{equal, not_equal}

///|
pub extend Optional with Hash::{hash_combine, hash}

///|
pub extend Optional with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Optional[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Optional", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Optional with @debug.Debug::{to_repr}

///|
pub(open) trait IsOptional {
  fn as_optional(Self) -> Optional[@JniRuntime.JObject]
}

///|
pub impl[T] IsOptional for Optional[T] with fn as_optional(self) {
  Optional::from_jobject(self.0)
}

///|
pub extend Optional with IsOptional::{as_optional}

///|
pub impl[T] @JavaLang.IsObject for Optional[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Optional with @JavaLang.IsObject::{as_object}

///|
let m_optional__empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"empty", b"()Ljava/util/Optional;", true,
)

///|
/// Returns an empty `Optional` instance.
/// signature: <T:Ljava/lang/Object;>()Ljava/util/Optional<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Optional#empty()>
pub fn[T] Optional::empty() -> Optional[T]? {
  let value = m_optional__empty.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
let m_optional__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Indicates whether some other object is "equal to" this `Optional`.
/// Docs: <https://developer.android.com/reference/java/util/Optional#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] Optional::equals(
  self : Optional[T],
  obj : W,
) -> Bool {
  let value = m_optional__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_optional__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"filter", b"(Ljava/util/function/Predicate;)Ljava/util/Optional;",
  false,
)

///|
/// If a value is present, and the value matches the given predicate, returns an `Optional` describing the value, otherwise returns an empty `Optional`.
/// signature: (Ljava/util/function/Predicate<-TT;>;)Ljava/util/Optional<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Optional#filter(java.util.function.Predicate)>
pub fn[T, W : @JavaUtilFunction.IsPredicate] Optional::filter(
  self : Optional[T],
  predicate : W,
) -> Optional[T]? {
  let value = m_optional__filter.invoke_obj_obj(
    self.0,
    predicate.as_predicate().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
let m_optional__flat_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"flatMap", b"(Ljava/util/function/Function;)Ljava/util/Optional;",
  false,
)

///|
/// If a value is present, returns the result of applying the given `Optional`-bearing mapping function to the value, otherwise returns an empty `Optional`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+Ljava/util/Optional<+TU;>;>;)Ljava/util/Optional<TU;>;
/// Docs: <https://developer.android.com/reference/java/util/Optional#flatMap(java.util.function.Function)>
pub fn[T, W : @JavaUtilFunction.IsFunction] Optional::flat_map(
  self : Optional[T],
  mapper : W,
) -> Optional[@JniRuntime.JObject]? {
  let value = m_optional__flat_map.invoke_obj_obj(
    self.0,
    mapper.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
let m_optional__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"get", b"()Ljava/lang/Object;", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/util/Optional#get()>
pub fn[T : @JniRuntime.JavaObject] Optional::get(self : Optional[T]) -> T? {
  let value = m_optional__get.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_optional__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"hashCode", b"()I", false,
)

///|
/// Returns the hash code of the value, if present, otherwise `0` (zero) if no value is present.
/// Docs: <https://developer.android.com/reference/java/util/Optional#hashCode()>
pub fn[T] Optional::hash_code(self : Optional[T]) -> Int32 {
  let value = m_optional__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_optional__if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"ifPresent", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// If a value is present, performs the given action with the value, otherwise does nothing.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Optional#ifPresent(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] Optional::if_present(
  self : Optional[T],
  action : W,
) -> Unit {
  m_optional__if_present.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_optional__if_present_or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"ifPresentOrElse", b"(Ljava/util/function/Consumer;Ljava/lang/Runnable;)V",
  false,
)

///|
/// If a value is present, performs the given action with the value, otherwise performs the given empty-based action.
/// signature: (Ljava/util/function/Consumer<-TT;>;Ljava/lang/Runnable;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Optional#ifPresentOrElse(java.util.function.Consumer,%20java.lang.Runnable)>
pub fn[T, T0 : @JavaUtilFunction.IsConsumer, T1 : @JavaLang.IsRunnable] Optional::if_present_or_else(
  self : Optional[T],
  action : T0,
  empty_action : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_optional__if_present_or_else.invoke_void_obj_obj(
    self.0,
    action.as_consumer().as_jobject(),
    empty_action.as_runnable().as_jobject(),
  )
}

///|
pub fn Optional::if_present_or_else_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"isEmpty", b"()Z", false,
)

///|
/// If a value is not present, returns `true`, otherwise `false`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Optional#isEmpty()>
pub fn[T] Optional::is_empty(
  self : Optional[T],
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional__is_empty.invoke_bool_0(self.0)
  value
}

///|
pub fn Optional::is_empty_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional__is_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"isPresent", b"()Z", false,
)

///|
/// If a value is present, returns `true`, otherwise `false`.
/// Docs: <https://developer.android.com/reference/java/util/Optional#isPresent()>
pub fn[T] Optional::is_present(self : Optional[T]) -> Bool {
  let value = m_optional__is_present.invoke_bool_0(self.0)
  value
}

///|
let m_optional__map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"map", b"(Ljava/util/function/Function;)Ljava/util/Optional;",
  false,
)

///|
/// If a value is present, returns an `Optional` describing (as if by `#ofNullable`) the result of applying the given mapping function to the value, otherwise returns an empty `Optional`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Optional<TU;>;
/// Docs: <https://developer.android.com/reference/java/util/Optional#map(java.util.function.Function)>
pub fn[T, W : @JavaUtilFunction.IsFunction] Optional::map(
  self : Optional[T],
  mapper : W,
) -> Optional[@JniRuntime.JObject]? {
  let value = m_optional__map.invoke_obj_obj(
    self.0,
    mapper.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
let m_optional__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"of", b"(Ljava/lang/Object;)Ljava/util/Optional;", true,
)

///|
/// Returns an `Optional` describing the given non-`null` value.
/// signature: <T:Ljava/lang/Object;>(TT;)Ljava/util/Optional<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Optional#of(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Optional::of(value : T) -> Optional[T]? {
  let value = m_optional__of.invoke_static_obj_obj(value.as_jobject())
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
let m_optional__of_nullable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"ofNullable", b"(Ljava/lang/Object;)Ljava/util/Optional;",
  true,
)

///|
/// Returns an `Optional` describing the given value, if non-`null`, otherwise returns an empty `Optional`.
/// signature: <T:Ljava/lang/Object;>(TT;)Ljava/util/Optional<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Optional#ofNullable(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Optional::of_nullable(
  value : T,
) -> Optional[T]? {
  let value = m_optional__of_nullable.invoke_static_obj_obj(value.as_jobject())
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
let m_optional__or_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"or", b"(Ljava/util/function/Supplier;)Ljava/util/Optional;",
  false,
)

///|
/// If a value is present, returns an `Optional` describing the value, otherwise returns an `Optional` produced by the supplying function.
/// signature: (Ljava/util/function/Supplier<+Ljava/util/Optional<+TT;>;>;)Ljava/util/Optional<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Optional#or(java.util.function.Supplier)>
pub fn[T, W : @JavaUtilFunction.IsSupplier] Optional::or_(
  self : Optional[T],
  supplier : W,
) -> Optional[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional__or_.invoke_obj_obj(
    self.0,
    supplier.as_supplier().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
pub fn Optional::or__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional__or_else : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"orElse", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// If a value is present, returns the value, otherwise returns `other`.
/// signature: (TT;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Optional#orElse(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Optional::or_else(
  self : Optional[T],
  other : T,
) -> T? {
  let value = m_optional__or_else.invoke_obj_obj(self.0, other.as_jobject())
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_optional__or_else_get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"orElseGet", b"(Ljava/util/function/Supplier;)Ljava/lang/Object;",
  false,
)

///|
/// If a value is present, returns the value, otherwise returns the result produced by the supplying function.
/// signature: (Ljava/util/function/Supplier<+TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/util/Optional#orElseGet(java.util.function.Supplier)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaUtilFunction.IsSupplier] Optional::or_else_get(
  self : Optional[T],
  supplier : W,
) -> T? {
  let value = m_optional__or_else_get.invoke_obj_obj(
    self.0,
    supplier.as_supplier().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_optional__or_else_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"orElseThrow", b"(Ljava/util/function/Supplier;)Ljava/lang/Object;",
  false,
)

///|
/// If a value is present, returns the value, otherwise throws an exception produced by the exception supplying function.
/// signature: <X:Ljava/lang/Throwable;>(Ljava/util/function/Supplier<+TX;>;)TT;^TX;
/// Docs: <https://developer.android.com/reference/java/util/Optional#orElseThrow(java.util.function.Supplier)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaUtilFunction.IsSupplier] Optional::or_else_throw(
  self : Optional[T],
  exception_supplier : W,
) -> T? raise @JniRuntime.JniError {
  let value = m_optional__or_else_throw.invoke_obj_obj(
    self.0,
    exception_supplier.as_supplier().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_optional__or_else_throw_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"orElseThrow", b"()Ljava/lang/Object;", false,
)

///|
/// If a value is present, returns the value, otherwise throws `NoSuchElementException`.
/// signature: ()TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Optional#orElseThrow()>
pub fn[T : @JniRuntime.JavaObject] Optional::or_else_throw_noargs(
  self : Optional[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional__or_else_throw_noargs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn Optional::or_else_throw_noargs_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"stream", b"()Ljava/util/stream/Stream;", false,
)

///|
/// If a value is present, returns a sequential `Stream` containing only that value, otherwise returns an empty `Stream`.
/// signature: ()Ljava/util/stream/Stream<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Optional#stream()>
pub fn[T] Optional::stream(
  self : Optional[T],
) -> @JavaUtilStream.Stream[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_optional__stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn Optional::stream_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_optional__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Optional", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a non-empty string representation of this `Optional` suitable for debugging.
/// Docs: <https://developer.android.com/reference/java/util/Optional#toString()>
pub fn[T] Optional::to_string_(self : Optional[T]) -> String? {
  let value = m_optional__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Optional::cast(obj : W) -> Optional[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
