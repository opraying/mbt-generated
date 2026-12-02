/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract>
/// java: androidx.activity.result.contract.ActivityResultContract
pub struct ActivityResultContract[I, O](@JniRuntime.JObject)

pub impl[I, O] @JniRuntime.JavaObject for ActivityResultContract[I, O] with as_jobject(self) {
  self.0
}

pub impl[I, O] @JniRuntime.JavaObject for ActivityResultContract[I, O] with from_jobject(obj) {
  ActivityResultContract(obj)
}

pub impl[I, O] @JniRuntime.JavaObject for ActivityResultContract[I, O] with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContract")
}

pub impl[I, O] Eq for ActivityResultContract[I, O] with equal(self, other) {
  self.0 == other.0
}

pub impl[I, O] Hash for ActivityResultContract[I, O] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[I, O] Show for ActivityResultContract[I, O] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContract with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContract with Eq::{equal, not_equal}

pub extend ActivityResultContract with Hash::{hash_combine, hash}

pub extend ActivityResultContract with Show::{output, to_string}

pub impl[I, O] @debug.Debug for ActivityResultContract[I, O] with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContract", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContract with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContract {
  as_activity_result_contract(Self) -> ActivityResultContract[@JniRuntime.JObject, @JniRuntime.JObject]
}

pub impl[I, O] IsActivityResultContract for ActivityResultContract[I, O] with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContract with IsActivityResultContract::{as_activity_result_contract}

pub impl[I, O] @JavaLang.IsObject for ActivityResultContract[I, O] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContract with @JavaLang.IsObject::{as_object}

let m_activity_result_contract__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContract", b"createIntent", b"(Landroid/content/Context;Ljava/lang/Object;)Landroid/content/Intent;", false)
/// signature: (Landroid/content/Context;TI;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract#createIntent(android.content.Context,%20java.lang.Object)>
pub fn[I : @JniRuntime.JavaObject, O, T : @AndroidContent.IsContext] ActivityResultContract::create_intent(self : ActivityResultContract[I, O], context : T, input : I) -> @AndroidContent.Intent {
  let args = m_activity_result_contract__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contract__create_intent.invoke_obj(self.0, args)
  m_activity_result_contract__create_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

let m_activity_result_contract__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContract", b"getSynchronousResult", b"(Landroid/content/Context;Ljava/lang/Object;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;", false)
/// signature: (Landroid/content/Context;TI;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<TO;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract#getSynchronousResult(android.content.Context,%20java.lang.Object)>
pub fn[I : @JniRuntime.JavaObject, O, T : @AndroidContent.IsContext] ActivityResultContract::get_synchronous_result(self : ActivityResultContract[I, O], context : T, input : I) -> ActivityResultContract_SynchronousResult[O]? {
  let args = m_activity_result_contract__get_synchronous_result.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contract__get_synchronous_result.invoke_obj(self.0, args)
  m_activity_result_contract__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

let m_activity_result_contract__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContract", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract#ActivityResultContract()>
pub fn[I, O] ActivityResultContract::new() -> ActivityResultContract[I, O] {
  let made = m_activity_result_contract__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContract::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContract::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contract__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContract", b"parseResult", b"(ILandroid/content/Intent;)Ljava/lang/Object;", false)
/// signature: (ILandroid/content/Intent;)TO;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract#parseResult(int,%20android.content.Intent)>
pub fn[I, O : @JniRuntime.JavaObject, T : @AndroidContent.IsIntent] ActivityResultContract::parse_result(self : ActivityResultContract[I, O], resultCode : Int, intent : T?) -> O? {
  let args = m_activity_result_contract__parse_result.borrow_args(2)
  args.set_i32(0, resultCode)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contract__parse_result.invoke_obj(self.0, args)
  m_activity_result_contract__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(O::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject, I, O] ActivityResultContract::cast(obj : T) -> ActivityResultContract[I, O]? {
  @JniRuntime.cast(obj.as_jobject())
}

