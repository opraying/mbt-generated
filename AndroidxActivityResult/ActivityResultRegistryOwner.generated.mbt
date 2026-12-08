///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistryOwner>
/// java: androidx.activity.result.ActivityResultRegistryOwner
pub struct ActivityResultRegistryOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultRegistryOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultRegistryOwner with fn from_jobject(
  obj,
) {
  ActivityResultRegistryOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultRegistryOwner with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultRegistryOwner")
}

///|
pub impl Eq for ActivityResultRegistryOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultRegistryOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultRegistryOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultRegistryOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultRegistryOwner with Eq::{equal, not_equal}

///|
pub extend ActivityResultRegistryOwner with Hash::{hash_combine, hash}

///|
pub extend ActivityResultRegistryOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultRegistryOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultRegistryOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultRegistryOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultRegistryOwner {
  fn as_activity_result_registry_owner(Self) -> ActivityResultRegistryOwner
}

///|
pub impl IsActivityResultRegistryOwner for ActivityResultRegistryOwner with fn as_activity_result_registry_owner(
  self,
) {
  self
}

///|
pub extend ActivityResultRegistryOwner with IsActivityResultRegistryOwner::{
  as_activity_result_registry_owner,
}

///|
pub impl @JavaLang.IsObject for ActivityResultRegistryOwner with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultRegistryOwner with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_registry_owner__activity_result_registry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistryOwner", b"getActivityResultRegistry",
  b"()Landroidx/activity/result/ActivityResultRegistry;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistryOwner#getActivityResultRegistry()>
pub fn ActivityResultRegistryOwner::activity_result_registry(
  self : ActivityResultRegistryOwner,
) -> ActivityResultRegistry {
  let value = m_activity_result_registry_owner__activity_result_registry.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityResultRegistry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultRegistry::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultRegistryOwner::cast(
  obj : T,
) -> ActivityResultRegistryOwner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.activity.result.ActivityResultRegistryOwner.getActivityResultRegistry`.
pub fn ActivityResultRegistryOwner::implement(
  activity_result_registry : () -> ActivityResultRegistry raise?,
) -> ActivityResultRegistryOwner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/activity/result/ActivityResultRegistryOwner"],
    (__sig, _args) => {
      if __sig ==
        "getActivityResultRegistry()Landroidx/activity/result/ActivityResultRegistry;" {
        Some(activity_result_registry().as_jobject())
      } else {
        None
      }
    },
  )
  ActivityResultRegistryOwner::from_jobject(__proxy)
}
