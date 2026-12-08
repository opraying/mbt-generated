///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleOwner>
/// java: androidx.lifecycle.LifecycleOwner
pub struct LifecycleOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleOwner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleOwner with fn from_jobject(obj) {
  LifecycleOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleOwner with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleOwner")
}

///|
pub impl Eq for LifecycleOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleOwner with Eq::{equal, not_equal}

///|
pub extend LifecycleOwner with Hash::{hash_combine, hash}

///|
pub extend LifecycleOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleOwner {
  fn as_lifecycle_owner(Self) -> LifecycleOwner
}

///|
pub impl IsLifecycleOwner for LifecycleOwner with fn as_lifecycle_owner(self) {
  self
}

///|
pub extend LifecycleOwner with IsLifecycleOwner::{as_lifecycle_owner}

///|
pub impl @JavaLang.IsObject for LifecycleOwner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleOwner with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_owner__lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleOwner", b"getLifecycle", b"()Landroidx/lifecycle/Lifecycle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleOwner#getLifecycle()>
pub fn LifecycleOwner::lifecycle(self : LifecycleOwner) -> Lifecycle {
  let value = m_lifecycle_owner__lifecycle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleOwner::cast(
  obj : T,
) -> LifecycleOwner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.lifecycle.LifecycleOwner.getLifecycle`.
pub fn LifecycleOwner::implement(
  lifecycle : () -> Lifecycle raise?,
) -> LifecycleOwner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/lifecycle/LifecycleOwner"],
    (__sig, _args) => {
      if __sig == "getLifecycle()Landroidx/lifecycle/Lifecycle;" {
        Some(lifecycle().as_jobject())
      } else {
        None
      }
    },
  )
  LifecycleOwner::from_jobject(__proxy)
}
