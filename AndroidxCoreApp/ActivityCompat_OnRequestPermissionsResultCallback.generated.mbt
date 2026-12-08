///|
/// This interface is the contract for receiving the results for permission requests.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat.OnRequestPermissionsResultCallback>
/// java: androidx.core.app.ActivityCompat$OnRequestPermissionsResultCallback
pub struct ActivityCompat_OnRequestPermissionsResultCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_OnRequestPermissionsResultCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_OnRequestPermissionsResultCallback with fn from_jobject(
  obj,
) {
  ActivityCompat_OnRequestPermissionsResultCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_OnRequestPermissionsResultCallback with fn static_class_name() {
  Some(b"androidx/core/app/ActivityCompat$OnRequestPermissionsResultCallback")
}

///|
pub impl Eq for ActivityCompat_OnRequestPermissionsResultCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityCompat_OnRequestPermissionsResultCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityCompat_OnRequestPermissionsResultCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityCompat_OnRequestPermissionsResultCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityCompat_OnRequestPermissionsResultCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityCompat_OnRequestPermissionsResultCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityCompat_OnRequestPermissionsResultCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityCompat_OnRequestPermissionsResultCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityCompat_OnRequestPermissionsResultCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityCompat_OnRequestPermissionsResultCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityCompat_OnRequestPermissionsResultCallback {
  fn as_activity_compat_on_request_permissions_result_callback(Self) -> ActivityCompat_OnRequestPermissionsResultCallback
}

///|
pub impl IsActivityCompat_OnRequestPermissionsResultCallback for ActivityCompat_OnRequestPermissionsResultCallback with fn as_activity_compat_on_request_permissions_result_callback(
  self,
) {
  self
}

///|
pub extend ActivityCompat_OnRequestPermissionsResultCallback with IsActivityCompat_OnRequestPermissionsResultCallback::{
  as_activity_compat_on_request_permissions_result_callback,
}

///|
pub impl @JavaLang.IsObject for ActivityCompat_OnRequestPermissionsResultCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityCompat_OnRequestPermissionsResultCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_compat_on_request_permissions_result_callback__on_request_permissions_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat$OnRequestPermissionsResultCallback", b"onRequestPermissionsResult",
  b"(I[Ljava/lang/String;[I)V", false,
)

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat.OnRequestPermissionsResultCallback#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn ActivityCompat_OnRequestPermissionsResultCallback::on_request_permissions_result(
  self : ActivityCompat_OnRequestPermissionsResultCallback,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_activity_compat_on_request_permissions_result_callback__on_request_permissions_result.borrow_args(
    3,
  )
  args.set_i32(0, request_code)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  let held2 = grant_results.as_jobject()
  args.set_obj(2, held2)
  m_activity_compat_on_request_permissions_result_callback__on_request_permissions_result.invoke_void(
    self.0,
    args,
  )
  m_activity_compat_on_request_permissions_result_callback__on_request_permissions_result.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityCompat_OnRequestPermissionsResultCallback::cast(
  obj : T,
) -> ActivityCompat_OnRequestPermissionsResultCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.ActivityCompat$OnRequestPermissionsResultCallback.onRequestPermissionsResult`.
pub fn ActivityCompat_OnRequestPermissionsResultCallback::implement(
  on_request_permissions_result : (
    Int32,
    @JniRuntime.JObjectArray[@JavaLang.JString],
    @JniRuntime.JIntArray,
  ) -> Unit raise?,
) -> ActivityCompat_OnRequestPermissionsResultCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/ActivityCompat$OnRequestPermissionsResultCallback"],
    (__sig, __args) => {
      if __sig == "onRequestPermissionsResult(I[Ljava/lang/String;[I)V" &&
        __args.length() >= 3 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 : @JniRuntime.JObjectArray[@JavaLang.JString] = match
          __args[1] {
          None => {
            @JniRuntime.abort_null()
            @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
        }
        let __a2 : @JniRuntime.JIntArray = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
        }
        on_request_permissions_result(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  ActivityCompat_OnRequestPermissionsResultCallback::from_jobject(__proxy)
}
