///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.Companion>
/// java: androidx.lifecycle.LifecycleRegistry$Companion
pub struct LifecycleRegistry_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_Companion with fn from_jobject(
  obj,
) {
  LifecycleRegistry_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_Companion with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleRegistry$Companion")
}

///|
pub impl Eq for LifecycleRegistry_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleRegistry_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleRegistry_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleRegistry_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleRegistry_Companion with Eq::{equal, not_equal}

///|
pub extend LifecycleRegistry_Companion with Hash::{hash_combine, hash}

///|
pub extend LifecycleRegistry_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleRegistry_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleRegistry_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleRegistry_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleRegistry_Companion {
  fn as_lifecycle_registry_companion(Self) -> LifecycleRegistry_Companion
}

///|
pub impl IsLifecycleRegistry_Companion for LifecycleRegistry_Companion with fn as_lifecycle_registry_companion(
  self,
) {
  self
}

///|
pub extend LifecycleRegistry_Companion with IsLifecycleRegistry_Companion::{
  as_lifecycle_registry_companion,
}

///|
pub impl @JavaLang.IsObject for LifecycleRegistry_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleRegistry_Companion with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_registry_companion__create_unsafe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry$Companion", b"createUnsafe", b"(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleRegistry;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.Companion#createUnsafe(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] LifecycleRegistry_Companion::create_unsafe(
  self : LifecycleRegistry_Companion,
  owner : T,
) -> LifecycleRegistry {
  let value = m_lifecycle_registry_companion__create_unsafe.invoke_obj_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleRegistry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleRegistry::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleRegistry_Companion::cast(
  obj : T,
) -> LifecycleRegistry_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
