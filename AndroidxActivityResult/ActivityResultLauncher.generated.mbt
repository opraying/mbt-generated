///|
/// signature: <I:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncher>
/// java: androidx.activity.result.ActivityResultLauncher
pub struct ActivityResultLauncher[I](@JniRuntime.JObject)

///|
pub impl[I] @JniRuntime.JavaObject for ActivityResultLauncher[I] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[I] @JniRuntime.JavaObject for ActivityResultLauncher[I] with fn from_jobject(
  obj,
) {
  ActivityResultLauncher(obj)
}

///|
pub impl[I] @JniRuntime.JavaObject for ActivityResultLauncher[I] with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultLauncher")
}

///|
pub impl[I] Eq for ActivityResultLauncher[I] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[I] Hash for ActivityResultLauncher[I] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[I] Show for ActivityResultLauncher[I] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultLauncher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultLauncher with Eq::{equal, not_equal}

///|
pub extend ActivityResultLauncher with Hash::{hash_combine, hash}

///|
pub extend ActivityResultLauncher with Show::{output, to_string}

///|
pub impl[I] @debug.Debug for ActivityResultLauncher[I] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultLauncher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultLauncher with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultLauncher {
  fn as_activity_result_launcher(Self) -> ActivityResultLauncher[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[I] IsActivityResultLauncher for ActivityResultLauncher[I] with fn as_activity_result_launcher(
  self,
) {
  ActivityResultLauncher::from_jobject(self.0)
}

///|
pub extend ActivityResultLauncher with IsActivityResultLauncher::{
  as_activity_result_launcher,
}

///|
pub impl[I] @JavaLang.IsObject for ActivityResultLauncher[I] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultLauncher with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_launcher__contract : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultLauncher", b"getContract", b"()Landroidx/activity/result/contract/ActivityResultContract;",
  false,
)

///|
/// signature: ()Landroidx/activity/result/contract/ActivityResultContract<TI;*>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncher#getContract()>
pub fn[I] ActivityResultLauncher::contract(
  self : ActivityResultLauncher[I],
) -> @AndroidxActivityResultContract.ActivityResultContract[
  I,
  @JniRuntime.JObject,
] {
  let value = m_activity_result_launcher__contract.invoke_obj_0(self.0)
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
let m_activity_result_launcher__launch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultLauncher", b"launch", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TI;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncher#launch(java.lang.Object)>
pub fn[I : @JniRuntime.JavaObject] ActivityResultLauncher::launch(
  self : ActivityResultLauncher[I],
  input : I,
) -> Unit {
  m_activity_result_launcher__launch.invoke_void_obj(self.0, input.as_jobject())
}

///|
let m_activity_result_launcher__launch_activity_options_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultLauncher", b"launch", b"(Ljava/lang/Object;Landroidx/core/app/ActivityOptionsCompat;)V",
  false,
)

///|
/// signature: (TI;Landroidx/core/app/ActivityOptionsCompat;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncher#launch(java.lang.Object,%20androidx.core.app.ActivityOptionsCompat)>
pub fn[I : @JniRuntime.JavaObject, T : @AndroidxCoreApp.IsActivityOptionsCompat] ActivityResultLauncher::launch_activity_options_compat(
  self : ActivityResultLauncher[I],
  input : I,
  options : T?,
) -> Unit {
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_activity_options_compat().as_jobject()
  }
  m_activity_result_launcher__launch_activity_options_compat.invoke_void_obj_obj(
    self.0,
    input.as_jobject(),
    held1,
  )
}

///|
let m_activity_result_launcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultLauncher", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncher#ActivityResultLauncher()>
pub fn[I] ActivityResultLauncher::new() -> ActivityResultLauncher[I] {
  let made = m_activity_result_launcher__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultLauncher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultLauncher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_result_launcher__unregister : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultLauncher", b"unregister", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncher#unregister()>
pub fn[I] ActivityResultLauncher::unregister(
  self : ActivityResultLauncher[I],
) -> Unit {
  m_activity_result_launcher__unregister.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject, I] ActivityResultLauncher::cast(
  obj : T,
) -> ActivityResultLauncher[I]? {
  @JniRuntime.cast(obj.as_jobject())
}
