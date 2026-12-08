///|
/// Docs: <https://developer.android.com/reference/android/util/MutableInt>
/// java: android.util.MutableInt
pub struct MutableInt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableInt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableInt with fn from_jobject(obj) {
  MutableInt(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableInt with fn static_class_name() {
  Some(b"android/util/MutableInt")
}

///|
pub impl Eq for MutableInt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableInt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableInt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableInt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableInt with Eq::{equal, not_equal}

///|
pub extend MutableInt with Hash::{hash_combine, hash}

///|
pub extend MutableInt with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableInt with fn to_repr(self) {
  @debug.Repr::opaque_("MutableInt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MutableInt with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableInt {
  fn as_mutable_int(Self) -> MutableInt
}

///|
pub impl IsMutableInt for MutableInt with fn as_mutable_int(self) {
  self
}

///|
pub extend MutableInt with IsMutableInt::{as_mutable_int}

///|
pub impl @JavaLang.IsObject for MutableInt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableInt with @JavaLang.IsObject::{as_object}

///|
let f_mutable_int__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableInt", b"value", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableInt#value>
pub fn MutableInt::get_value(self : MutableInt) -> Int32 {
  f_mutable_int__value.get_i32(self.0)
}

///|
pub fn MutableInt::set_value(self : MutableInt, value : Int32) -> Unit {
  f_mutable_int__value.set_i32(self.0, value)
}

///|
let m_mutable_int__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableInt", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableInt#MutableInt(int)>
pub fn MutableInt::new(value : Int32) -> MutableInt {
  let made = m_mutable_int__new.invoke_new_i32(value)
  match made {
    Some(obj) => MutableInt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableInt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableInt::cast(obj : T) -> MutableInt? {
  @JniRuntime.cast(obj.as_jobject())
}
