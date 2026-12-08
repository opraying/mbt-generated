///|
/// Defines the contract between a documents provider and the platform.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract>
/// java: android.provider.DocumentsContract
pub struct DocumentsContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DocumentsContract with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DocumentsContract with fn from_jobject(obj) {
  DocumentsContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for DocumentsContract with fn static_class_name() {
  Some(b"android/provider/DocumentsContract")
}

///|
pub impl Eq for DocumentsContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DocumentsContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DocumentsContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DocumentsContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DocumentsContract with Eq::{equal, not_equal}

///|
pub extend DocumentsContract with Hash::{hash_combine, hash}

///|
pub extend DocumentsContract with Show::{output, to_string}

///|
pub impl @debug.Debug for DocumentsContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DocumentsContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DocumentsContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsDocumentsContract {
  fn as_documents_contract(Self) -> DocumentsContract
}

///|
pub impl IsDocumentsContract for DocumentsContract with fn as_documents_contract(
  self,
) {
  self
}

///|
pub extend DocumentsContract with IsDocumentsContract::{as_documents_contract}

///|
pub impl @JavaLang.IsObject for DocumentsContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DocumentsContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#ACTION_DOCUMENT_SETTINGS>
pub const DocumentsContract_ACTION_DOCUMENT_SETTINGS : String = "android.provider.action.DOCUMENT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#EXTRA_ERROR>
pub const DocumentsContract_EXTRA_ERROR : String = "error"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#EXTRA_EXCLUDE_SELF>
pub const DocumentsContract_EXTRA_EXCLUDE_SELF : String = "android.provider.extra.EXCLUDE_SELF"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#EXTRA_INFO>
pub const DocumentsContract_EXTRA_INFO : String = "info"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#EXTRA_INITIAL_URI>
pub const DocumentsContract_EXTRA_INITIAL_URI : String = "android.provider.extra.INITIAL_URI"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#EXTRA_LOADING>
pub const DocumentsContract_EXTRA_LOADING : String = "loading"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#EXTRA_ORIENTATION>
pub const DocumentsContract_EXTRA_ORIENTATION : String = "android.provider.extra.ORIENTATION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#EXTRA_PROMPT>
pub const DocumentsContract_EXTRA_PROMPT : String = "android.provider.extra.PROMPT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#METADATA_EXIF>
pub const DocumentsContract_METADATA_EXIF : String = "android:documentExif"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#METADATA_TREE_COUNT>
pub const DocumentsContract_METADATA_TREE_COUNT : String = "android:metadataTreeCount"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#METADATA_TREE_SIZE>
pub const DocumentsContract_METADATA_TREE_SIZE : String = "android:metadataTreeSize"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#METADATA_TYPES>
pub const DocumentsContract_METADATA_TYPES : String = "android:documentMetadataTypes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#PROVIDER_INTERFACE>
pub const DocumentsContract_PROVIDER_INTERFACE : String = "android.content.action.DOCUMENTS_PROVIDER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#QUERY_ARG_DISPLAY_NAME>
pub const DocumentsContract_QUERY_ARG_DISPLAY_NAME : String = "android:query-arg-display-name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#QUERY_ARG_EXCLUDE_MEDIA>
pub const DocumentsContract_QUERY_ARG_EXCLUDE_MEDIA : String = "android:query-arg-exclude-media"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#QUERY_ARG_FILE_SIZE_OVER>
pub const DocumentsContract_QUERY_ARG_FILE_SIZE_OVER : String = "android:query-arg-file-size-over"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#QUERY_ARG_LAST_MODIFIED_AFTER>
pub const DocumentsContract_QUERY_ARG_LAST_MODIFIED_AFTER : String = "android:query-arg-last-modified-after"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#QUERY_ARG_MIME_TYPES>
pub const DocumentsContract_QUERY_ARG_MIME_TYPES : String = "android:query-arg-mime-types"

///|
let m_documents_contract__build_child_documents_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildChildDocumentsUri", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing the children of the target directory in a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildChildDocumentsUri(java.lang.String,%20java.lang.String)>
pub fn DocumentsContract::build_child_documents_uri(
  authority : String,
  parent_document_id : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_child_documents_uri.borrow_args(2)
  args.set_string(0, authority)
  args.set_string(1, parent_document_id)
  let value = m_documents_contract__build_child_documents_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_documents_contract__build_child_documents_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_child_documents_uri_using_tree : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildChildDocumentsUriUsingTree", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing the children of the target directory in a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildChildDocumentsUriUsingTree(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DocumentsContract::build_child_documents_uri_using_tree(
  tree_uri : T,
  parent_document_id : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_child_documents_uri_using_tree.borrow_args(
    2,
  )
  let held0 = tree_uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, parent_document_id)
  let value = m_documents_contract__build_child_documents_uri_using_tree.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_documents_contract__build_child_documents_uri_using_tree.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_document_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildDocumentUri", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing the target `Document#COLUMN_DOCUMENT_ID` in a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildDocumentUri(java.lang.String,%20java.lang.String)>
pub fn DocumentsContract::build_document_uri(
  authority : String,
  document_id : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_document_uri.borrow_args(2)
  args.set_string(0, authority)
  args.set_string(1, document_id)
  let value = m_documents_contract__build_document_uri.invoke_static_obj(args)
  args.drop_locals()
  m_documents_contract__build_document_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_document_uri_using_tree : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildDocumentUriUsingTree", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing the target `Document#COLUMN_DOCUMENT_ID` in a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildDocumentUriUsingTree(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DocumentsContract::build_document_uri_using_tree(
  tree_uri : T,
  document_id : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_document_uri_using_tree.borrow_args(2)
  let held0 = tree_uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, document_id)
  let value = m_documents_contract__build_document_uri_using_tree.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_documents_contract__build_document_uri_using_tree.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_recent_documents_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildRecentDocumentsUri", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing the recently modified documents of a specific root in a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildRecentDocumentsUri(java.lang.String,%20java.lang.String)>
pub fn DocumentsContract::build_recent_documents_uri(
  authority : String,
  root_id : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_recent_documents_uri.borrow_args(2)
  args.set_string(0, authority)
  args.set_string(1, root_id)
  let value = m_documents_contract__build_recent_documents_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_documents_contract__build_recent_documents_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_root_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildRootUri", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing the given `Root#COLUMN_ROOT_ID` in a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildRootUri(java.lang.String,%20java.lang.String)>
pub fn DocumentsContract::build_root_uri(
  authority : String,
  root_id : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_root_uri.borrow_args(2)
  args.set_string(0, authority)
  args.set_string(1, root_id)
  let value = m_documents_contract__build_root_uri.invoke_static_obj(args)
  args.drop_locals()
  m_documents_contract__build_root_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_roots_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildRootsUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing the roots of a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildRootsUri(java.lang.String)>
pub fn DocumentsContract::build_roots_uri(
  authority : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_roots_uri.borrow_args(1)
  args.set_string(0, authority)
  let value = m_documents_contract__build_roots_uri.invoke_static_obj(args)
  args.drop_locals()
  m_documents_contract__build_roots_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_search_documents_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildSearchDocumentsUri", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing a search for matching documents under a specific root in a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildSearchDocumentsUri(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn DocumentsContract::build_search_documents_uri(
  authority : String,
  root_id : String,
  query : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_search_documents_uri.borrow_args(3)
  args.set_string(0, authority)
  args.set_string(1, root_id)
  args.set_string(2, query)
  let value = m_documents_contract__build_search_documents_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_documents_contract__build_search_documents_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__build_tree_document_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"buildTreeDocumentUri", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build URI representing access to descendant documents of the given `Document#COLUMN_DOCUMENT_ID`.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#buildTreeDocumentUri(java.lang.String,%20java.lang.String)>
pub fn DocumentsContract::build_tree_document_uri(
  authority : String,
  document_id : String,
) -> @AndroidNet.Uri? {
  let args = m_documents_contract__build_tree_document_uri.borrow_args(2)
  args.set_string(0, authority)
  args.set_string(1, document_id)
  let value = m_documents_contract__build_tree_document_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_documents_contract__build_tree_document_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__copy_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"copyDocument", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Copies the given document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#copyDocument(android.content.ContentResolver,%20android.net.Uri,%20android.net.Uri)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidNet.IsUri,
] DocumentsContract::copy_document(
  content : T0,
  source_document_uri : T1,
  target_parent_document_uri : T2,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let args = m_documents_contract__copy_document.borrow_args(3)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = source_document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = target_parent_document_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_contract__copy_document.invoke_static_obj(args)
  m_documents_contract__copy_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__create_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"createDocument", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Create a new document with given MIME type and display name.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#createDocument(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] DocumentsContract::create_document(
  content : T0,
  parent_document_uri : T1,
  mime_type : String,
  display_name : String,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let args = m_documents_contract__create_document.borrow_args(4)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent_document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, mime_type)
  args.set_string(3, display_name)
  let value = m_documents_contract__create_document.invoke_static_obj(args)
  args.drop_locals()
  m_documents_contract__create_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__create_web_link_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"createWebLinkIntent", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/os/Bundle;)Landroid/content/IntentSender;",
  true,
)

///|
/// Creates an intent for obtaining a web link for the specified document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#createWebLinkIntent(android.content.ContentResolver,%20android.net.Uri,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
] DocumentsContract::create_web_link_intent(
  content : T0,
  uri : T1,
  options : T2?,
) -> @AndroidContent.IntentSender? raise @JniRuntime.JniError {
  let args = m_documents_contract__create_web_link_intent.borrow_args(3)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_documents_contract__create_web_link_intent.invoke_static_obj(
    args,
  )
  m_documents_contract__create_web_link_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.IntentSender::from_jobject(obj))
  }
}

///|
let m_documents_contract__delete_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"deleteDocument", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Z",
  true,
)

///|
/// Delete the given document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#deleteDocument(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] DocumentsContract::delete_document(
  content : T0,
  document_uri : T1,
) -> Bool raise @JniRuntime.JniError {
  let args = m_documents_contract__delete_document.borrow_args(2)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_documents_contract__delete_document.invoke_static_bool(args)
  m_documents_contract__delete_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_documents_contract__eject_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"ejectRoot", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)V",
  true,
)

///|
/// Ejects the given root.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#ejectRoot(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] DocumentsContract::eject_root(
  content : T0,
  root_uri : T1,
) -> Unit {
  let args = m_documents_contract__eject_root.borrow_args(2)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = root_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  m_documents_contract__eject_root.invoke_static_void(args)
  m_documents_contract__eject_root.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_documents_contract__find_document_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"findDocumentPath", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/provider/DocumentsContract$Path;",
  true,
)

///|
/// Finds the canonical path from the top of the document tree.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#findDocumentPath(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] DocumentsContract::find_document_path(
  content : T0,
  tree_uri : T1,
) -> DocumentsContract_Path? raise @JniRuntime.JniError {
  let args = m_documents_contract__find_document_path.borrow_args(2)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = tree_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_documents_contract__find_document_path.invoke_static_obj(args)
  m_documents_contract__find_document_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(DocumentsContract_Path::from_jobject(obj))
  }
}

///|
let m_documents_contract__get_document_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"getDocumentId", b"(Landroid/net/Uri;)Ljava/lang/String;",
  true,
)

///|
/// Extract the `Document#COLUMN_DOCUMENT_ID` from the given URI.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#getDocumentId(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsContract::get_document_id(
  document_uri : T,
) -> String? {
  let value = m_documents_contract__get_document_id.invoke_static_string_obj(
    document_uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_documents_contract__get_document_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"getDocumentMetadata", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/os/Bundle;",
  true,
)

///|
/// Returns metadata associated with the document.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#getDocumentMetadata(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] DocumentsContract::get_document_metadata(
  content : T0,
  document_uri : T1,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_documents_contract__get_document_metadata.borrow_args(2)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_documents_contract__get_document_metadata.invoke_static_obj(
    args,
  )
  m_documents_contract__get_document_metadata.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn DocumentsContract::get_document_metadata_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_documents_contract__get_document_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"getDocumentThumbnail", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/graphics/Point;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Return thumbnail representing the document at the given URI.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#getDocumentThumbnail(android.content.ContentResolver,%20android.net.Uri,%20android.graphics.Point,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidGraphics.IsPoint,
  T3 : @AndroidOs.IsCancellationSignal,
] DocumentsContract::get_document_thumbnail(
  content : T0,
  document_uri : T1,
  size : T2,
  signal : T3?,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  let args = m_documents_contract__get_document_thumbnail.borrow_args(4)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = size.as_point().as_jobject()
  args.set_obj(2, held2)
  let held3 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_documents_contract__get_document_thumbnail.invoke_static_obj(
    args,
  )
  m_documents_contract__get_document_thumbnail.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_documents_contract__get_root_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"getRootId", b"(Landroid/net/Uri;)Ljava/lang/String;",
  true,
)

///|
/// Extract the `Root#COLUMN_ROOT_ID` from the given URI.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#getRootId(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsContract::get_root_id(
  root_uri : T,
) -> String? {
  let value = m_documents_contract__get_root_id.invoke_static_string_obj(
    root_uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_documents_contract__get_search_documents_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"getSearchDocumentsQuery", b"(Landroid/net/Uri;)Ljava/lang/String;",
  true,
)

///|
/// Extract the search query from a URI built by `#buildSearchDocumentsUri(String, String, String)`.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#getSearchDocumentsQuery(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsContract::get_search_documents_query(
  search_documents_uri : T,
) -> String? {
  let value = m_documents_contract__get_search_documents_query.invoke_static_string_obj(
    search_documents_uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_documents_contract__get_tree_document_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"getTreeDocumentId", b"(Landroid/net/Uri;)Ljava/lang/String;",
  true,
)

///|
/// Extract the via `Document#COLUMN_DOCUMENT_ID` from the given URI.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#getTreeDocumentId(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsContract::get_tree_document_id(
  document_uri : T,
) -> String? {
  let value = m_documents_contract__get_tree_document_id.invoke_static_string_obj(
    document_uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_documents_contract__is_child_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"isChildDocument", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)Z",
  true,
)

///|
/// Test if a document is descendant (child, grandchild, etc) from the given parent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#isChildDocument(android.content.ContentResolver,%20android.net.Uri,%20android.net.Uri)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidNet.IsUri,
] DocumentsContract::is_child_document(
  content : T0,
  parent_document_uri : T1,
  child_document_uri : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_documents_contract__is_child_document.borrow_args(3)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent_document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = child_document_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_contract__is_child_document.invoke_static_bool(args)
  m_documents_contract__is_child_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn DocumentsContract::is_child_document_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_documents_contract__is_document_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"isDocumentUri", b"(Landroid/content/Context;Landroid/net/Uri;)Z",
  true,
)

///|
/// Test if the given URI represents a `Document` backed by a `DocumentsProvider`.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#isDocumentUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] DocumentsContract::is_document_uri(
  context : T0,
  uri : T1?,
) -> Bool {
  let args = m_documents_contract__is_document_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_documents_contract__is_document_uri.invoke_static_bool(args)
  m_documents_contract__is_document_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_documents_contract__is_root_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"isRootUri", b"(Landroid/content/Context;Landroid/net/Uri;)Z",
  true,
)

///|
/// Test if the given URI represents specific root backed by `DocumentsProvider`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#isRootUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] DocumentsContract::is_root_uri(
  context : T0,
  uri : T1?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_documents_contract__is_root_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_documents_contract__is_root_uri.invoke_static_bool(args)
  m_documents_contract__is_root_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn DocumentsContract::is_root_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_documents_contract__is_roots_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"isRootsUri", b"(Landroid/content/Context;Landroid/net/Uri;)Z",
  true,
)

///|
/// Test if the given URI represents all roots of the authority backed by `DocumentsProvider`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#isRootsUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] DocumentsContract::is_roots_uri(
  context : T0,
  uri : T1?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_documents_contract__is_roots_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_documents_contract__is_roots_uri.invoke_static_bool(args)
  m_documents_contract__is_roots_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn DocumentsContract::is_roots_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_documents_contract__is_tree_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"isTreeUri", b"(Landroid/net/Uri;)Z", true,
)

///|
/// Test if the given URI represents a `Document` tree.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#isTreeUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsContract::is_tree_uri(uri : T) -> Bool {
  let value = m_documents_contract__is_tree_uri.invoke_static_bool_obj(
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_documents_contract__move_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"moveDocument", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Moves the given document under a new parent.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#moveDocument(android.content.ContentResolver,%20android.net.Uri,%20android.net.Uri,%20android.net.Uri)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidNet.IsUri,
  T3 : @AndroidNet.IsUri,
] DocumentsContract::move_document(
  content : T0,
  source_document_uri : T1,
  source_parent_document_uri : T2,
  target_parent_document_uri : T3,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let args = m_documents_contract__move_document.borrow_args(4)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = source_document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = source_parent_document_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let held3 = target_parent_document_uri.as_uri().as_jobject()
  args.set_obj(3, held3)
  let value = m_documents_contract__move_document.invoke_static_obj(args)
  m_documents_contract__move_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_contract__remove_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"removeDocument", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)Z",
  true,
)

///|
/// Removes the given document from a parent directory.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#removeDocument(android.content.ContentResolver,%20android.net.Uri,%20android.net.Uri)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidNet.IsUri,
] DocumentsContract::remove_document(
  content : T0,
  document_uri : T1,
  parent_document_uri : T2,
) -> Bool raise @JniRuntime.JniError {
  let args = m_documents_contract__remove_document.borrow_args(3)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent_document_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_contract__remove_document.invoke_static_bool(args)
  m_documents_contract__remove_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_documents_contract__rename_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract", b"renameDocument", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Change the display name of an existing document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract#renameDocument(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] DocumentsContract::rename_document(
  content : T0,
  document_uri : T1,
  display_name : String,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let args = m_documents_contract__rename_document.borrow_args(3)
  let held0 = content.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, display_name)
  let value = m_documents_contract__rename_document.invoke_static_obj(args)
  args.drop_locals()
  m_documents_contract__rename_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DocumentsContract::cast(
  obj : T,
) -> DocumentsContract? {
  @JniRuntime.cast(obj.as_jobject())
}
