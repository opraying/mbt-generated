///|
/// Docs: <https://developer.android.com/reference/android/util/MutableShort>
/// java: android.util.MutableShort
pub struct MutableShort(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableShort with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableShort with fn from_jobject(obj) {
  MutableShort(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableShort with fn static_class_name() {
  Some(b"android/util/MutableShort")
}

///|
pub impl Eq for MutableShort with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableShort with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableShort with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableShort with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableShort with Eq::{equal, not_equal}

///|
pub extend MutableShort with Hash::{hash_combine, hash}

///|
pub extend MutableShort with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableShort with fn to_repr(self) {
  @debug.Repr::opaque_("MutableShort", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MutableShort with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableShort {
  fn as_mutable_short(Self) -> MutableShort
}

///|
pub impl IsMutableShort for MutableShort with fn as_mutable_short(self) {
  self
}

///|
pub extend MutableShort with IsMutableShort::{as_mutable_short}

///|
pub impl @JavaLang.IsObject for MutableShort with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableShort with @JavaLang.IsObject::{as_object}

///|
let f_mutable_short__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableShort", b"value", b"S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableShort#value>
pub fn MutableShort::get_value(self : MutableShort) -> Int16 {
  f_mutable_short__value.get_i16(self.0)
}

///|
pub fn MutableShort::set_value(self : MutableShort, value : Int16) -> Unit {
  f_mutable_short__value.set_i16(self.0, value)
}

///|
let m_mutable_short__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableShort", b"<init>", b"(S)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableShort#MutableShort(short)>
pub fn MutableShort::new(value : Int16) -> MutableShort {
  let args = m_mutable_short__new.borrow_args(1)
  args.set_i16(0, value)
  let made = m_mutable_short__new.invoke_new(args)
  m_mutable_short__new.release_args()
  match made {
    Some(obj) => MutableShort::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableShort::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableShort::cast(obj : T) -> MutableShort? {
  @JniRuntime.cast(obj.as_jobject())
}
