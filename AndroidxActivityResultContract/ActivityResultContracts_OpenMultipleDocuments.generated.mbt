///|
/// signature: Landroidx/activity/result/contract/ActivityResultContract<[Ljava/lang/String;Ljava/util/List<Landroid/net/Uri;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenMultipleDocuments>
/// java: androidx.activity.result.contract.ActivityResultContracts$OpenMultipleDocuments
pub struct ActivityResultContracts_OpenMultipleDocuments(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_OpenMultipleDocuments with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_OpenMultipleDocuments with fn from_jobject(
  obj,
) {
  ActivityResultContracts_OpenMultipleDocuments(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_OpenMultipleDocuments with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$OpenMultipleDocuments",
  )
}

///|
pub impl Eq for ActivityResultContracts_OpenMultipleDocuments with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_OpenMultipleDocuments with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_OpenMultipleDocuments with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_OpenMultipleDocuments with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_OpenMultipleDocuments",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_OpenMultipleDocuments {
  fn as_activity_result_contracts_open_multiple_documents(Self) -> ActivityResultContracts_OpenMultipleDocuments
}

///|
pub impl IsActivityResultContracts_OpenMultipleDocuments for ActivityResultContracts_OpenMultipleDocuments with fn as_activity_result_contracts_open_multiple_documents(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with IsActivityResultContracts_OpenMultipleDocuments::{
  as_activity_result_contracts_open_multiple_documents,
}

///|
pub impl IsActivityResultContract for ActivityResultContracts_OpenMultipleDocuments with fn as_activity_result_contract(
  self,
) {
  ActivityResultContract::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with IsActivityResultContract::{
  as_activity_result_contract,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_OpenMultipleDocuments with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_OpenMultipleDocuments with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_open_multiple_documents__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$OpenMultipleDocuments",
  b"createIntent", b"(Landroid/content/Context;[Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenMultipleDocuments#createIntent(android.content.Context,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_OpenMultipleDocuments::create_intent(
  self : ActivityResultContracts_OpenMultipleDocuments,
  context : T,
  input : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidContent.Intent {
  let value = m_activity_result_contracts_open_multiple_documents__create_intent.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    input.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_activity_result_contracts_open_multiple_documents__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$OpenMultipleDocuments",
  b"getSynchronousResult", b"(Landroid/content/Context;[Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;",
  false,
)

///|
/// signature: (Landroid/content/Context;[Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Ljava/util/List<Landroid/net/Uri;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenMultipleDocuments#getSynchronousResult(android.content.Context,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_OpenMultipleDocuments::get_synchronous_result(
  self : ActivityResultContracts_OpenMultipleDocuments,
  context : T,
  input : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> ActivityResultContract_SynchronousResult[@JavaUtil.List[@AndroidNet.Uri]]? {
  let value = m_activity_result_contracts_open_multiple_documents__get_synchronous_result.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    input.as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

///|
let m_activity_result_contracts_open_multiple_documents__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$OpenMultipleDocuments",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenMultipleDocuments#OpenMultipleDocuments()>
pub fn ActivityResultContracts_OpenMultipleDocuments::new() -> ActivityResultContracts_OpenMultipleDocuments {
  let made = m_activity_result_contracts_open_multiple_documents__new.invoke_new_0()
  match made {
    Some(obj) =>
      ActivityResultContracts_OpenMultipleDocuments::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_OpenMultipleDocuments::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_open_multiple_documents__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$OpenMultipleDocuments",
  b"parseResult", b"(ILandroid/content/Intent;)Ljava/util/List;", false,
)

///|
/// signature: (ILandroid/content/Intent;)Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenMultipleDocuments#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_OpenMultipleDocuments::parse_result(
  self : ActivityResultContracts_OpenMultipleDocuments,
  result_code : Int32,
  intent : T?,
) -> @JavaUtil.List[@AndroidNet.Uri] {
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_activity_result_contracts_open_multiple_documents__parse_result.invoke_obj_i32_obj(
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
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_OpenMultipleDocuments::cast(
  obj : T,
) -> ActivityResultContracts_OpenMultipleDocuments? {
  @JniRuntime.cast(obj.as_jobject())
}
