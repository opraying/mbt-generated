///|
/// Implement this interface to allow a different class to be returned when instantiating on certain API levels.
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory.CompatWrapped>
/// java: androidx.core.app.CoreComponentFactory$CompatWrapped
pub struct CoreComponentFactory_CompatWrapped(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoreComponentFactory_CompatWrapped with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoreComponentFactory_CompatWrapped with fn from_jobject(
  obj,
) {
  CoreComponentFactory_CompatWrapped(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoreComponentFactory_CompatWrapped with fn static_class_name() {
  Some(b"androidx/core/app/CoreComponentFactory$CompatWrapped")
}

///|
pub impl Eq for CoreComponentFactory_CompatWrapped with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoreComponentFactory_CompatWrapped with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoreComponentFactory_CompatWrapped with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoreComponentFactory_CompatWrapped with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoreComponentFactory_CompatWrapped with Eq::{equal, not_equal}

///|
pub extend CoreComponentFactory_CompatWrapped with Hash::{hash_combine, hash}

///|
pub extend CoreComponentFactory_CompatWrapped with Show::{output, to_string}

///|
pub impl @debug.Debug for CoreComponentFactory_CompatWrapped with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CoreComponentFactory_CompatWrapped",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoreComponentFactory_CompatWrapped with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoreComponentFactory_CompatWrapped {
  fn as_core_component_factory_compat_wrapped(Self) -> CoreComponentFactory_CompatWrapped
}

///|
pub impl IsCoreComponentFactory_CompatWrapped for CoreComponentFactory_CompatWrapped with fn as_core_component_factory_compat_wrapped(
  self,
) {
  self
}

///|
pub extend CoreComponentFactory_CompatWrapped with IsCoreComponentFactory_CompatWrapped::{
  as_core_component_factory_compat_wrapped,
}

///|
pub impl @JavaLang.IsObject for CoreComponentFactory_CompatWrapped with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CoreComponentFactory_CompatWrapped with @JavaLang.IsObject::{
  as_object,
}

///|
let m_core_component_factory_compat_wrapped__wrapper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/CoreComponentFactory$CompatWrapped", b"getWrapper", b"()Ljava/lang/Object;",
  false,
)

///|
/// Called while this class is being instantiated by the OS.
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory.CompatWrapped#getWrapper()>
pub fn CoreComponentFactory_CompatWrapped::wrapper(
  self : CoreComponentFactory_CompatWrapped,
) -> @JavaLang.Object? {
  let value = m_core_component_factory_compat_wrapped__wrapper.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CoreComponentFactory_CompatWrapped::cast(
  obj : T,
) -> CoreComponentFactory_CompatWrapped? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.CoreComponentFactory$CompatWrapped.getWrapper`.
pub fn CoreComponentFactory_CompatWrapped::implement(
  wrapper : () -> @JavaLang.Object? raise?,
) -> CoreComponentFactory_CompatWrapped raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/CoreComponentFactory$CompatWrapped"],
    (__sig, _args) => {
      if __sig == "getWrapper()Ljava/lang/Object;" {
        match wrapper() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  CoreComponentFactory_CompatWrapped::from_jobject(__proxy)
}
