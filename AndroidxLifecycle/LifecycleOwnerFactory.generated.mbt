///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleOwnerFactory>
/// java: androidx.lifecycle.LifecycleOwnerFactory
pub struct LifecycleOwnerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleOwnerFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleOwnerFactory with fn from_jobject(
  obj,
) {
  LifecycleOwnerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleOwnerFactory with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleOwnerFactory")
}

///|
pub impl Eq for LifecycleOwnerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleOwnerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleOwnerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleOwnerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleOwnerFactory with Eq::{equal, not_equal}

///|
pub extend LifecycleOwnerFactory with Hash::{hash_combine, hash}

///|
pub extend LifecycleOwnerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleOwnerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleOwnerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleOwnerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleOwnerFactory {
  fn as_lifecycle_owner_factory(Self) -> LifecycleOwnerFactory
}

///|
pub impl IsLifecycleOwnerFactory for LifecycleOwnerFactory with fn as_lifecycle_owner_factory(
  self,
) {
  self
}

///|
pub extend LifecycleOwnerFactory with IsLifecycleOwnerFactory::{
  as_lifecycle_owner_factory,
}

///|
pub impl @JavaLang.IsObject for LifecycleOwnerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleOwnerFactory with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_owner_factory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleOwnerFactory", b"create", b"(Landroidx/lifecycle/Lifecycle;)Landroidx/lifecycle/LifecycleOwner;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleOwnerFactory#create(androidx.lifecycle.Lifecycle)>
pub fn[T : IsLifecycle] LifecycleOwnerFactory::create(
  lifecycle : T,
) -> LifecycleOwner {
  let value = m_lifecycle_owner_factory__create.invoke_static_obj_obj(
    lifecycle.as_lifecycle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleOwner::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleOwner::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleOwnerFactory::cast(
  obj : T,
) -> LifecycleOwnerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
