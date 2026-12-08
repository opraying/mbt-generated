///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleOwnerKt>
/// java: androidx.lifecycle.LifecycleOwnerKt
pub struct LifecycleOwnerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleOwnerKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleOwnerKt with fn from_jobject(obj) {
  LifecycleOwnerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleOwnerKt with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleOwnerKt")
}

///|
pub impl Eq for LifecycleOwnerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleOwnerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleOwnerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleOwnerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleOwnerKt with Eq::{equal, not_equal}

///|
pub extend LifecycleOwnerKt with Hash::{hash_combine, hash}

///|
pub extend LifecycleOwnerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleOwnerKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleOwnerKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleOwnerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleOwnerKt {
  fn as_lifecycle_owner_kt(Self) -> LifecycleOwnerKt
}

///|
pub impl IsLifecycleOwnerKt for LifecycleOwnerKt with fn as_lifecycle_owner_kt(
  self,
) {
  self
}

///|
pub extend LifecycleOwnerKt with IsLifecycleOwnerKt::{as_lifecycle_owner_kt}

///|
pub impl @JavaLang.IsObject for LifecycleOwnerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleOwnerKt with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_owner_kt__get_lifecycle_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleOwnerKt", b"getLifecycleScope", b"(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleOwnerKt#getLifecycleScope(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] LifecycleOwnerKt::get_lifecycle_scope(
  receiver : T,
) -> LifecycleCoroutineScope {
  let value = m_lifecycle_owner_kt__get_lifecycle_scope.invoke_static_obj_obj(
    receiver.as_lifecycle_owner().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleCoroutineScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleCoroutineScope::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleOwnerKt::cast(
  obj : T,
) -> LifecycleOwnerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
