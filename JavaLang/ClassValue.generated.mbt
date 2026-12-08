///|
/// Lazily associate a computed value with (potentially) every type.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/ClassValue>
/// java: java.lang.ClassValue
pub struct ClassValue[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ClassValue[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ClassValue[T] with fn from_jobject(obj) {
  ClassValue(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ClassValue[T] with fn static_class_name() {
  Some(b"java/lang/ClassValue")
}

///|
pub impl[T] Eq for ClassValue[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ClassValue[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ClassValue[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClassValue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClassValue with Eq::{equal, not_equal}

///|
pub extend ClassValue with Hash::{hash_combine, hash}

///|
pub extend ClassValue with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ClassValue[T] with fn to_repr(self) {
  @debug.Repr::opaque_("ClassValue", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ClassValue with @debug.Debug::{to_repr}

///|
pub(open) trait IsClassValue {
  fn as_class_value(Self) -> ClassValue[@JniRuntime.JObject]
}

///|
pub impl[T] IsClassValue for ClassValue[T] with fn as_class_value(self) {
  ClassValue::from_jobject(self.0)
}

///|
pub extend ClassValue with IsClassValue::{as_class_value}

///|
pub impl[T] IsObject for ClassValue[T] with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ClassValue with IsObject::{as_object}

///|
let m_class_value__compute_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassValue", b"computeValue", b"(Ljava/lang/Class;)Ljava/lang/Object;",
  false,
)

///|
/// Computes the given class's derived value for this `ClassValue`.
/// signature: (Ljava/lang/Class<*>;)TT;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/ClassValue#computeValue(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject, W : IsClass] ClassValue::compute_value(
  self : ClassValue[T],
  type_ : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class_value__compute_value.invoke_obj_obj(
    self.0,
    type_.as_class().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn ClassValue::compute_value_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class_value__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassValue", b"get", b"(Ljava/lang/Class;)Ljava/lang/Object;", false,
)

///|
/// Returns the value for the given class.
/// signature: (Ljava/lang/Class<*>;)TT;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/ClassValue#get(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject, W : IsClass] ClassValue::get(
  self : ClassValue[T],
  type_ : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class_value__get.invoke_obj_obj(
    self.0,
    type_.as_class().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn ClassValue::get_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class_value__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassValue", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/ClassValue#ClassValue()>
pub fn[T] ClassValue::new() -> ClassValue[T] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_class_value__new.invoke_new_0()
  match made {
    Some(obj) => ClassValue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassValue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ClassValue::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class_value__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassValue", b"remove", b"(Ljava/lang/Class;)V", false,
)

///|
/// Removes the associated value for the given class.
/// signature: (Ljava/lang/Class<*>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/ClassValue#remove(java.lang.Class)>
pub fn[T, W : IsClass] ClassValue::remove(
  self : ClassValue[T],
  type_ : W,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_class_value__remove.invoke_void_obj(self.0, type_.as_class().as_jobject())
}

///|
pub fn ClassValue::remove_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ClassValue::cast(
  obj : W,
) -> ClassValue[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
