///|
/// Docs: <https://developer.android.com/reference/android/util/MutableChar>
/// java: android.util.MutableChar
pub struct MutableChar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableChar with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableChar with fn from_jobject(obj) {
  MutableChar(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableChar with fn static_class_name() {
  Some(b"android/util/MutableChar")
}

///|
pub impl Eq for MutableChar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableChar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableChar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableChar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableChar with Eq::{equal, not_equal}

///|
pub extend MutableChar with Hash::{hash_combine, hash}

///|
pub extend MutableChar with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableChar with fn to_repr(self) {
  @debug.Repr::opaque_("MutableChar", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MutableChar with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableChar {
  fn as_mutable_char(Self) -> MutableChar
}

///|
pub impl IsMutableChar for MutableChar with fn as_mutable_char(self) {
  self
}

///|
pub extend MutableChar with IsMutableChar::{as_mutable_char}

///|
pub impl @JavaLang.IsObject for MutableChar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableChar with @JavaLang.IsObject::{as_object}

///|
let f_mutable_char__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableChar", b"value", b"C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableChar#value>
pub fn MutableChar::get_value(self : MutableChar) -> UInt16 {
  f_mutable_char__value.get_char(self.0)
}

///|
pub fn MutableChar::set_value(self : MutableChar, value : UInt16) -> Unit {
  f_mutable_char__value.set_char(self.0, value)
}

///|
let m_mutable_char__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableChar", b"<init>", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableChar#MutableChar(char)>
pub fn MutableChar::new(value : UInt16) -> MutableChar {
  let args = m_mutable_char__new.borrow_args(1)
  args.set_u16(0, value)
  let made = m_mutable_char__new.invoke_new(args)
  m_mutable_char__new.release_args()
  match made {
    Some(obj) => MutableChar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableChar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableChar::cast(obj : T) -> MutableChar? {
  @JniRuntime.cast(obj.as_jobject())
}
