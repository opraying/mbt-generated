///|
/// Docs: <https://developer.android.com/reference/android/util/MutableFloat>
/// java: android.util.MutableFloat
pub struct MutableFloat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableFloat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableFloat with fn from_jobject(obj) {
  MutableFloat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableFloat with fn static_class_name() {
  Some(b"android/util/MutableFloat")
}

///|
pub impl Eq for MutableFloat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableFloat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableFloat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableFloat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableFloat with Eq::{equal, not_equal}

///|
pub extend MutableFloat with Hash::{hash_combine, hash}

///|
pub extend MutableFloat with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableFloat with fn to_repr(self) {
  @debug.Repr::opaque_("MutableFloat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MutableFloat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableFloat {
  fn as_mutable_float(Self) -> MutableFloat
}

///|
pub impl IsMutableFloat for MutableFloat with fn as_mutable_float(self) {
  self
}

///|
pub extend MutableFloat with IsMutableFloat::{as_mutable_float}

///|
pub impl @JavaLang.IsObject for MutableFloat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableFloat with @JavaLang.IsObject::{as_object}

///|
let f_mutable_float__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableFloat", b"value", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableFloat#value>
pub fn MutableFloat::get_value(self : MutableFloat) -> Float {
  f_mutable_float__value.get_f32(self.0)
}

///|
pub fn MutableFloat::set_value(self : MutableFloat, value : Float) -> Unit {
  f_mutable_float__value.set_f32(self.0, value)
}

///|
let m_mutable_float__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableFloat", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableFloat#MutableFloat(float)>
pub fn MutableFloat::new(value : Float) -> MutableFloat {
  let args = m_mutable_float__new.borrow_args(1)
  args.set_f32(0, value)
  let made = m_mutable_float__new.invoke_new(args)
  m_mutable_float__new.release_args()
  match made {
    Some(obj) => MutableFloat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableFloat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableFloat::cast(obj : T) -> MutableFloat? {
  @JniRuntime.cast(obj.as_jobject())
}
