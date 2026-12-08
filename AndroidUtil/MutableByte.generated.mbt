///|
/// Docs: <https://developer.android.com/reference/android/util/MutableByte>
/// java: android.util.MutableByte
pub struct MutableByte(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableByte with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableByte with fn from_jobject(obj) {
  MutableByte(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableByte with fn static_class_name() {
  Some(b"android/util/MutableByte")
}

///|
pub impl Eq for MutableByte with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableByte with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableByte with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableByte with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableByte with Eq::{equal, not_equal}

///|
pub extend MutableByte with Hash::{hash_combine, hash}

///|
pub extend MutableByte with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableByte with fn to_repr(self) {
  @debug.Repr::opaque_("MutableByte", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MutableByte with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableByte {
  fn as_mutable_byte(Self) -> MutableByte
}

///|
pub impl IsMutableByte for MutableByte with fn as_mutable_byte(self) {
  self
}

///|
pub extend MutableByte with IsMutableByte::{as_mutable_byte}

///|
pub impl @JavaLang.IsObject for MutableByte with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableByte with @JavaLang.IsObject::{as_object}

///|
let f_mutable_byte__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableByte", b"value", b"B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableByte#value>
pub fn MutableByte::get_value(self : MutableByte) -> Byte {
  f_mutable_byte__value.get_byte(self.0)
}

///|
pub fn MutableByte::set_value(self : MutableByte, value : Byte) -> Unit {
  f_mutable_byte__value.set_byte(self.0, value)
}

///|
let m_mutable_byte__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableByte", b"<init>", b"(B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableByte#MutableByte(byte)>
pub fn MutableByte::new(value : Byte) -> MutableByte {
  let args = m_mutable_byte__new.borrow_args(1)
  args.set_byte(0, value)
  let made = m_mutable_byte__new.invoke_new(args)
  m_mutable_byte__new.release_args()
  match made {
    Some(obj) => MutableByte::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableByte::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableByte::cast(obj : T) -> MutableByte? {
  @JniRuntime.cast(obj.as_jobject())
}
