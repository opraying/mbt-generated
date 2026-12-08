///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UFormat>
/// java: android.icu.text.UFormat
pub struct UFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UFormat with fn from_jobject(obj) {
  UFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for UFormat with fn static_class_name() {
  Some(b"android/icu/text/UFormat")
}

///|
pub impl Eq for UFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UFormat with Eq::{equal, not_equal}

///|
pub extend UFormat with Hash::{hash_combine, hash}

///|
pub extend UFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for UFormat with fn to_repr(self) {
  @debug.Repr::opaque_("UFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsUFormat {
  fn as_u_format(Self) -> UFormat
}

///|
pub impl IsUFormat for UFormat with fn as_u_format(self) {
  self
}

///|
pub extend UFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for UFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for UFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend UFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for UFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for UFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend UFormat with @JavaText.IsFormat::{as_format}

///|
let m_u_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UFormat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UFormat#UFormat()>
pub fn UFormat::new() -> UFormat {
  let made = m_u_format__new.invoke_new_0()
  match made {
    Some(obj) => UFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UFormat::cast(obj : T) -> UFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
