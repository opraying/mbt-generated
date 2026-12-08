///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.Companion>
/// java: androidx.work.WorkManager$Companion
pub struct WorkManager_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkManager_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkManager_Companion with fn from_jobject(
  obj,
) {
  WorkManager_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkManager_Companion with fn static_class_name() {
  Some(b"androidx/work/WorkManager$Companion")
}

///|
pub impl Eq for WorkManager_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkManager_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkManager_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkManager_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkManager_Companion with Eq::{equal, not_equal}

///|
pub extend WorkManager_Companion with Hash::{hash_combine, hash}

///|
pub extend WorkManager_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkManager_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkManager_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkManager_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkManager_Companion {
  fn as_work_manager_companion(Self) -> WorkManager_Companion
}

///|
pub impl IsWorkManager_Companion for WorkManager_Companion with fn as_work_manager_companion(
  self,
) {
  self
}

///|
pub extend WorkManager_Companion with IsWorkManager_Companion::{
  as_work_manager_companion,
}

///|
pub impl @JavaLang.IsObject for WorkManager_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkManager_Companion with @JavaLang.IsObject::{as_object}

///|
let m_work_manager_companion__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager$Companion", b"getInstance", b"(Landroid/content/Context;)Landroidx/work/WorkManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.Companion#getInstance(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WorkManager_Companion::get_instance(
  self : WorkManager_Companion,
  context : T,
) -> WorkManager {
  let value = m_work_manager_companion__get_instance.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager::from_jobject(obj)
  }
}

///|
let m_work_manager_companion__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager$Companion", b"initialize", b"(Landroid/content/Context;Landroidx/work/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.Companion#initialize(android.content.Context,%20androidx.work.Configuration)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsConfiguration] WorkManager_Companion::initialize(
  self : WorkManager_Companion,
  context : T0,
  configuration : T1,
) -> Unit {
  m_work_manager_companion__initialize.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    configuration.as_configuration().as_jobject(),
  )
}

///|
let m_work_manager_companion__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager$Companion", b"getInstance", b"()Landroidx/work/WorkManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.Companion#getInstance()>
pub fn WorkManager_Companion::instance(
  self : WorkManager_Companion,
) -> WorkManager {
  let value = m_work_manager_companion__instance.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager::from_jobject(obj)
  }
}

///|
let m_work_manager_companion__is_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager$Companion", b"isInitialized", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.Companion#isInitialized()>
pub fn WorkManager_Companion::is_initialized(
  self : WorkManager_Companion,
) -> Bool {
  let value = m_work_manager_companion__is_initialized.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkManager_Companion::cast(
  obj : T,
) -> WorkManager_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
