/// signature: Landroidx/activity/result/contract/ActivityResultContract<Landroidx/activity/result/IntentSenderRequest;Landroidx/activity/result/ActivityResult;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult>
/// java: androidx.activity.result.contract.ActivityResultContracts$StartIntentSenderForResult
pub struct ActivityResultContracts_StartIntentSenderForResult(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartIntentSenderForResult with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartIntentSenderForResult with from_jobject(obj) {
  ActivityResultContracts_StartIntentSenderForResult(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartIntentSenderForResult with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult")
}

pub impl Eq for ActivityResultContracts_StartIntentSenderForResult with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_StartIntentSenderForResult with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_StartIntentSenderForResult with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_StartIntentSenderForResult with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_StartIntentSenderForResult with Eq::{equal, not_equal}

pub extend ActivityResultContracts_StartIntentSenderForResult with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_StartIntentSenderForResult with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_StartIntentSenderForResult with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_StartIntentSenderForResult", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_StartIntentSenderForResult with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_StartIntentSenderForResult {
  as_activity_result_contracts_start_intent_sender_for_result(Self) -> ActivityResultContracts_StartIntentSenderForResult
}

pub impl IsActivityResultContracts_StartIntentSenderForResult for ActivityResultContracts_StartIntentSenderForResult with as_activity_result_contracts_start_intent_sender_for_result(self) {
  self
}

pub extend ActivityResultContracts_StartIntentSenderForResult with IsActivityResultContracts_StartIntentSenderForResult::{as_activity_result_contracts_start_intent_sender_for_result}

pub impl IsActivityResultContract for ActivityResultContracts_StartIntentSenderForResult with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_StartIntentSenderForResult with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_StartIntentSenderForResult with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_StartIntentSenderForResult with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult#ACTION_INTENT_SENDER_REQUEST>
pub const ActivityResultContracts_StartIntentSenderForResult_ACTION_INTENT_SENDER_REQUEST : String = "androidx.activity.result.contract.action.INTENT_SENDER_REQUEST"

let f_activity_result_contracts_start_intent_sender_for_result__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult", b"Companion", b"Landroidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult$Companion;", true)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult#Companion>
pub fn ActivityResultContracts_StartIntentSenderForResult::get_companion() -> ActivityResultContracts_StartIntentSenderForResult_Companion {
  match f_activity_result_contracts_start_intent_sender_for_result__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_StartIntentSenderForResult_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultContracts_StartIntentSenderForResult_Companion::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult#EXTRA_INTENT_SENDER_REQUEST>
pub const ActivityResultContracts_StartIntentSenderForResult_EXTRA_INTENT_SENDER_REQUEST : String = "androidx.activity.result.contract.extra.INTENT_SENDER_REQUEST"

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult#EXTRA_SEND_INTENT_EXCEPTION>
pub const ActivityResultContracts_StartIntentSenderForResult_EXTRA_SEND_INTENT_EXCEPTION : String = "androidx.activity.result.contract.extra.SEND_INTENT_EXCEPTION"

let m_activity_result_contracts_start_intent_sender_for_result__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult", b"createIntent", b"(Landroid/content/Context;Landroidx/activity/result/IntentSenderRequest;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult#createIntent(android.content.Context,%20androidx.activity.result.IntentSenderRequest)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_StartIntentSenderForResult::create_intent(self : ActivityResultContracts_StartIntentSenderForResult, context : T, input : @JniRuntime.JObject) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_start_intent_sender_for_result__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_start_intent_sender_for_result__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_start_intent_sender_for_result__create_intent.release_args()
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

let m_activity_result_contracts_start_intent_sender_for_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult#StartIntentSenderForResult()>
pub fn ActivityResultContracts_StartIntentSenderForResult::new() -> ActivityResultContracts_StartIntentSenderForResult {
  let made = m_activity_result_contracts_start_intent_sender_for_result__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_StartIntentSenderForResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_StartIntentSenderForResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_start_intent_sender_for_result__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult", b"parseResult", b"(ILandroid/content/Intent;)Landroidx/activity/result/ActivityResult;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_StartIntentSenderForResult::parse_result(self : ActivityResultContracts_StartIntentSenderForResult, result_code : Int, intent : T?) -> @JniRuntime.JObject {
  let args = m_activity_result_contracts_start_intent_sender_for_result__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_start_intent_sender_for_result__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_start_intent_sender_for_result__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_StartIntentSenderForResult::cast(obj : T) -> ActivityResultContracts_StartIntentSenderForResult? {
  @JniRuntime.cast(obj.as_jobject())
}

/// signature: (Landroid/content/Context;TI;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<TO;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract#getSynchronousResult(android.content.Context,%20java.lang.Object)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_StartIntentSenderForResult::get_synchronous_result(self : ActivityResultContracts_StartIntentSenderForResult, context : T, input : @JniRuntime.JObject) -> ActivityResultContract_SynchronousResult[@JniRuntime.JObject]? {
  let super_ : ActivityResultContract[@JniRuntime.JObject, @JniRuntime.JObject] = ActivityResultContract::from_jobject(self.0)
  super_.get_synchronous_result(context, input)
}

