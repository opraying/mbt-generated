///|
/// Preconditions for use within this library.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Preconditions>
/// java: androidx.wear.protolayout.expression.Preconditions
pub struct Preconditions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Preconditions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Preconditions with fn from_jobject(obj) {
  Preconditions(obj)
}

///|
pub impl @JniRuntime.JavaObject for Preconditions with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/Preconditions")
}

///|
pub impl Eq for Preconditions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Preconditions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Preconditions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Preconditions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Preconditions with Eq::{equal, not_equal}

///|
pub extend Preconditions with Hash::{hash_combine, hash}

///|
pub extend Preconditions with Show::{output, to_string}

///|
pub impl @debug.Debug for Preconditions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Preconditions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Preconditions with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreconditions {
  fn as_preconditions(Self) -> Preconditions
}

///|
pub impl IsPreconditions for Preconditions with fn as_preconditions(self) {
  self
}

///|
pub extend Preconditions with IsPreconditions::{as_preconditions}

///|
pub impl @JavaLang.IsObject for Preconditions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Preconditions with @JavaLang.IsObject::{as_object}

///|
let m_preconditions__check_not_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Preconditions", b"checkNotNull", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(TT;)TT;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Preconditions#checkNotNull(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Preconditions::check_not_null(
  value : T?,
) -> T {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_preconditions__check_not_null.invoke_static_obj_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Preconditions::cast(
  obj : T,
) -> Preconditions? {
  @JniRuntime.cast(obj.as_jobject())
}
