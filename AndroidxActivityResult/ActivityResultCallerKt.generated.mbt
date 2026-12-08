///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerKt>
/// java: androidx.activity.result.ActivityResultCallerKt
pub struct ActivityResultCallerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultCallerKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultCallerKt with fn from_jobject(
  obj,
) {
  ActivityResultCallerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultCallerKt with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultCallerKt")
}

///|
pub impl Eq for ActivityResultCallerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultCallerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultCallerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultCallerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultCallerKt with Eq::{equal, not_equal}

///|
pub extend ActivityResultCallerKt with Hash::{hash_combine, hash}

///|
pub extend ActivityResultCallerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultCallerKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultCallerKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultCallerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultCallerKt {
  fn as_activity_result_caller_kt(Self) -> ActivityResultCallerKt
}

///|
pub impl IsActivityResultCallerKt for ActivityResultCallerKt with fn as_activity_result_caller_kt(
  self,
) {
  self
}

///|
pub extend ActivityResultCallerKt with IsActivityResultCallerKt::{
  as_activity_result_caller_kt,
}

///|
pub impl @JavaLang.IsObject for ActivityResultCallerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultCallerKt with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_caller_kt__register_for_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerKt", b"registerForActivityResult",
  b"(Landroidx/activity/result/ActivityResultCaller;Landroidx/activity/result/contract/ActivityResultContract;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Landroidx/activity/result/ActivityResultLauncher;",
  true,
)

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/ActivityResultCaller;Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;TI;Lkotlin/jvm/functions/Function1<TO;Lkotlin/Unit;>;)Landroidx/activity/result/ActivityResultLauncher<Lkotlin/Unit;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerKt#registerForActivityResult(androidx.activity.result.ActivityResultCaller,%20androidx.activity.result.contract.ActivityResultContract,%20java.lang.Object,%20kotlin.jvm.functions.Function1)>
pub fn[
  I : @JniRuntime.JavaObject,
  T0 : IsActivityResultCaller,
  T1 : @AndroidxActivityResultContract.IsActivityResultContract,
  T3 : @KotlinJvmFunctions.IsFunction1,
] ActivityResultCallerKt::register_for_activity_result(
  receiver : T0,
  contract : T1,
  input : I,
  callback : T3,
) -> ActivityResultLauncher[@Kotlin.JUnit] {
  let args = m_activity_result_caller_kt__register_for_activity_result.borrow_args(
    4,
  )
  let held0 = receiver.as_activity_result_caller().as_jobject()
  args.set_obj(0, held0)
  let held1 = contract.as_activity_result_contract().as_jobject()
  args.set_obj(1, held1)
  let held2 = input.as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_function1().as_jobject()
  args.set_obj(3, held3)
  let value = m_activity_result_caller_kt__register_for_activity_result.invoke_static_obj(
    args,
  )
  m_activity_result_caller_kt__register_for_activity_result.release_args()
  @JniRuntime.keepalive(held0)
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
let m_activity_result_caller_kt__register_for_activity_result_activity_result_registry_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerKt", b"registerForActivityResult",
  b"(Landroidx/activity/result/ActivityResultCaller;Landroidx/activity/result/contract/ActivityResultContract;Ljava/lang/Object;Landroidx/activity/result/ActivityResultRegistry;Lkotlin/jvm/functions/Function1;)Landroidx/activity/result/ActivityResultLauncher;",
  true,
)

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/ActivityResultCaller;Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;TI;Landroidx/activity/result/ActivityResultRegistry;Lkotlin/jvm/functions/Function1<TO;Lkotlin/Unit;>;)Landroidx/activity/result/ActivityResultLauncher<Lkotlin/Unit;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerKt#registerForActivityResult(androidx.activity.result.ActivityResultCaller,%20androidx.activity.result.contract.ActivityResultContract,%20java.lang.Object,%20androidx.activity.result.ActivityResultRegistry,%20kotlin.jvm.functions.Function1)>
pub fn[
  I : @JniRuntime.JavaObject,
  T0 : IsActivityResultCaller,
  T1 : @AndroidxActivityResultContract.IsActivityResultContract,
  T3 : IsActivityResultRegistry,
  T4 : @KotlinJvmFunctions.IsFunction1,
] ActivityResultCallerKt::register_for_activity_result_activity_result_registry_function1(
  receiver : T0,
  contract : T1,
  input : I,
  registry : T3,
  callback : T4,
) -> ActivityResultLauncher[@Kotlin.JUnit] {
  let args = m_activity_result_caller_kt__register_for_activity_result_activity_result_registry_function1.borrow_args(
    5,
  )
  let held0 = receiver.as_activity_result_caller().as_jobject()
  args.set_obj(0, held0)
  let held1 = contract.as_activity_result_contract().as_jobject()
  args.set_obj(1, held1)
  let held2 = input.as_jobject()
  args.set_obj(2, held2)
  let held3 = registry.as_activity_result_registry().as_jobject()
  args.set_obj(3, held3)
  let held4 = callback.as_function1().as_jobject()
  args.set_obj(4, held4)
  let value = m_activity_result_caller_kt__register_for_activity_result_activity_result_registry_function1.invoke_static_obj(
    args,
  )
  m_activity_result_caller_kt__register_for_activity_result_activity_result_registry_function1.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityResultLauncher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultLauncher::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultCallerKt::cast(
  obj : T,
) -> ActivityResultCallerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
