///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CodingErrorAction>
/// java: java.nio.charset.CodingErrorAction
pub struct CodingErrorAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CodingErrorAction with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CodingErrorAction with fn from_jobject(obj) {
  CodingErrorAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for CodingErrorAction with fn static_class_name() {
  Some(b"java/nio/charset/CodingErrorAction")
}

///|
pub impl Eq for CodingErrorAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CodingErrorAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CodingErrorAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CodingErrorAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CodingErrorAction with Eq::{equal, not_equal}

///|
pub extend CodingErrorAction with Hash::{hash_combine, hash}

///|
pub extend CodingErrorAction with Show::{output, to_string}

///|
pub impl @debug.Debug for CodingErrorAction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CodingErrorAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CodingErrorAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsCodingErrorAction {
  fn as_coding_error_action(Self) -> CodingErrorAction
}

///|
pub impl IsCodingErrorAction for CodingErrorAction with fn as_coding_error_action(
  self,
) {
  self
}

///|
pub extend CodingErrorAction with IsCodingErrorAction::{as_coding_error_action}

///|
pub impl @JavaLang.IsObject for CodingErrorAction with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CodingErrorAction with @JavaLang.IsObject::{as_object}

///|
let f_coding_error_action__ignore : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/CodingErrorAction", b"IGNORE", b"Ljava/nio/charset/CodingErrorAction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CodingErrorAction#IGNORE>
pub fn CodingErrorAction::get_ignore() -> CodingErrorAction? {
  match f_coding_error_action__ignore.get_static_obj() {
    None => None
    Some(obj) => Some(CodingErrorAction::from_jobject(obj))
  }
}

///|
let f_coding_error_action__replace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/CodingErrorAction", b"REPLACE", b"Ljava/nio/charset/CodingErrorAction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CodingErrorAction#REPLACE>
pub fn CodingErrorAction::get_replace() -> CodingErrorAction? {
  match f_coding_error_action__replace.get_static_obj() {
    None => None
    Some(obj) => Some(CodingErrorAction::from_jobject(obj))
  }
}

///|
let f_coding_error_action__report : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/CodingErrorAction", b"REPORT", b"Ljava/nio/charset/CodingErrorAction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CodingErrorAction#REPORT>
pub fn CodingErrorAction::get_report() -> CodingErrorAction? {
  match f_coding_error_action__report.get_static_obj() {
    None => None
    Some(obj) => Some(CodingErrorAction::from_jobject(obj))
  }
}

///|
let m_coding_error_action__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CodingErrorAction", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CodingErrorAction#toString()>
pub fn CodingErrorAction::to_string_(self : CodingErrorAction) -> String? {
  let value = m_coding_error_action__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CodingErrorAction::cast(
  obj : T,
) -> CodingErrorAction? {
  @JniRuntime.cast(obj.as_jobject())
}
