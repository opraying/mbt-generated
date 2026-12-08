///|
/// signature: Landroidx/activity/result/contract/ActivityResultContract<Ljava/lang/String;Ljava/util/List<Landroid/net/Uri;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetMultipleContents>
/// java: androidx.activity.result.contract.ActivityResultContracts$GetMultipleContents
pub struct ActivityResultContracts_GetMultipleContents(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_GetMultipleContents with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_GetMultipleContents with fn from_jobject(
  obj,
) {
  ActivityResultContracts_GetMultipleContents(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_GetMultipleContents with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$GetMultipleContents",
  )
}

///|
pub impl Eq for ActivityResultContracts_GetMultipleContents with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_GetMultipleContents with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_GetMultipleContents with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_GetMultipleContents with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_GetMultipleContents with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_GetMultipleContents with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_GetMultipleContents with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_GetMultipleContents with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_GetMultipleContents",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_GetMultipleContents with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_GetMultipleContents {
  fn as_activity_result_contracts_get_multiple_contents(Self) -> ActivityResultContracts_GetMultipleContents
}

///|
pub impl IsActivityResultContracts_GetMultipleContents for ActivityResultContracts_GetMultipleContents with fn as_activity_result_contracts_get_multiple_contents(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_GetMultipleContents with IsActivityResultContracts_GetMultipleContents::{
  as_activity_result_contracts_get_multiple_contents,
}

///|
pub impl IsActivityResultContract for ActivityResultContracts_GetMultipleContents with fn as_activity_result_contract(
  self,
) {
  ActivityResultContract::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_GetMultipleContents with IsActivityResultContract::{
  as_activity_result_contract,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_GetMultipleContents with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_GetMultipleContents with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_result_contracts_get_multiple_contents__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetMultipleContents",
  b"Companion", b"Landroidx/activity/result/contract/ActivityResultContracts$GetMultipleContents$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetMultipleContents#Companion>
pub fn ActivityResultContracts_GetMultipleContents::get_companion() -> ActivityResultContracts_GetMultipleContents_Companion {
  match
    f_activity_result_contracts_get_multiple_contents__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_GetMultipleContents_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_GetMultipleContents_Companion::from_jobject(obj)
  }
}

///|
let m_activity_result_contracts_get_multiple_contents__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetMultipleContents",
  b"createIntent", b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetMultipleContents#createIntent(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_GetMultipleContents::create_intent(
  self : ActivityResultContracts_GetMultipleContents,
  context : T,
  input : String,
) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_get_multiple_contents__create_intent.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_get_multiple_contents__create_intent.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_get_multiple_contents__create_intent.release_args()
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
let m_activity_result_contracts_get_multiple_contents__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetMultipleContents",
  b"getSynchronousResult", b"(Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Ljava/util/List<Landroid/net/Uri;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetMultipleContents#getSynchronousResult(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_GetMultipleContents::get_synchronous_result(
  self : ActivityResultContracts_GetMultipleContents,
  context : T,
  input : String,
) -> ActivityResultContract_SynchronousResult[@JavaUtil.List[@AndroidNet.Uri]]? {
  let args = m_activity_result_contracts_get_multiple_contents__get_synchronous_result.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_get_multiple_contents__get_synchronous_result.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_get_multiple_contents__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) =>
      Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

///|
let m_activity_result_contracts_get_multiple_contents__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetMultipleContents",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetMultipleContents#GetMultipleContents()>
pub fn ActivityResultContracts_GetMultipleContents::new() -> ActivityResultContracts_GetMultipleContents {
  let made = m_activity_result_contracts_get_multiple_contents__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_GetMultipleContents::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_GetMultipleContents::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_get_multiple_contents__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$GetMultipleContents",
  b"parseResult", b"(ILandroid/content/Intent;)Ljava/util/List;", false,
)

///|
/// signature: (ILandroid/content/Intent;)Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.GetMultipleContents#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_GetMultipleContents::parse_result(
  self : ActivityResultContracts_GetMultipleContents,
  result_code : Int32,
  intent : T?,
) -> @JavaUtil.List[@AndroidNet.Uri] {
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_activity_result_contracts_get_multiple_contents__parse_result.invoke_obj_i32_obj(
    self.0,
    result_code,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_GetMultipleContents::cast(
  obj : T,
) -> ActivityResultContracts_GetMultipleContents? {
  @JniRuntime.cast(obj.as_jobject())
}
