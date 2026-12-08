///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/WithHint>
/// java: androidx.appcompat.widget.WithHint
pub struct WithHint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WithHint with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WithHint with fn from_jobject(obj) {
  WithHint(obj)
}

///|
pub impl @JniRuntime.JavaObject for WithHint with fn static_class_name() {
  Some(b"androidx/appcompat/widget/WithHint")
}

///|
pub impl Eq for WithHint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WithHint with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WithHint with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WithHint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WithHint with Eq::{equal, not_equal}

///|
pub extend WithHint with Hash::{hash_combine, hash}

///|
pub extend WithHint with Show::{output, to_string}

///|
pub impl @debug.Debug for WithHint with fn to_repr(self) {
  @debug.Repr::opaque_("WithHint", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WithHint with @debug.Debug::{to_repr}

///|
pub(open) trait IsWithHint {
  fn as_with_hint(Self) -> WithHint
}

///|
pub impl IsWithHint for WithHint with fn as_with_hint(self) {
  self
}

///|
pub extend WithHint with IsWithHint::{as_with_hint}

///|
pub impl @JavaLang.IsObject for WithHint with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WithHint with @JavaLang.IsObject::{as_object}

///|
let m_with_hint__hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/WithHint", b"getHint", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the hint which is displayed in the floating label, if enabled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/WithHint#getHint()>
pub fn WithHint::hint(self : WithHint) -> @JavaLang.CharSequence? {
  let value = m_with_hint__hint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WithHint::cast(obj : T) -> WithHint? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.WithHint.getHint`.
pub fn WithHint::implement(
  hint : () -> @JavaLang.CharSequence? raise?,
) -> WithHint raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/WithHint"],
    (__sig, _args) => {
      if __sig == "getHint()Ljava/lang/CharSequence;" {
        match hint() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  WithHint::from_jobject(__proxy)
}
