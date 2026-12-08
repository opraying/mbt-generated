///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry>
/// java: androidx.activity.result.ActivityResultRegistry
pub struct ActivityResultRegistry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultRegistry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultRegistry with fn from_jobject(
  obj,
) {
  ActivityResultRegistry(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultRegistry with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultRegistry")
}

///|
pub impl Eq for ActivityResultRegistry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultRegistry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultRegistry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultRegistry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultRegistry with Eq::{equal, not_equal}

///|
pub extend ActivityResultRegistry with Hash::{hash_combine, hash}

///|
pub extend ActivityResultRegistry with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultRegistry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultRegistry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultRegistry with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultRegistry {
  fn as_activity_result_registry(Self) -> ActivityResultRegistry
}

///|
pub impl IsActivityResultRegistry for ActivityResultRegistry with fn as_activity_result_registry(
  self,
) {
  self
}

///|
pub extend ActivityResultRegistry with IsActivityResultRegistry::{
  as_activity_result_registry,
}

///|
pub impl @JavaLang.IsObject for ActivityResultRegistry with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultRegistry with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_registry__dispatch_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"dispatchResult", b"(ILjava/lang/Object;)Z",
  false,
)

///|
/// signature: <O:Ljava/lang/Object;>(ITO;)Z
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#dispatchResult(int,%20java.lang.Object)>
pub fn[O : @JniRuntime.JavaObject] ActivityResultRegistry::dispatch_result(
  self : ActivityResultRegistry,
  request_code : Int32,
  result : O,
) -> Bool {
  let args = m_activity_result_registry__dispatch_result.borrow_args(2)
  args.set_i32(0, request_code)
  let held1 = result.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_registry__dispatch_result.invoke_bool(
    self.0,
    args,
  )
  m_activity_result_registry__dispatch_result.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity_result_registry__dispatch_result_int_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"dispatchResult", b"(IILandroid/content/Intent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#dispatchResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultRegistry::dispatch_result_int_intent(
  self : ActivityResultRegistry,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Bool {
  let args = m_activity_result_registry__dispatch_result_int_intent.borrow_args(
    3,
  )
  args.set_i32(0, request_code)
  args.set_i32(1, result_code)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_activity_result_registry__dispatch_result_int_intent.invoke_bool(
    self.0,
    args,
  )
  m_activity_result_registry__dispatch_result_int_intent.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_activity_result_registry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#ActivityResultRegistry()>
pub fn ActivityResultRegistry::new() -> ActivityResultRegistry {
  let made = m_activity_result_registry__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultRegistry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultRegistry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_result_registry__on_launch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"onLaunch", b"(ILandroidx/activity/result/contract/ActivityResultContract;Ljava/lang/Object;Landroidx/core/app/ActivityOptionsCompat;)V",
  false,
)

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(ILandroidx/activity/result/contract/ActivityResultContract<TI;TO;>;TI;Landroidx/core/app/ActivityOptionsCompat;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#onLaunch(int,%20androidx.activity.result.contract.ActivityResultContract,%20java.lang.Object,%20androidx.core.app.ActivityOptionsCompat)>
pub fn[
  I : @JniRuntime.JavaObject,
  T1 : @AndroidxActivityResultContract.IsActivityResultContract,
  T3 : @AndroidxCoreApp.IsActivityOptionsCompat,
] ActivityResultRegistry::on_launch(
  self : ActivityResultRegistry,
  requestCode : Int32,
  contract : T1,
  input : I,
  options : T3?,
) -> Unit {
  let args = m_activity_result_registry__on_launch.borrow_args(4)
  args.set_i32(0, requestCode)
  let held1 = contract.as_activity_result_contract().as_jobject()
  args.set_obj(1, held1)
  let held2 = input.as_jobject()
  args.set_obj(2, held2)
  let held3 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_activity_options_compat().as_jobject()
  }
  args.set_obj(3, held3)
  m_activity_result_registry__on_launch.invoke_void(self.0, args)
  m_activity_result_registry__on_launch.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_activity_result_registry__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"onRestoreInstanceState",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ActivityResultRegistry::on_restore_instance_state(
  self : ActivityResultRegistry,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_activity_result_registry__on_restore_instance_state.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_activity_result_registry__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ActivityResultRegistry::on_save_instance_state(
  self : ActivityResultRegistry,
  out_state : T,
) -> Unit {
  m_activity_result_registry__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_activity_result_registry__register : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"register", b"(Ljava/lang/String;Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;",
  false,
)

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Ljava/lang/String;Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#register(java.lang.String,%20androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultCallback)>
pub fn[I, O, T : IsActivityResultCallback] ActivityResultRegistry::register(
  self : ActivityResultRegistry,
  key : String,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  callback : T,
) -> ActivityResultLauncher[I] {
  let args = m_activity_result_registry__register.borrow_args(3)
  args.set_string(0, key)
  let held1 = contract.as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_activity_result_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_activity_result_registry__register.invoke_obj(self.0, args)
  args.drop_locals()
  m_activity_result_registry__register.release_args()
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

///|
let m_activity_result_registry__register_lifecycle_owner_activity_result_contract_activity_result_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultRegistry", b"register", b"(Ljava/lang/String;Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;",
  false,
)

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Ljava/lang/String;Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultRegistry#register(java.lang.String,%20androidx.lifecycle.LifecycleOwner,%20androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultCallback)>
pub fn[
  I,
  O,
  T1 : @AndroidxLifecycle.IsLifecycleOwner,
  T3 : IsActivityResultCallback,
] ActivityResultRegistry::register_lifecycle_owner_activity_result_contract_activity_result_callback(
  self : ActivityResultRegistry,
  key : String,
  lifecycle_owner : T1,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  callback : T3,
) -> ActivityResultLauncher[I] {
  let args = m_activity_result_registry__register_lifecycle_owner_activity_result_contract_activity_result_callback.borrow_args(
    4,
  )
  args.set_string(0, key)
  let held1 = lifecycle_owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = contract.as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_activity_result_callback().as_jobject()
  args.set_obj(3, held3)
  let value = m_activity_result_registry__register_lifecycle_owner_activity_result_contract_activity_result_callback.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_registry__register_lifecycle_owner_activity_result_contract_activity_result_callback.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityResultLauncher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultLauncher::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultRegistry::cast(
  obj : T,
) -> ActivityResultRegistry? {
  @JniRuntime.cast(obj.as_jobject())
}
