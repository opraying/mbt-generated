///|
/// signature: Landroidx/activity/result/contract/ActivityResultContract<Ljava/lang/String;Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestPermission>
/// java: androidx.activity.result.contract.ActivityResultContracts$RequestPermission
pub struct ActivityResultContracts_RequestPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestPermission with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestPermission with fn from_jobject(
  obj,
) {
  ActivityResultContracts_RequestPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestPermission with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$RequestPermission",
  )
}

///|
pub impl Eq for ActivityResultContracts_RequestPermission with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_RequestPermission with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_RequestPermission with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_RequestPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_RequestPermission with Eq::{equal, not_equal}

///|
pub extend ActivityResultContracts_RequestPermission with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_RequestPermission with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_RequestPermission with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_RequestPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_RequestPermission with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_RequestPermission {
  fn as_activity_result_contracts_request_permission(Self) -> ActivityResultContracts_RequestPermission
}

///|
pub impl IsActivityResultContracts_RequestPermission for ActivityResultContracts_RequestPermission with fn as_activity_result_contracts_request_permission(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_RequestPermission with IsActivityResultContracts_RequestPermission::{
  as_activity_result_contracts_request_permission,
}

///|
pub impl IsActivityResultContract for ActivityResultContracts_RequestPermission with fn as_activity_result_contract(
  self,
) {
  ActivityResultContract::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_RequestPermission with IsActivityResultContract::{
  as_activity_result_contract,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_RequestPermission with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_RequestPermission with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_request_permission__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$RequestPermission",
  b"createIntent", b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestPermission#createIntent(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_RequestPermission::create_intent(
  self : ActivityResultContracts_RequestPermission,
  context : T,
  input : String,
) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_request_permission__create_intent.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_request_permission__create_intent.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_request_permission__create_intent.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_activity_result_contracts_request_permission__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$RequestPermission",
  b"getSynchronousResult", b"(Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestPermission#getSynchronousResult(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_RequestPermission::get_synchronous_result(
  self : ActivityResultContracts_RequestPermission,
  context : T,
  input : String,
) -> ActivityResultContract_SynchronousResult[@JavaLang.Boolean]? {
  let args = m_activity_result_contracts_request_permission__get_synchronous_result.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_request_permission__get_synchronous_result.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_request_permission__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) =>
      Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

///|
let m_activity_result_contracts_request_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$RequestPermission",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestPermission#RequestPermission()>
pub fn ActivityResultContracts_RequestPermission::new() -> ActivityResultContracts_RequestPermission {
  let made = m_activity_result_contracts_request_permission__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_RequestPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_RequestPermission::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_request_permission__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$RequestPermission",
  b"parseResult", b"(ILandroid/content/Intent;)Ljava/lang/Boolean;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestPermission#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_RequestPermission::parse_result(
  self : ActivityResultContracts_RequestPermission,
  result_code : Int32,
  intent : T?,
) -> @JavaLang.Boolean {
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_activity_result_contracts_request_permission__parse_result.invoke_obj_i32_obj(
    self.0,
    result_code,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Boolean::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Boolean::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_RequestPermission::cast(
  obj : T,
) -> ActivityResultContracts_RequestPermission? {
  @JniRuntime.cast(obj.as_jobject())
}
