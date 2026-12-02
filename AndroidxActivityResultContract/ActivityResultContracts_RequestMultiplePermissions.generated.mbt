/// signature: Landroidx/activity/result/contract/ActivityResultContract<[Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions>
/// java: androidx.activity.result.contract.ActivityResultContracts$RequestMultiplePermissions
pub struct ActivityResultContracts_RequestMultiplePermissions(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestMultiplePermissions with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestMultiplePermissions with from_jobject(obj) {
  ActivityResultContracts_RequestMultiplePermissions(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestMultiplePermissions with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions")
}

pub impl Eq for ActivityResultContracts_RequestMultiplePermissions with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_RequestMultiplePermissions with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_RequestMultiplePermissions with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_RequestMultiplePermissions with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_RequestMultiplePermissions with Eq::{equal, not_equal}

pub extend ActivityResultContracts_RequestMultiplePermissions with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_RequestMultiplePermissions with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_RequestMultiplePermissions with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_RequestMultiplePermissions", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_RequestMultiplePermissions with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_RequestMultiplePermissions {
  as_activity_result_contracts_request_multiple_permissions(Self) -> ActivityResultContracts_RequestMultiplePermissions
}

pub impl IsActivityResultContracts_RequestMultiplePermissions for ActivityResultContracts_RequestMultiplePermissions with as_activity_result_contracts_request_multiple_permissions(self) {
  self
}

pub extend ActivityResultContracts_RequestMultiplePermissions with IsActivityResultContracts_RequestMultiplePermissions::{as_activity_result_contracts_request_multiple_permissions}

pub impl IsActivityResultContract for ActivityResultContracts_RequestMultiplePermissions with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_RequestMultiplePermissions with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_RequestMultiplePermissions with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_RequestMultiplePermissions with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#ACTION_REQUEST_PERMISSIONS>
pub const ActivityResultContracts_RequestMultiplePermissions_ACTION_REQUEST_PERMISSIONS : String = "androidx.activity.result.contract.action.REQUEST_PERMISSIONS"

let f_activity_result_contracts_request_multiple_permissions__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions", b"Companion", b"Landroidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions$Companion;", true)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#Companion>
pub fn ActivityResultContracts_RequestMultiplePermissions::get_companion() -> ActivityResultContracts_RequestMultiplePermissions_Companion {
  match f_activity_result_contracts_request_multiple_permissions__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_RequestMultiplePermissions_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultContracts_RequestMultiplePermissions_Companion::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#EXTRA_PERMISSIONS>
pub const ActivityResultContracts_RequestMultiplePermissions_EXTRA_PERMISSIONS : String = "androidx.activity.result.contract.extra.PERMISSIONS"

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#EXTRA_PERMISSION_GRANT_RESULTS>
pub const ActivityResultContracts_RequestMultiplePermissions_EXTRA_PERMISSION_GRANT_RESULTS : String = "androidx.activity.result.contract.extra.PERMISSION_GRANT_RESULTS"

let m_activity_result_contracts_request_multiple_permissions__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions", b"createIntent", b"(Landroid/content/Context;[Ljava/lang/String;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#createIntent(android.content.Context,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_RequestMultiplePermissions::create_intent(self : ActivityResultContracts_RequestMultiplePermissions, context : T, input : @JniRuntime.JObjectArray[@JavaLang.JString]) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_request_multiple_permissions__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_request_multiple_permissions__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_request_multiple_permissions__create_intent.release_args()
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

let m_activity_result_contracts_request_multiple_permissions__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions", b"getSynchronousResult", b"(Landroid/content/Context;[Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;", false)
/// signature: (Landroid/content/Context;[Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#getSynchronousResult(android.content.Context,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_RequestMultiplePermissions::get_synchronous_result(self : ActivityResultContracts_RequestMultiplePermissions, context : T, input : @JniRuntime.JObjectArray[@JavaLang.JString]) -> ActivityResultContract_SynchronousResult[@JavaUtil.Map[@JavaLang.JString, @JavaLang.Boolean]]? {
  let args = m_activity_result_contracts_request_multiple_permissions__get_synchronous_result.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_request_multiple_permissions__get_synchronous_result.invoke_obj(self.0, args)
  m_activity_result_contracts_request_multiple_permissions__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

let m_activity_result_contracts_request_multiple_permissions__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#RequestMultiplePermissions()>
pub fn ActivityResultContracts_RequestMultiplePermissions::new() -> ActivityResultContracts_RequestMultiplePermissions {
  let made = m_activity_result_contracts_request_multiple_permissions__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_RequestMultiplePermissions::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_RequestMultiplePermissions::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_request_multiple_permissions__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions", b"parseResult", b"(ILandroid/content/Intent;)Ljava/util/Map;", false)
/// signature: (ILandroid/content/Intent;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_RequestMultiplePermissions::parse_result(self : ActivityResultContracts_RequestMultiplePermissions, result_code : Int, intent : T?) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.Boolean] {
  let args = m_activity_result_contracts_request_multiple_permissions__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_request_multiple_permissions__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_request_multiple_permissions__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_RequestMultiplePermissions::cast(obj : T) -> ActivityResultContracts_RequestMultiplePermissions? {
  @JniRuntime.cast(obj.as_jobject())
}

