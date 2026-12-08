///|
/// signature: Landroidx/activity/result/contract/ActivityResultContract<Ljava/lang/String;Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetContent>
/// java: androidx.activity.result.contract.ActivityResultContracts$GetContent
pub struct ActivityResultContracts_GetContent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_GetContent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_GetContent with fn from_jobject(
  obj,
) {
  ActivityResultContracts_GetContent(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_GetContent with fn static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$GetContent")
}

///|
pub impl Eq for ActivityResultContracts_GetContent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_GetContent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_GetContent with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_GetContent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_GetContent with Eq::{equal, not_equal}

///|
pub extend ActivityResultContracts_GetContent with Hash::{hash_combine, hash}

///|
pub extend ActivityResultContracts_GetContent with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultContracts_GetContent with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_GetContent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_GetContent with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultContracts_GetContent {
  fn as_activity_result_contracts_get_content(Self) -> ActivityResultContracts_GetContent
}

///|
pub impl IsActivityResultContracts_GetContent for ActivityResultContracts_GetContent with fn as_activity_result_contracts_get_content(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_GetContent with IsActivityResultContracts_GetContent::{
  as_activity_result_contracts_get_content,
}

///|
pub impl IsActivityResultContract for ActivityResultContracts_GetContent with fn as_activity_result_contract(
  self,
) {
  ActivityResultContract::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_GetContent with IsActivityResultContract::{
  as_activity_result_contract,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_GetContent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_GetContent with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_get_content__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetContent", b"createIntent",
  b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetContent#createIntent(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_GetContent::create_intent(
  self : ActivityResultContracts_GetContent,
  context : T,
  input : String,
) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_get_content__create_intent.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_get_content__create_intent.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_get_content__create_intent.release_args()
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
let m_activity_result_contracts_get_content__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetContent", b"getSynchronousResult",
  b"(Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetContent#getSynchronousResult(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_GetContent::get_synchronous_result(
  self : ActivityResultContracts_GetContent,
  context : T,
  input : String,
) -> ActivityResultContract_SynchronousResult[@AndroidNet.Uri]? {
  let args = m_activity_result_contracts_get_content__get_synchronous_result.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_get_content__get_synchronous_result.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_get_content__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) =>
      Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

///|
let m_activity_result_contracts_get_content__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetContent", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetContent#GetContent()>
pub fn ActivityResultContracts_GetContent::new() -> ActivityResultContracts_GetContent {
  let made = m_activity_result_contracts_get_content__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_GetContent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_GetContent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_get_content__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetContent", b"parseResult",
  b"(ILandroid/content/Intent;)Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetContent#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_GetContent::parse_result(
  self : ActivityResultContracts_GetContent,
  result_code : Int32,
  intent : T?,
) -> @AndroidNet.Uri? {
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_activity_result_contracts_get_content__parse_result.invoke_obj_i32_obj(
    self.0,
    result_code,
    held1,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_GetContent::cast(
  obj : T,
) -> ActivityResultContracts_GetContent? {
  @JniRuntime.cast(obj.as_jobject())
}
