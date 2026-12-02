/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCaller>
/// java: androidx.activity.result.ActivityResultCaller
pub struct ActivityResultCaller(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultCaller with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultCaller with from_jobject(obj) {
  ActivityResultCaller(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultCaller with static_class_name() {
  Some(b"androidx/activity/result/ActivityResultCaller")
}

pub impl Eq for ActivityResultCaller with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultCaller with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultCaller with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultCaller with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultCaller with Eq::{equal, not_equal}

pub extend ActivityResultCaller with Hash::{hash_combine, hash}

pub extend ActivityResultCaller with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultCaller with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultCaller", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultCaller with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultCaller {
  as_activity_result_caller(Self) -> ActivityResultCaller
}

pub impl IsActivityResultCaller for ActivityResultCaller with as_activity_result_caller(self) {
  self
}

pub extend ActivityResultCaller with IsActivityResultCaller::{as_activity_result_caller}

pub impl @JavaLang.IsObject for ActivityResultCaller with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultCaller with @JavaLang.IsObject::{as_object}

let m_activity_result_caller__register_for_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/ActivityResultCaller", b"registerForActivityResult", b"(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;", false)
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCaller#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultCallback)>
pub fn[I, O, T : IsActivityResultCallback] ActivityResultCaller::register_for_activity_result(self : ActivityResultCaller, contract : @AndroidxActivityResultContract.ActivityResultContract[I, O], callback : T) -> ActivityResultLauncher[I] {
  let args = m_activity_result_caller__register_for_activity_result.borrow_args(2)
  let held0 = contract.as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_activity_result_callback().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_caller__register_for_activity_result.invoke_obj(self.0, args)
  m_activity_result_caller__register_for_activity_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityResultLauncher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultLauncher::from_jobject(obj)
  }
}

let m_activity_result_caller__register_for_activity_result_activity_result_registry_activity_result_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/ActivityResultCaller", b"registerForActivityResult", b"(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultRegistry;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;", false)
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultRegistry;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCaller#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultRegistry,%20androidx.activity.result.ActivityResultCallback)>
pub fn[I, O, T1 : IsActivityResultRegistry, T2 : IsActivityResultCallback] ActivityResultCaller::register_for_activity_result_activity_result_registry_activity_result_callback(self : ActivityResultCaller, contract : @AndroidxActivityResultContract.ActivityResultContract[I, O], registry : T1, callback : T2) -> ActivityResultLauncher[I] {
  let args = m_activity_result_caller__register_for_activity_result_activity_result_registry_activity_result_callback.borrow_args(3)
  let held0 = contract.as_jobject()
  args.set_obj(0, held0)
  let held1 = registry.as_activity_result_registry().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_activity_result_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_activity_result_caller__register_for_activity_result_activity_result_registry_activity_result_callback.invoke_obj(self.0, args)
  m_activity_result_caller__register_for_activity_result_activity_result_registry_activity_result_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityResultLauncher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultLauncher::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultCaller::cast(obj : T) -> ActivityResultCaller? {
  @JniRuntime.cast(obj.as_jobject())
}

