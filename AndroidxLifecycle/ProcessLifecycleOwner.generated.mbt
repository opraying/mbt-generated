///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ProcessLifecycleOwner>
/// java: androidx.lifecycle.ProcessLifecycleOwner
pub struct ProcessLifecycleOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessLifecycleOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessLifecycleOwner with fn from_jobject(
  obj,
) {
  ProcessLifecycleOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessLifecycleOwner with fn static_class_name() {
  Some(b"androidx/lifecycle/ProcessLifecycleOwner")
}

///|
pub impl Eq for ProcessLifecycleOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessLifecycleOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessLifecycleOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessLifecycleOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessLifecycleOwner with Eq::{equal, not_equal}

///|
pub extend ProcessLifecycleOwner with Hash::{hash_combine, hash}

///|
pub extend ProcessLifecycleOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for ProcessLifecycleOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProcessLifecycleOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessLifecycleOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessLifecycleOwner {
  fn as_process_lifecycle_owner(Self) -> ProcessLifecycleOwner
}

///|
pub impl IsProcessLifecycleOwner for ProcessLifecycleOwner with fn as_process_lifecycle_owner(
  self,
) {
  self
}

///|
pub extend ProcessLifecycleOwner with IsProcessLifecycleOwner::{
  as_process_lifecycle_owner,
}

///|
pub impl IsLifecycleOwner for ProcessLifecycleOwner with fn as_lifecycle_owner(
  self,
) {
  LifecycleOwner::from_jobject(self.0)
}

///|
pub extend ProcessLifecycleOwner with IsLifecycleOwner::{as_lifecycle_owner}

///|
pub impl @JavaLang.IsObject for ProcessLifecycleOwner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProcessLifecycleOwner with @JavaLang.IsObject::{as_object}

///|
let m_process_lifecycle_owner__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ProcessLifecycleOwner", b"get", b"()Landroidx/lifecycle/LifecycleOwner;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ProcessLifecycleOwner#get()>
pub fn ProcessLifecycleOwner::get() -> LifecycleOwner {
  let value = m_process_lifecycle_owner__get.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleOwner::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleOwner::from_jobject(obj)
  }
}

///|
let m_process_lifecycle_owner__lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ProcessLifecycleOwner", b"getLifecycle", b"()Landroidx/lifecycle/Lifecycle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ProcessLifecycleOwner#getLifecycle()>
pub fn ProcessLifecycleOwner::lifecycle(
  self : ProcessLifecycleOwner,
) -> Lifecycle {
  let value = m_process_lifecycle_owner__lifecycle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessLifecycleOwner::cast(
  obj : T,
) -> ProcessLifecycleOwner? {
  @JniRuntime.cast(obj.as_jobject())
}
