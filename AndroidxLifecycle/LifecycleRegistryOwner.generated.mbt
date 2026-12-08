///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistryOwner>
/// java: androidx.lifecycle.LifecycleRegistryOwner
pub struct LifecycleRegistryOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistryOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistryOwner with fn from_jobject(
  obj,
) {
  LifecycleRegistryOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistryOwner with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleRegistryOwner")
}

///|
pub impl Eq for LifecycleRegistryOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleRegistryOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleRegistryOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleRegistryOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleRegistryOwner with Eq::{equal, not_equal}

///|
pub extend LifecycleRegistryOwner with Hash::{hash_combine, hash}

///|
pub extend LifecycleRegistryOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleRegistryOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleRegistryOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleRegistryOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleRegistryOwner {
  fn as_lifecycle_registry_owner(Self) -> LifecycleRegistryOwner
}

///|
pub impl IsLifecycleRegistryOwner for LifecycleRegistryOwner with fn as_lifecycle_registry_owner(
  self,
) {
  self
}

///|
pub extend LifecycleRegistryOwner with IsLifecycleRegistryOwner::{
  as_lifecycle_registry_owner,
}

///|
pub impl IsLifecycleOwner for LifecycleRegistryOwner with fn as_lifecycle_owner(
  self,
) {
  LifecycleOwner::from_jobject(self.0)
}

///|
pub extend LifecycleRegistryOwner with IsLifecycleOwner::{as_lifecycle_owner}

///|
pub impl @JavaLang.IsObject for LifecycleRegistryOwner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleRegistryOwner with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_registry_owner__lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistryOwner", b"getLifecycle", b"()Landroidx/lifecycle/LifecycleRegistry;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistryOwner#getLifecycle()>
pub fn LifecycleRegistryOwner::lifecycle(
  self : LifecycleRegistryOwner,
) -> LifecycleRegistry? {
  let value = m_lifecycle_registry_owner__lifecycle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LifecycleRegistry::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleRegistryOwner::cast(
  obj : T,
) -> LifecycleRegistryOwner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.lifecycle.LifecycleRegistryOwner.getLifecycle`.
pub fn LifecycleRegistryOwner::implement(
  lifecycle : () -> LifecycleRegistry? raise?,
) -> LifecycleRegistryOwner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/lifecycle/LifecycleRegistryOwner"],
    (__sig, _args) => {
      if __sig == "getLifecycle()Landroidx/lifecycle/LifecycleRegistry;" {
        match lifecycle() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  LifecycleRegistryOwner::from_jobject(__proxy)
}
