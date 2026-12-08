///|
/// Wrapper class for {IUnusedAppRestrictionsBackportCallback}.
/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsBackportCallback>
/// java: androidx.core.content.UnusedAppRestrictionsBackportCallback
pub struct UnusedAppRestrictionsBackportCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnusedAppRestrictionsBackportCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnusedAppRestrictionsBackportCallback with fn from_jobject(
  obj,
) {
  UnusedAppRestrictionsBackportCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnusedAppRestrictionsBackportCallback with fn static_class_name() {
  Some(b"androidx/core/content/UnusedAppRestrictionsBackportCallback")
}

///|
pub impl Eq for UnusedAppRestrictionsBackportCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnusedAppRestrictionsBackportCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnusedAppRestrictionsBackportCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnusedAppRestrictionsBackportCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnusedAppRestrictionsBackportCallback with Eq::{equal, not_equal}

///|
pub extend UnusedAppRestrictionsBackportCallback with Hash::{hash_combine, hash}

///|
pub extend UnusedAppRestrictionsBackportCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for UnusedAppRestrictionsBackportCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UnusedAppRestrictionsBackportCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnusedAppRestrictionsBackportCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnusedAppRestrictionsBackportCallback {
  fn as_unused_app_restrictions_backport_callback(Self) -> UnusedAppRestrictionsBackportCallback
}

///|
pub impl IsUnusedAppRestrictionsBackportCallback for UnusedAppRestrictionsBackportCallback with fn as_unused_app_restrictions_backport_callback(
  self,
) {
  self
}

///|
pub extend UnusedAppRestrictionsBackportCallback with IsUnusedAppRestrictionsBackportCallback::{
  as_unused_app_restrictions_backport_callback,
}

///|
pub impl @JavaLang.IsObject for UnusedAppRestrictionsBackportCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnusedAppRestrictionsBackportCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_unused_app_restrictions_backport_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/UnusedAppRestrictionsBackportCallback", b"<init>", b"(Landroidx/core/app/unusedapprestrictions/IUnusedAppRestrictionsBackportCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsBackportCallback#UnusedAppRestrictionsBackportCallback(androidx.core.app.unusedapprestrictions.IUnusedAppRestrictionsBackportCallback)>
pub fn[
  T : @AndroidxCoreAppUnusedapprestrictions.IsIUnusedAppRestrictionsBackportCallback,
] UnusedAppRestrictionsBackportCallback::new(
  callback : T,
) -> UnusedAppRestrictionsBackportCallback {
  let made = m_unused_app_restrictions_backport_callback__new.invoke_new_obj(
    callback.as_i_unused_app_restrictions_backport_callback().as_jobject(),
  )
  match made {
    Some(obj) => UnusedAppRestrictionsBackportCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnusedAppRestrictionsBackportCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_unused_app_restrictions_backport_callback__on_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/UnusedAppRestrictionsBackportCallback", b"onResult", b"(ZZ)V",
  false,
)

///|
/// This will be called with the results of the `UnusedAppRestrictionsBackportService#isPermissionRevocationEnabled` API.
/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsBackportCallback#onResult(boolean,%20boolean)>
pub fn UnusedAppRestrictionsBackportCallback::on_result(
  self : UnusedAppRestrictionsBackportCallback,
  success : Bool,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  let args = m_unused_app_restrictions_backport_callback__on_result.borrow_args(
    2,
  )
  args.set_bool(0, success)
  args.set_bool(1, enabled)
  m_unused_app_restrictions_backport_callback__on_result.invoke_void(
    self.0,
    args,
  )
  m_unused_app_restrictions_backport_callback__on_result.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] UnusedAppRestrictionsBackportCallback::cast(
  obj : T,
) -> UnusedAppRestrictionsBackportCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
