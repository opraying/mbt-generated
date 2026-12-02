/// signature: Landroidx/activity/result/contract/ActivityResultContract<Landroid/net/Uri;Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenDocumentTree>
/// java: androidx.activity.result.contract.ActivityResultContracts$OpenDocumentTree
pub struct ActivityResultContracts_OpenDocumentTree(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_OpenDocumentTree with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_OpenDocumentTree with from_jobject(obj) {
  ActivityResultContracts_OpenDocumentTree(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_OpenDocumentTree with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$OpenDocumentTree")
}

pub impl Eq for ActivityResultContracts_OpenDocumentTree with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_OpenDocumentTree with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_OpenDocumentTree with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_OpenDocumentTree with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_OpenDocumentTree with Eq::{equal, not_equal}

pub extend ActivityResultContracts_OpenDocumentTree with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_OpenDocumentTree with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_OpenDocumentTree with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_OpenDocumentTree", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_OpenDocumentTree with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_OpenDocumentTree {
  as_activity_result_contracts_open_document_tree(Self) -> ActivityResultContracts_OpenDocumentTree
}

pub impl IsActivityResultContracts_OpenDocumentTree for ActivityResultContracts_OpenDocumentTree with as_activity_result_contracts_open_document_tree(self) {
  self
}

pub extend ActivityResultContracts_OpenDocumentTree with IsActivityResultContracts_OpenDocumentTree::{as_activity_result_contracts_open_document_tree}

pub impl IsActivityResultContract for ActivityResultContracts_OpenDocumentTree with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_OpenDocumentTree with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_OpenDocumentTree with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_OpenDocumentTree with @JavaLang.IsObject::{as_object}

let m_activity_result_contracts_open_document_tree__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$OpenDocumentTree", b"createIntent", b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenDocumentTree#createIntent(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ActivityResultContracts_OpenDocumentTree::create_intent(self : ActivityResultContracts_OpenDocumentTree, context : T0, input : T1?) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_open_document_tree__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match input {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_open_document_tree__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_open_document_tree__create_intent.release_args()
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

let m_activity_result_contracts_open_document_tree__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$OpenDocumentTree", b"getSynchronousResult", b"(Landroid/content/Context;Landroid/net/Uri;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;", false)
/// signature: (Landroid/content/Context;Landroid/net/Uri;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenDocumentTree#getSynchronousResult(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ActivityResultContracts_OpenDocumentTree::get_synchronous_result(self : ActivityResultContracts_OpenDocumentTree, context : T0, input : T1?) -> ActivityResultContract_SynchronousResult[@AndroidNet.Uri]? {
  let args = m_activity_result_contracts_open_document_tree__get_synchronous_result.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match input {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_open_document_tree__get_synchronous_result.invoke_obj(self.0, args)
  m_activity_result_contracts_open_document_tree__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

let m_activity_result_contracts_open_document_tree__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$OpenDocumentTree", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenDocumentTree#OpenDocumentTree()>
pub fn ActivityResultContracts_OpenDocumentTree::new() -> ActivityResultContracts_OpenDocumentTree {
  let made = m_activity_result_contracts_open_document_tree__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_OpenDocumentTree::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_OpenDocumentTree::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_open_document_tree__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$OpenDocumentTree", b"parseResult", b"(ILandroid/content/Intent;)Landroid/net/Uri;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.OpenDocumentTree#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_OpenDocumentTree::parse_result(self : ActivityResultContracts_OpenDocumentTree, result_code : Int, intent : T?) -> @AndroidNet.Uri? {
  let args = m_activity_result_contracts_open_document_tree__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_open_document_tree__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_open_document_tree__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_OpenDocumentTree::cast(obj : T) -> ActivityResultContracts_OpenDocumentTree? {
  @JniRuntime.cast(obj.as_jobject())
}

