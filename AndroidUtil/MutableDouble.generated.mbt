///|
/// Docs: <https://developer.android.com/reference/android/util/MutableDouble>
/// java: android.util.MutableDouble
pub struct MutableDouble(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableDouble with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableDouble with fn from_jobject(obj) {
  MutableDouble(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableDouble with fn static_class_name() {
  Some(b"android/util/MutableDouble")
}

///|
pub impl Eq for MutableDouble with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableDouble with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableDouble with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableDouble with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableDouble with Eq::{equal, not_equal}

///|
pub extend MutableDouble with Hash::{hash_combine, hash}

///|
pub extend MutableDouble with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableDouble with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MutableDouble",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MutableDouble with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableDouble {
  fn as_mutable_double(Self) -> MutableDouble
}

///|
pub impl IsMutableDouble for MutableDouble with fn as_mutable_double(self) {
  self
}

///|
pub extend MutableDouble with IsMutableDouble::{as_mutable_double}

///|
pub impl @JavaLang.IsObject for MutableDouble with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableDouble with @JavaLang.IsObject::{as_object}

///|
let f_mutable_double__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableDouble", b"value", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableDouble#value>
pub fn MutableDouble::get_value(self : MutableDouble) -> Double {
  f_mutable_double__value.get_f64(self.0)
}

///|
pub fn MutableDouble::set_value(self : MutableDouble, value : Double) -> Unit {
  f_mutable_double__value.set_f64(self.0, value)
}

///|
let m_mutable_double__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableDouble", b"<init>", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableDouble#MutableDouble(double)>
pub fn MutableDouble::new(value : Double) -> MutableDouble {
  let args = m_mutable_double__new.borrow_args(1)
  args.set_f64(0, value)
  let made = m_mutable_double__new.invoke_new(args)
  m_mutable_double__new.release_args()
  match made {
    Some(obj) => MutableDouble::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableDouble::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableDouble::cast(
  obj : T,
) -> MutableDouble? {
  @JniRuntime.cast(obj.as_jobject())
}
