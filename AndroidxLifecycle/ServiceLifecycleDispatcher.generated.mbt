///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher>
/// java: androidx.lifecycle.ServiceLifecycleDispatcher
pub struct ServiceLifecycleDispatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceLifecycleDispatcher with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceLifecycleDispatcher with fn from_jobject(
  obj,
) {
  ServiceLifecycleDispatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceLifecycleDispatcher with fn static_class_name() {
  Some(b"androidx/lifecycle/ServiceLifecycleDispatcher")
}

///|
pub impl Eq for ServiceLifecycleDispatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceLifecycleDispatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceLifecycleDispatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceLifecycleDispatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceLifecycleDispatcher with Eq::{equal, not_equal}

///|
pub extend ServiceLifecycleDispatcher with Hash::{hash_combine, hash}

///|
pub extend ServiceLifecycleDispatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceLifecycleDispatcher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceLifecycleDispatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceLifecycleDispatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceLifecycleDispatcher {
  fn as_service_lifecycle_dispatcher(Self) -> ServiceLifecycleDispatcher
}

///|
pub impl IsServiceLifecycleDispatcher for ServiceLifecycleDispatcher with fn as_service_lifecycle_dispatcher(
  self,
) {
  self
}

///|
pub extend ServiceLifecycleDispatcher with IsServiceLifecycleDispatcher::{
  as_service_lifecycle_dispatcher,
}

///|
pub impl @JavaLang.IsObject for ServiceLifecycleDispatcher with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceLifecycleDispatcher with @JavaLang.IsObject::{as_object}

///|
let m_service_lifecycle_dispatcher__lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher", b"getLifecycle", b"()Landroidx/lifecycle/Lifecycle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher#getLifecycle()>
pub fn ServiceLifecycleDispatcher::lifecycle(
  self : ServiceLifecycleDispatcher,
) -> Lifecycle {
  let value = m_service_lifecycle_dispatcher__lifecycle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle::from_jobject(obj)
  }
}

///|
let m_service_lifecycle_dispatcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher", b"<init>", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher#ServiceLifecycleDispatcher(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] ServiceLifecycleDispatcher::new(
  provider : T,
) -> ServiceLifecycleDispatcher {
  let made = m_service_lifecycle_dispatcher__new.invoke_new_obj(
    provider.as_lifecycle_owner().as_jobject(),
  )
  match made {
    Some(obj) => ServiceLifecycleDispatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceLifecycleDispatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_lifecycle_dispatcher__on_service_pre_super_on_bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher", b"onServicePreSuperOnBind", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher#onServicePreSuperOnBind()>
pub fn ServiceLifecycleDispatcher::on_service_pre_super_on_bind(
  self : ServiceLifecycleDispatcher,
) -> Unit {
  m_service_lifecycle_dispatcher__on_service_pre_super_on_bind.invoke_void_0(
    self.0,
  )
}

///|
let m_service_lifecycle_dispatcher__on_service_pre_super_on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher", b"onServicePreSuperOnCreate",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher#onServicePreSuperOnCreate()>
pub fn ServiceLifecycleDispatcher::on_service_pre_super_on_create(
  self : ServiceLifecycleDispatcher,
) -> Unit {
  m_service_lifecycle_dispatcher__on_service_pre_super_on_create.invoke_void_0(
    self.0,
  )
}

///|
let m_service_lifecycle_dispatcher__on_service_pre_super_on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher", b"onServicePreSuperOnDestroy",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher#onServicePreSuperOnDestroy()>
pub fn ServiceLifecycleDispatcher::on_service_pre_super_on_destroy(
  self : ServiceLifecycleDispatcher,
) -> Unit {
  m_service_lifecycle_dispatcher__on_service_pre_super_on_destroy.invoke_void_0(
    self.0,
  )
}

///|
let m_service_lifecycle_dispatcher__on_service_pre_super_on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ServiceLifecycleDispatcher", b"onServicePreSuperOnStart",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ServiceLifecycleDispatcher#onServicePreSuperOnStart()>
pub fn ServiceLifecycleDispatcher::on_service_pre_super_on_start(
  self : ServiceLifecycleDispatcher,
) -> Unit {
  m_service_lifecycle_dispatcher__on_service_pre_super_on_start.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceLifecycleDispatcher::cast(
  obj : T,
) -> ServiceLifecycleDispatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
