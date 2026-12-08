///|
/// Docs: <https://developer.android.com/reference/android/util/MutableLong>
/// java: android.util.MutableLong
pub struct MutableLong(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableLong with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableLong with fn from_jobject(obj) {
  MutableLong(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableLong with fn static_class_name() {
  Some(b"android/util/MutableLong")
}

///|
pub impl Eq for MutableLong with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableLong with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableLong with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableLong with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableLong with Eq::{equal, not_equal}

///|
pub extend MutableLong with Hash::{hash_combine, hash}

///|
pub extend MutableLong with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableLong with fn to_repr(self) {
  @debug.Repr::opaque_("MutableLong", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MutableLong with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableLong {
  fn as_mutable_long(Self) -> MutableLong
}

///|
pub impl IsMutableLong for MutableLong with fn as_mutable_long(self) {
  self
}

///|
pub extend MutableLong with IsMutableLong::{as_mutable_long}

///|
pub impl @JavaLang.IsObject for MutableLong with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableLong with @JavaLang.IsObject::{as_object}

///|
let f_mutable_long__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableLong", b"value", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableLong#value>
pub fn MutableLong::get_value(self : MutableLong) -> Int64 {
  f_mutable_long__value.get_i64(self.0)
}

///|
pub fn MutableLong::set_value(self : MutableLong, value : Int64) -> Unit {
  f_mutable_long__value.set_i64(self.0, value)
}

///|
let m_mutable_long__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableLong", b"<init>", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableLong#MutableLong(long)>
pub fn MutableLong::new(value : Int64) -> MutableLong {
  let args = m_mutable_long__new.borrow_args(1)
  args.set_i64(0, value)
  let made = m_mutable_long__new.invoke_new(args)
  m_mutable_long__new.release_args()
  match made {
    Some(obj) => MutableLong::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableLong::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableLong::cast(obj : T) -> MutableLong? {
  @JniRuntime.cast(obj.as_jobject())
}
