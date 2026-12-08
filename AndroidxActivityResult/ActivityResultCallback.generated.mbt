///|
/// signature: <O:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallback>
/// java: androidx.activity.result.ActivityResultCallback
pub struct ActivityResultCallback[O](@JniRuntime.JObject)

///|
pub impl[O] @JniRuntime.JavaObject for ActivityResultCallback[O] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[O] @JniRuntime.JavaObject for ActivityResultCallback[O] with fn from_jobject(
  obj,
) {
  ActivityResultCallback(obj)
}

///|
pub impl[O] @JniRuntime.JavaObject for ActivityResultCallback[O] with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultCallback")
}

///|
pub impl[O] Eq for ActivityResultCallback[O] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[O] Hash for ActivityResultCallback[O] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[O] Show for ActivityResultCallback[O] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultCallback with Eq::{equal, not_equal}

///|
pub extend ActivityResultCallback with Hash::{hash_combine, hash}

///|
pub extend ActivityResultCallback with Show::{output, to_string}

///|
pub impl[O] @debug.Debug for ActivityResultCallback[O] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultCallback {
  fn as_activity_result_callback(Self) -> ActivityResultCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[O] IsActivityResultCallback for ActivityResultCallback[O] with fn as_activity_result_callback(
  self,
) {
  ActivityResultCallback::from_jobject(self.0)
}

///|
pub extend ActivityResultCallback with IsActivityResultCallback::{
  as_activity_result_callback,
}

///|
pub impl[O] @JavaLang.IsObject for ActivityResultCallback[O] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultCallback with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_callback__on_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallback", b"onActivityResult", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TO;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallback#onActivityResult(java.lang.Object)>
pub fn[O : @JniRuntime.JavaObject] ActivityResultCallback::on_activity_result(
  self : ActivityResultCallback[O],
  arg0 : O,
) -> Unit {
  m_activity_result_callback__on_activity_result.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, O] ActivityResultCallback::cast(
  obj : T,
) -> ActivityResultCallback[O]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.activity.result.ActivityResultCallback.onActivityResult`.
pub fn[O : @JniRuntime.JavaObject] ActivityResultCallback::implement(
  on_activity_result : (O?) -> Unit raise?,
) -> ActivityResultCallback[O] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/activity/result/ActivityResultCallback"],
    (__sig, __args) => {
      if __sig == "onActivityResult(Ljava/lang/Object;)V" &&
        __args.length() >= 1 {
        let __a0 : O? = match __args[0] {
          None => None
          Some(obj) => Some(O::from_jobject(obj))
        }
        on_activity_result(__a0)
        None
      } else {
        None
      }
    },
  )
  ActivityResultCallback::from_jobject(__proxy)
}
