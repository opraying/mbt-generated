///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMergerKt>
/// java: androidx.work.InputMergerKt
pub struct InputMergerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMergerKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMergerKt with fn from_jobject(obj) {
  InputMergerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMergerKt with fn static_class_name() {
  Some(b"androidx/work/InputMergerKt")
}

///|
pub impl Eq for InputMergerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMergerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMergerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMergerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMergerKt with Eq::{equal, not_equal}

///|
pub extend InputMergerKt with Hash::{hash_combine, hash}

///|
pub extend InputMergerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMergerKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMergerKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMergerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMergerKt {
  fn as_input_merger_kt(Self) -> InputMergerKt
}

///|
pub impl IsInputMergerKt for InputMergerKt with fn as_input_merger_kt(self) {
  self
}

///|
pub extend InputMergerKt with IsInputMergerKt::{as_input_merger_kt}

///|
pub impl @JavaLang.IsObject for InputMergerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMergerKt with @JavaLang.IsObject::{as_object}

///|
let m_input_merger_kt__from_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/InputMergerKt", b"fromClassName", b"(Ljava/lang/String;)Landroidx/work/InputMerger;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMergerKt#fromClassName(java.lang.String)>
pub fn InputMergerKt::from_class_name(class_name : String) -> InputMerger? {
  let args = m_input_merger_kt__from_class_name.borrow_args(1)
  args.set_string(0, class_name)
  let value = m_input_merger_kt__from_class_name.invoke_static_obj(args)
  args.drop_locals()
  m_input_merger_kt__from_class_name.release_args()
  match value {
    None => None
    Some(obj) => Some(InputMerger::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMergerKt::cast(
  obj : T,
) -> InputMergerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
