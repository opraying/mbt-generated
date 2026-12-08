///|
/// Docs: <https://developer.android.com/reference/android/util/MutableBoolean>
/// java: android.util.MutableBoolean
pub struct MutableBoolean(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableBoolean with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableBoolean with fn from_jobject(obj) {
  MutableBoolean(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableBoolean with fn static_class_name() {
  Some(b"android/util/MutableBoolean")
}

///|
pub impl Eq for MutableBoolean with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableBoolean with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableBoolean with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableBoolean with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableBoolean with Eq::{equal, not_equal}

///|
pub extend MutableBoolean with Hash::{hash_combine, hash}

///|
pub extend MutableBoolean with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableBoolean with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MutableBoolean",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MutableBoolean with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableBoolean {
  fn as_mutable_boolean(Self) -> MutableBoolean
}

///|
pub impl IsMutableBoolean for MutableBoolean with fn as_mutable_boolean(self) {
  self
}

///|
pub extend MutableBoolean with IsMutableBoolean::{as_mutable_boolean}

///|
pub impl @JavaLang.IsObject for MutableBoolean with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableBoolean with @JavaLang.IsObject::{as_object}

///|
let f_mutable_boolean__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/MutableBoolean", b"value", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableBoolean#value>
pub fn MutableBoolean::get_value(self : MutableBoolean) -> Bool {
  f_mutable_boolean__value.get_bool(self.0)
}

///|
pub fn MutableBoolean::set_value(self : MutableBoolean, value : Bool) -> Unit {
  f_mutable_boolean__value.set_bool(self.0, value)
}

///|
let m_mutable_boolean__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MutableBoolean", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MutableBoolean#MutableBoolean(boolean)>
pub fn MutableBoolean::new(value : Bool) -> MutableBoolean {
  let args = m_mutable_boolean__new.borrow_args(1)
  args.set_bool(0, value)
  let made = m_mutable_boolean__new.invoke_new(args)
  m_mutable_boolean__new.release_args()
  match made {
    Some(obj) => MutableBoolean::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableBoolean::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableBoolean::cast(
  obj : T,
) -> MutableBoolean? {
  @JniRuntime.cast(obj.as_jobject())
}
