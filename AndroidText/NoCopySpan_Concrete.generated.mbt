///|
/// Convenience equivalent for when you would just want a new Object() for a span but want it to be no-copy.
/// Docs: <https://developer.android.com/reference/android/text/NoCopySpan.Concrete>
/// java: android.text.NoCopySpan$Concrete
pub struct NoCopySpan_Concrete(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoCopySpan_Concrete with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoCopySpan_Concrete with fn from_jobject(
  obj,
) {
  NoCopySpan_Concrete(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoCopySpan_Concrete with fn static_class_name() {
  Some(b"android/text/NoCopySpan$Concrete")
}

///|
pub impl Eq for NoCopySpan_Concrete with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoCopySpan_Concrete with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoCopySpan_Concrete with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoCopySpan_Concrete with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoCopySpan_Concrete with Eq::{equal, not_equal}

///|
pub extend NoCopySpan_Concrete with Hash::{hash_combine, hash}

///|
pub extend NoCopySpan_Concrete with Show::{output, to_string}

///|
pub impl @debug.Debug for NoCopySpan_Concrete with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoCopySpan_Concrete",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoCopySpan_Concrete with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoCopySpan_Concrete {
  fn as_no_copy_span_concrete(Self) -> NoCopySpan_Concrete
}

///|
pub impl IsNoCopySpan_Concrete for NoCopySpan_Concrete with fn as_no_copy_span_concrete(
  self,
) {
  self
}

///|
pub extend NoCopySpan_Concrete with IsNoCopySpan_Concrete::{
  as_no_copy_span_concrete,
}

///|
pub impl IsNoCopySpan for NoCopySpan_Concrete with fn as_no_copy_span(self) {
  NoCopySpan::from_jobject(self.0)
}

///|
pub extend NoCopySpan_Concrete with IsNoCopySpan::{as_no_copy_span}

///|
pub impl @JavaLang.IsObject for NoCopySpan_Concrete with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoCopySpan_Concrete with @JavaLang.IsObject::{as_object}

///|
let m_no_copy_span_concrete__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/NoCopySpan$Concrete", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/NoCopySpan.Concrete#Concrete()>
pub fn NoCopySpan_Concrete::new() -> NoCopySpan_Concrete {
  let made = m_no_copy_span_concrete__new.invoke_new_0()
  match made {
    Some(obj) => NoCopySpan_Concrete::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoCopySpan_Concrete::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoCopySpan_Concrete::cast(
  obj : T,
) -> NoCopySpan_Concrete? {
  @JniRuntime.cast(obj.as_jobject())
}
