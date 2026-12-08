///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>Landroidx/activity/result/ActivityResultLauncher<Lkotlin/Unit;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerLauncher>
/// java: androidx.activity.result.ActivityResultCallerLauncher
pub struct ActivityResultCallerLauncher[I, O](@JniRuntime.JObject)

///|
pub impl[I, O] @JniRuntime.JavaObject for ActivityResultCallerLauncher[I, O] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[I, O] @JniRuntime.JavaObject for ActivityResultCallerLauncher[I, O] with fn from_jobject(
  obj,
) {
  ActivityResultCallerLauncher(obj)
}

///|
pub impl[I, O] @JniRuntime.JavaObject for ActivityResultCallerLauncher[I, O] with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultCallerLauncher")
}

///|
pub impl[I, O] Eq for ActivityResultCallerLauncher[I, O] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[I, O] Hash for ActivityResultCallerLauncher[I, O] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[I, O] Show for ActivityResultCallerLauncher[I, O] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultCallerLauncher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultCallerLauncher with Eq::{equal, not_equal}

///|
pub extend ActivityResultCallerLauncher with Hash::{hash_combine, hash}

///|
pub extend ActivityResultCallerLauncher with Show::{output, to_string}

///|
pub impl[I, O] @debug.Debug for ActivityResultCallerLauncher[I, O] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultCallerLauncher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultCallerLauncher with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultCallerLauncher {
  fn as_activity_result_caller_launcher(Self) -> ActivityResultCallerLauncher[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[I, O] IsActivityResultCallerLauncher for ActivityResultCallerLauncher[
  I,
  O,
] with fn as_activity_result_caller_launcher(self) {
  ActivityResultCallerLauncher::from_jobject(self.0)
}

///|
pub extend ActivityResultCallerLauncher with IsActivityResultCallerLauncher::{
  as_activity_result_caller_launcher,
}

///|
pub impl[I, O] IsActivityResultLauncher for ActivityResultCallerLauncher[I, O] with fn as_activity_result_launcher(
  self,
) {
  ActivityResultLauncher::from_jobject(self.0)
}

///|
pub extend ActivityResultCallerLauncher with IsActivityResultLauncher::{
  as_activity_result_launcher,
}

///|
pub impl[I, O] @JavaLang.IsObject for ActivityResultCallerLauncher[I, O] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultCallerLauncher with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_caller_launcher__caller_contract : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerLauncher", b"getCallerContract",
  b"()Landroidx/activity/result/contract/ActivityResultContract;", false,
)

///|
/// signature: ()Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerLauncher#getCallerContract()>
pub fn[I, O] ActivityResultCallerLauncher::caller_contract(
  self : ActivityResultCallerLauncher[I, O],
) -> @AndroidxActivityResultContract.ActivityResultContract[I, O] {
  let value = m_activity_result_caller_launcher__caller_contract.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivityResultContract.ActivityResultContract::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxActivityResultContract.ActivityResultContract::from_jobject(obj)
  }
}

///|
let m_activity_result_caller_launcher__caller_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerLauncher", b"getCallerInput", b"()Ljava/lang/Object;",
  false,
)

///|
/// signature: ()TI;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerLauncher#getCallerInput()>
pub fn[I : @JniRuntime.JavaObject, O] ActivityResultCallerLauncher::caller_input(
  self : ActivityResultCallerLauncher[I, O],
) -> I? {
  let value = m_activity_result_caller_launcher__caller_input.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(I::from_jobject(obj))
  }
}

///|
let m_activity_result_caller_launcher__contract : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerLauncher", b"getContract", b"()Landroidx/activity/result/contract/ActivityResultContract;",
  false,
)

///|
/// signature: ()Landroidx/activity/result/contract/ActivityResultContract<Lkotlin/Unit;TO;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerLauncher#getContract()>
pub fn[I, O] ActivityResultCallerLauncher::contract(
  self : ActivityResultCallerLauncher[I, O],
) -> @AndroidxActivityResultContract.ActivityResultContract[@Kotlin.JUnit, O] {
  let value = m_activity_result_caller_launcher__contract.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivityResultContract.ActivityResultContract::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxActivityResultContract.ActivityResultContract::from_jobject(obj)
  }
}

///|
let m_activity_result_caller_launcher__launch_unit_activity_options_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerLauncher", b"launch", b"(Lkotlin/Unit;Landroidx/core/app/ActivityOptionsCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerLauncher#launch(kotlin.Unit,%20androidx.core.app.ActivityOptionsCompat)>
pub fn[
  I,
  O,
  T0 : @Kotlin.IsJUnit,
  T1 : @AndroidxCoreApp.IsActivityOptionsCompat,
] ActivityResultCallerLauncher::launch_unit_activity_options_compat(
  self : ActivityResultCallerLauncher[I, O],
  input : T0,
  options : T1?,
) -> Unit {
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_activity_options_compat().as_jobject()
  }
  m_activity_result_caller_launcher__launch_unit_activity_options_compat.invoke_void_obj_obj(
    self.0,
    input.as_j_unit().as_jobject(),
    held1,
  )
}

///|
let m_activity_result_caller_launcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerLauncher", b"<init>", b"(Landroidx/activity/result/ActivityResultLauncher;Landroidx/activity/result/contract/ActivityResultContract;Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (Landroidx/activity/result/ActivityResultLauncher<TI;>;Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;TI;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerLauncher#ActivityResultCallerLauncher(androidx.activity.result.ActivityResultLauncher,%20androidx.activity.result.contract.ActivityResultContract,%20java.lang.Object)>
pub fn[
  I : @JniRuntime.JavaObject,
  O,
  T0 : IsActivityResultLauncher,
  T1 : @AndroidxActivityResultContract.IsActivityResultContract,
] ActivityResultCallerLauncher::new(
  launcher : T0,
  caller_contract : T1,
  caller_input : I,
) -> ActivityResultCallerLauncher[I, O] {
  let args = m_activity_result_caller_launcher__new.borrow_args(3)
  let held0 = launcher.as_activity_result_launcher().as_jobject()
  args.set_obj(0, held0)
  let held1 = caller_contract.as_activity_result_contract().as_jobject()
  args.set_obj(1, held1)
  let held2 = caller_input.as_jobject()
  args.set_obj(2, held2)
  let made = m_activity_result_caller_launcher__new.invoke_new(args)
  m_activity_result_caller_launcher__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ActivityResultCallerLauncher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultCallerLauncher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_result_caller_launcher__unregister : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultCallerLauncher", b"unregister", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultCallerLauncher#unregister()>
pub fn[I, O] ActivityResultCallerLauncher::unregister(
  self : ActivityResultCallerLauncher[I, O],
) -> Unit {
  m_activity_result_caller_launcher__unregister.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject, I, O] ActivityResultCallerLauncher::cast(
  obj : T,
) -> ActivityResultCallerLauncher[I, O]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TI;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncher#launch(java.lang.Object)>
pub fn[I, O, T : @Kotlin.IsJUnit] ActivityResultCallerLauncher::launch(
  self : ActivityResultCallerLauncher[I, O],
  input : T,
) -> Unit {
  let super_ : ActivityResultLauncher[@Kotlin.JUnit] = ActivityResultLauncher::from_jobject(
    self.0,
  )
  super_.launch(input.as_j_unit())
}
