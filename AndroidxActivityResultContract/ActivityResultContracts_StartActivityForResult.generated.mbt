/// signature: Landroidx/activity/result/contract/ActivityResultContract<Landroid/content/Intent;Landroidx/activity/result/ActivityResult;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartActivityForResult>
/// java: androidx.activity.result.contract.ActivityResultContracts$StartActivityForResult
pub struct ActivityResultContracts_StartActivityForResult(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartActivityForResult with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartActivityForResult with from_jobject(obj) {
  ActivityResultContracts_StartActivityForResult(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartActivityForResult with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$StartActivityForResult")
}

pub impl Eq for ActivityResultContracts_StartActivityForResult with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_StartActivityForResult with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_StartActivityForResult with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_StartActivityForResult with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_StartActivityForResult with Eq::{equal, not_equal}

pub extend ActivityResultContracts_StartActivityForResult with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_StartActivityForResult with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_StartActivityForResult with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_StartActivityForResult", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_StartActivityForResult with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_StartActivityForResult {
  as_activity_result_contracts_start_activity_for_result(Self) -> ActivityResultContracts_StartActivityForResult
}

pub impl IsActivityResultContracts_StartActivityForResult for ActivityResultContracts_StartActivityForResult with as_activity_result_contracts_start_activity_for_result(self) {
  self
}

pub extend ActivityResultContracts_StartActivityForResult with IsActivityResultContracts_StartActivityForResult::{as_activity_result_contracts_start_activity_for_result}

pub impl IsActivityResultContract for ActivityResultContracts_StartActivityForResult with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_StartActivityForResult with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_StartActivityForResult with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_StartActivityForResult with @JavaLang.IsObject::{as_object}

let f_activity_result_contracts_start_activity_for_result__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartActivityForResult", b"Companion", b"Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult$Companion;", true)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartActivityForResult#Companion>
pub fn ActivityResultContracts_StartActivityForResult::get_companion() -> ActivityResultContracts_StartActivityForResult_Companion {
  match f_activity_result_contracts_start_activity_for_result__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_StartActivityForResult_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultContracts_StartActivityForResult_Companion::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartActivityForResult#EXTRA_ACTIVITY_OPTIONS_BUNDLE>
pub const ActivityResultContracts_StartActivityForResult_EXTRA_ACTIVITY_OPTIONS_BUNDLE : String = "androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE"

let m_activity_result_contracts_start_activity_for_result__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartActivityForResult", b"createIntent", b"(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartActivityForResult#createIntent(android.content.Context,%20android.content.Intent)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsIntent] ActivityResultContracts_StartActivityForResult::create_intent(self : ActivityResultContracts_StartActivityForResult, context : T0, input : T1) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_start_activity_for_result__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_start_activity_for_result__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_start_activity_for_result__create_intent.release_args()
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

let m_activity_result_contracts_start_activity_for_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartActivityForResult", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartActivityForResult#StartActivityForResult()>
pub fn ActivityResultContracts_StartActivityForResult::new() -> ActivityResultContracts_StartActivityForResult {
  let made = m_activity_result_contracts_start_activity_for_result__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_StartActivityForResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_StartActivityForResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_start_activity_for_result__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$StartActivityForResult", b"parseResult", b"(ILandroid/content/Intent;)Landroidx/activity/result/ActivityResult;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartActivityForResult#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_StartActivityForResult::parse_result(self : ActivityResultContracts_StartActivityForResult, result_code : Int, intent : T?) -> @JniRuntime.JObject {
  let args = m_activity_result_contracts_start_activity_for_result__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_start_activity_for_result__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_start_activity_for_result__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_StartActivityForResult::cast(obj : T) -> ActivityResultContracts_StartActivityForResult? {
  @JniRuntime.cast(obj.as_jobject())
}

/// signature: (Landroid/content/Context;TI;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<TO;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract#getSynchronousResult(android.content.Context,%20java.lang.Object)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsIntent] ActivityResultContracts_StartActivityForResult::get_synchronous_result(self : ActivityResultContracts_StartActivityForResult, context : T0, input : T1) -> ActivityResultContract_SynchronousResult[@JniRuntime.JObject]? {
  let super_ : ActivityResultContract[@AndroidContent.Intent, @JniRuntime.JObject] = ActivityResultContract::from_jobject(self.0)
  super_.get_synchronous_result(context, input.as_intent())
}

