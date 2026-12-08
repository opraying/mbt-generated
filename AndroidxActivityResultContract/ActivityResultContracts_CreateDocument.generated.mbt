///|
/// signature: Landroidx/activity/result/contract/ActivityResultContract<Ljava/lang/String;Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CreateDocument>
/// java: androidx.activity.result.contract.ActivityResultContracts$CreateDocument
pub struct ActivityResultContracts_CreateDocument(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_CreateDocument with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_CreateDocument with fn from_jobject(
  obj,
) {
  ActivityResultContracts_CreateDocument(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_CreateDocument with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$CreateDocument",
  )
}

///|
pub impl Eq for ActivityResultContracts_CreateDocument with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_CreateDocument with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_CreateDocument with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_CreateDocument with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_CreateDocument with Eq::{equal, not_equal}

///|
pub extend ActivityResultContracts_CreateDocument with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_CreateDocument with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultContracts_CreateDocument with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_CreateDocument",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_CreateDocument with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultContracts_CreateDocument {
  fn as_activity_result_contracts_create_document(Self) -> ActivityResultContracts_CreateDocument
}

///|
pub impl IsActivityResultContracts_CreateDocument for ActivityResultContracts_CreateDocument with fn as_activity_result_contracts_create_document(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_CreateDocument with IsActivityResultContracts_CreateDocument::{
  as_activity_result_contracts_create_document,
}

///|
pub impl IsActivityResultContract for ActivityResultContracts_CreateDocument with fn as_activity_result_contract(
  self,
) {
  ActivityResultContract::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_CreateDocument with IsActivityResultContract::{
  as_activity_result_contract,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_CreateDocument with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_CreateDocument with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_create_document__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CreateDocument", b"createIntent",
  b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CreateDocument#createIntent(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_CreateDocument::create_intent(
  self : ActivityResultContracts_CreateDocument,
  context : T,
  input : String,
) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_create_document__create_intent.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_create_document__create_intent.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_create_document__create_intent.release_args()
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
let m_activity_result_contracts_create_document__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CreateDocument", b"getSynchronousResult",
  b"(Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/lang/String;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CreateDocument#getSynchronousResult(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_CreateDocument::get_synchronous_result(
  self : ActivityResultContracts_CreateDocument,
  context : T,
  input : String,
) -> ActivityResultContract_SynchronousResult[@AndroidNet.Uri]? {
  let args = m_activity_result_contracts_create_document__get_synchronous_result.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, input)
  let value = m_activity_result_contracts_create_document__get_synchronous_result.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_create_document__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) =>
      Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

///|
let m_activity_result_contracts_create_document__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CreateDocument", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CreateDocument#CreateDocument()>
pub fn ActivityResultContracts_CreateDocument::new() -> ActivityResultContracts_CreateDocument {
  let made = m_activity_result_contracts_create_document__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_CreateDocument::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_CreateDocument::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_create_document__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CreateDocument", b"<init>",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CreateDocument#CreateDocument(java.lang.String)>
pub fn ActivityResultContracts_CreateDocument::new_string(
  mime_type : String,
) -> ActivityResultContracts_CreateDocument {
  let args = m_activity_result_contracts_create_document__new_string.borrow_args(
    1,
  )
  args.set_string(0, mime_type)
  let made = m_activity_result_contracts_create_document__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_result_contracts_create_document__new_string.release_args()
  match made {
    Some(obj) => ActivityResultContracts_CreateDocument::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_CreateDocument::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_create_document__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CreateDocument", b"parseResult",
  b"(ILandroid/content/Intent;)Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CreateDocument#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_CreateDocument::parse_result(
  self : ActivityResultContracts_CreateDocument,
  result_code : Int32,
  intent : T?,
) -> @AndroidNet.Uri? {
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_activity_result_contracts_create_document__parse_result.invoke_obj_i32_obj(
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
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_CreateDocument::cast(
  obj : T,
) -> ActivityResultContracts_CreateDocument? {
  @JniRuntime.cast(obj.as_jobject())
}
