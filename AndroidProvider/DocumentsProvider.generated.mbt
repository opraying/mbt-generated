///|
/// Base class for a document provider.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider>
/// java: android.provider.DocumentsProvider
pub struct DocumentsProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DocumentsProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DocumentsProvider with fn from_jobject(obj) {
  DocumentsProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for DocumentsProvider with fn static_class_name() {
  Some(b"android/provider/DocumentsProvider")
}

///|
pub impl Eq for DocumentsProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DocumentsProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DocumentsProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DocumentsProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DocumentsProvider with Eq::{equal, not_equal}

///|
pub extend DocumentsProvider with Hash::{hash_combine, hash}

///|
pub extend DocumentsProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for DocumentsProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DocumentsProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DocumentsProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsDocumentsProvider {
  fn as_documents_provider(Self) -> DocumentsProvider
}

///|
pub impl IsDocumentsProvider for DocumentsProvider with fn as_documents_provider(
  self,
) {
  self
}

///|
pub extend DocumentsProvider with IsDocumentsProvider::{as_documents_provider}

///|
pub impl @AndroidContent.IsComponentCallbacks for DocumentsProvider with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend DocumentsProvider with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for DocumentsProvider with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend DocumentsProvider with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContentProvider for DocumentsProvider with fn as_content_provider(
  self,
) {
  @AndroidContent.ContentProvider::from_jobject(self.0)
}

///|
pub extend DocumentsProvider with @AndroidContent.IsContentProvider::{
  as_content_provider,
}

///|
pub impl @JavaLang.IsObject for DocumentsProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DocumentsProvider with @JavaLang.IsObject::{as_object}

///|
let m_documents_provider__attach_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"attachInfo", b"(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#attachInfo(android.content.Context,%20android.content.pm.ProviderInfo)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentPm.IsProviderInfo] DocumentsProvider::attach_info(
  self : DocumentsProvider,
  context : T0,
  info : T1,
) -> Unit {
  m_documents_provider__attach_info.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    info.as_provider_info().as_jobject(),
  )
}

///|
let m_documents_provider__call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"call", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#call(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DocumentsProvider::call(
  self : DocumentsProvider,
  method_ : String,
  arg : String,
  extras : T,
) -> @AndroidOs.Bundle? {
  let args = m_documents_provider__call.borrow_args(3)
  args.set_string(0, method_)
  args.set_string(1, arg)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__call.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__call.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_documents_provider__canonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"canonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::canonicalize(
  self : DocumentsProvider,
  uri : T,
) -> @AndroidNet.Uri? {
  let value = m_documents_provider__canonicalize.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_provider__copy_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"copyDocument", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Copy the requested document or a document tree.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#copyDocument(java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::copy_document(
  self : DocumentsProvider,
  source_document_id : String,
  target_parent_document_id : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_documents_provider__copy_document.borrow_args(2)
  args.set_string(0, source_document_id)
  args.set_string(1, target_parent_document_id)
  let value = m_documents_provider__copy_document.invoke_string(self.0, args)
  args.drop_locals()
  m_documents_provider__copy_document.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_documents_provider__create_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"createDocument", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Create a new document and return its newly generated `Document#COLUMN_DOCUMENT_ID`.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#createDocument(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::create_document(
  self : DocumentsProvider,
  parent_document_id : String,
  mime_type : String,
  display_name : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_documents_provider__create_document.borrow_args(3)
  args.set_string(0, parent_document_id)
  args.set_string(1, mime_type)
  args.set_string(2, display_name)
  let value = m_documents_provider__create_document.invoke_string(self.0, args)
  args.drop_locals()
  m_documents_provider__create_document.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_documents_provider__create_web_link_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"createWebLinkIntent", b"(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/IntentSender;",
  false,
)

///|
/// Creates an intent sender for a web link, if the document is web linkable.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#createWebLinkIntent(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DocumentsProvider::create_web_link_intent(
  self : DocumentsProvider,
  document_id : String,
  options : T?,
) -> @AndroidContent.IntentSender? raise @JniRuntime.JniError {
  let args = m_documents_provider__create_web_link_intent.borrow_args(2)
  args.set_string(0, document_id)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_documents_provider__create_web_link_intent.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__create_web_link_intent.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.IntentSender::from_jobject(obj))
  }
}

///|
let m_documents_provider__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::delete(
  self : DocumentsProvider,
  uri : T,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Int32 {
  let args = m_documents_provider__delete.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, selection)
  let held2 = selection_args.as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__delete.invoke_i32(self.0, args)
  args.drop_locals()
  m_documents_provider__delete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_documents_provider__delete_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"deleteDocument", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Delete the requested document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#deleteDocument(java.lang.String)>
pub fn DocumentsProvider::delete_document(
  self : DocumentsProvider,
  document_id : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_documents_provider__delete_document.borrow_args(1)
  args.set_string(0, document_id)
  m_documents_provider__delete_document.invoke_void(self.0, args)
  args.drop_locals()
  m_documents_provider__delete_document.release_args()
  @JniRuntime.check_jni()
}

///|
let m_documents_provider__eject_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"ejectRoot", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Ejects the root. Throws `IllegalStateException` if ejection failed.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#ejectRoot(java.lang.String)>
pub fn DocumentsProvider::eject_root(
  self : DocumentsProvider,
  root_id : String,
) -> Unit {
  let args = m_documents_provider__eject_root.borrow_args(1)
  args.set_string(0, root_id)
  m_documents_provider__eject_root.invoke_void(self.0, args)
  args.drop_locals()
  m_documents_provider__eject_root.release_args()
}

///|
let m_documents_provider__find_document_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"findDocumentPath", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/provider/DocumentsContract$Path;",
  false,
)

///|
/// Finds the canonical path for the requested document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#findDocumentPath(java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::find_document_path(
  self : DocumentsProvider,
  parent_document_id : String?,
  child_document_id : String,
) -> DocumentsContract_Path? raise @JniRuntime.JniError {
  let args = m_documents_provider__find_document_path.borrow_args(2)
  args.set_string_opt(0, parent_document_id)
  args.set_string(1, child_document_id)
  let value = m_documents_provider__find_document_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__find_document_path.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(DocumentsContract_Path::from_jobject(obj))
  }
}

///|
let m_documents_provider__get_document_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"getDocumentMetadata", b"(Ljava/lang/String;)Landroid/os/Bundle;",
  false,
)

///|
/// Returns metadata associated with the document.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#getDocumentMetadata(java.lang.String)>
pub fn DocumentsProvider::get_document_metadata(
  self : DocumentsProvider,
  document_id : String,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_documents_provider__get_document_metadata.borrow_args(1)
  args.set_string(0, document_id)
  let value = m_documents_provider__get_document_metadata.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__get_document_metadata.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn DocumentsProvider::get_document_metadata_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_documents_provider__get_document_stream_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"getDocumentStreamTypes", b"(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Return a list of streamable MIME types matching the filter, which can be passed to `#openTypedDocument(String, String, Bundle, CancellationSignal)`.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#getDocumentStreamTypes(java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::get_document_stream_types(
  self : DocumentsProvider,
  document_id : String,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_documents_provider__get_document_stream_types.borrow_args(2)
  args.set_string(0, document_id)
  args.set_string(1, mime_type_filter)
  let value = m_documents_provider__get_document_stream_types.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__get_document_stream_types.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_documents_provider__get_document_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"getDocumentType", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Return concrete MIME type of the requested document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#getDocumentType(java.lang.String)>
pub fn DocumentsProvider::get_document_type(
  self : DocumentsProvider,
  document_id : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_documents_provider__get_document_type.borrow_args(1)
  args.set_string(0, document_id)
  let value = m_documents_provider__get_document_type.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__get_document_type.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_documents_provider__get_stream_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"getStreamTypes", b"(Landroid/net/Uri;Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Called by a client to determine the types of data streams that this content provider support for the given URI.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::get_stream_types(
  self : DocumentsProvider,
  uri : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_documents_provider__get_stream_types.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let value = m_documents_provider__get_stream_types.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__get_stream_types.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_documents_provider__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::get_type(
  self : DocumentsProvider,
  uri : T,
) -> String? {
  let value = m_documents_provider__get_type.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_documents_provider__get_type_anonymous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"getTypeAnonymous", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// An unrestricted version of getType, which does not reveal sensitive information
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#getTypeAnonymous(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::get_type_anonymous(
  self : DocumentsProvider,
  uri : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_documents_provider__get_type_anonymous.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
pub fn DocumentsProvider::get_type_anonymous_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_documents_provider__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] DocumentsProvider::insert(
  self : DocumentsProvider,
  uri : T0,
  values : T1,
) -> @AndroidNet.Uri? {
  let value = m_documents_provider__insert.invoke_obj_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    values.as_content_values().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_documents_provider__is_child_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"isChildDocument", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  false,
)

///|
/// Test if a document is descendant (child, grandchild, etc) from the given parent.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#isChildDocument(java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::is_child_document(
  self : DocumentsProvider,
  parent_document_id : String,
  document_id : String,
) -> Bool {
  let args = m_documents_provider__is_child_document.borrow_args(2)
  args.set_string(0, parent_document_id)
  args.set_string(1, document_id)
  let value = m_documents_provider__is_child_document.invoke_bool(self.0, args)
  args.drop_locals()
  m_documents_provider__is_child_document.release_args()
  value
}

///|
let m_documents_provider__move_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"moveDocument", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Move the requested document or a document tree.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#moveDocument(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::move_document(
  self : DocumentsProvider,
  source_document_id : String,
  source_parent_document_id : String,
  target_parent_document_id : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_documents_provider__move_document.borrow_args(3)
  args.set_string(0, source_document_id)
  args.set_string(1, source_parent_document_id)
  args.set_string(2, target_parent_document_id)
  let value = m_documents_provider__move_document.invoke_string(self.0, args)
  args.drop_locals()
  m_documents_provider__move_document.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_documents_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#DocumentsProvider()>
pub fn DocumentsProvider::new() -> DocumentsProvider {
  let made = m_documents_provider__new.invoke_new_0()
  match made {
    Some(obj) => DocumentsProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DocumentsProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_documents_provider__open_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openAssetFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::open_asset_file(
  self : DocumentsProvider,
  uri : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_asset_file.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_documents_provider__open_asset_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__open_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_asset_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] DocumentsProvider::open_asset_file_cancellation_signal(
  self : DocumentsProvider,
  uri : T0,
  mode : String,
  signal : T2,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_asset_file_cancellation_signal.borrow_args(
    3,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__open_asset_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__open_asset_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openDocument", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Open and return the requested document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openDocument(java.lang.String,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] DocumentsProvider::open_document(
  self : DocumentsProvider,
  document_id : String,
  mode : String,
  signal : T?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_document.borrow_args(3)
  args.set_string(0, document_id)
  args.set_string(1, mode)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_documents_provider__open_document.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__open_document.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_document_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openDocumentThumbnail", b"(Ljava/lang/String;Landroid/graphics/Point;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open and return a thumbnail of the requested document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openDocumentThumbnail(java.lang.String,%20android.graphics.Point,%20android.os.CancellationSignal)>
pub fn[T1 : @AndroidGraphics.IsPoint, T2 : @AndroidOs.IsCancellationSignal] DocumentsProvider::open_document_thumbnail(
  self : DocumentsProvider,
  document_id : String,
  size_hint : T1,
  signal : T2,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_document_thumbnail.borrow_args(3)
  args.set_string(0, document_id)
  let held1 = size_hint.as_point().as_jobject()
  args.set_obj(1, held1)
  let held2 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__open_document_thumbnail.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__open_document_thumbnail.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::open_file(
  self : DocumentsProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_file.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_documents_provider__open_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__open_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] DocumentsProvider::open_file_cancellation_signal(
  self : DocumentsProvider,
  uri : T0,
  mode : String,
  signal : T2,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_file_cancellation_signal.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__open_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__open_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_typed_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] DocumentsProvider::open_typed_asset_file(
  self : DocumentsProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_typed_asset_file.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let held2 = opts.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__open_typed_asset_file.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__open_typed_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_typed_asset_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] DocumentsProvider::open_typed_asset_file_cancellation_signal(
  self : DocumentsProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2,
  signal : T3,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_typed_asset_file_cancellation_signal.borrow_args(
    4,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let held2 = opts.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let held3 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(3, held3)
  let value = m_documents_provider__open_typed_asset_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__open_typed_asset_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__open_typed_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"openTypedDocument", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open and return the document in a format matching the specified MIME type filter.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#openTypedDocument(java.lang.String,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[T2 : @AndroidOs.IsBundle, T3 : @AndroidOs.IsCancellationSignal] DocumentsProvider::open_typed_document(
  self : DocumentsProvider,
  document_id : String,
  mime_type_filter : String,
  opts : T2,
  signal : T3,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_documents_provider__open_typed_document.borrow_args(4)
  args.set_string(0, document_id)
  args.set_string(1, mime_type_filter)
  let held2 = opts.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let held3 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(3, held3)
  let value = m_documents_provider__open_typed_document.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__open_typed_document.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::query(
  self : DocumentsProvider,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
) -> @AndroidDatabase.Cursor? {
  let args = m_documents_provider__query.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, sort_order)
  let value = m_documents_provider__query.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_bundle_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#query(android.net.Uri,%20java.lang.String[],%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] DocumentsProvider::query_bundle_cancellation_signal(
  self : DocumentsProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  query_args : T2,
  cancellation_signal : T3,
) -> @AndroidDatabase.Cursor? {
  let args = m_documents_provider__query_bundle_cancellation_signal.borrow_args(
    4,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  let held2 = query_args.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let held3 = cancellation_signal.as_cancellation_signal().as_jobject()
  args.set_obj(3, held3)
  let value = m_documents_provider__query_bundle_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  m_documents_provider__query_bundle_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// WARNING: Sub-classes should not override this method.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T5 : @AndroidOs.IsCancellationSignal] DocumentsProvider::query_cancellation_signal(
  self : DocumentsProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
  cancellation_signal : T5,
) -> @AndroidDatabase.Cursor? {
  let args = m_documents_provider__query_cancellation_signal.borrow_args(6)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, sort_order)
  let held5 = cancellation_signal.as_cancellation_signal().as_jobject()
  args.set_obj(5, held5)
  let value = m_documents_provider__query_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__query_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_child_documents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"queryChildDocuments", b"(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Return the children documents contained in the requested directory.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#queryChildDocuments(java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn DocumentsProvider::query_child_documents(
  self : DocumentsProvider,
  parent_document_id : String,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  let args = m_documents_provider__query_child_documents.borrow_args(3)
  args.set_string(0, parent_document_id)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, sort_order)
  let value = m_documents_provider__query_child_documents.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__query_child_documents.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_child_documents_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"queryChildDocuments", b"(Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;)Landroid/database/Cursor;",
  false,
)

///|
/// Override this method to return the children documents contained in the requested directory.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#queryChildDocuments(java.lang.String,%20java.lang.String[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DocumentsProvider::query_child_documents_bundle(
  self : DocumentsProvider,
  parent_document_id : String,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T?,
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  let args = m_documents_provider__query_child_documents_bundle.borrow_args(3)
  args.set_string(0, parent_document_id)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match query_args {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_documents_provider__query_child_documents_bundle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__query_child_documents_bundle.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"queryDocument", b"(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Return metadata for the single requested document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#queryDocument(java.lang.String,%20java.lang.String[])>
pub fn DocumentsProvider::query_document(
  self : DocumentsProvider,
  document_id : String,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  let args = m_documents_provider__query_document.borrow_args(2)
  args.set_string(0, document_id)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  let value = m_documents_provider__query_document.invoke_obj(self.0, args)
  args.drop_locals()
  m_documents_provider__query_document.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_recent_documents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"queryRecentDocuments", b"(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Return recently modified documents under the requested root.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#queryRecentDocuments(java.lang.String,%20java.lang.String[])>
pub fn DocumentsProvider::query_recent_documents(
  self : DocumentsProvider,
  root_id : String,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  let args = m_documents_provider__query_recent_documents.borrow_args(2)
  args.set_string(0, root_id)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  let value = m_documents_provider__query_recent_documents.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__query_recent_documents.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_recent_documents_bundle_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"queryRecentDocuments", b"(Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Return recently modified documents under the requested root.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#queryRecentDocuments(java.lang.String,%20java.lang.String[],%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[T2 : @AndroidOs.IsBundle, T3 : @AndroidOs.IsCancellationSignal] DocumentsProvider::query_recent_documents_bundle_cancellation_signal(
  self : DocumentsProvider,
  root_id : String,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T2?,
  signal : T3?,
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_documents_provider__query_recent_documents_bundle_cancellation_signal.borrow_args(
    4,
  )
  args.set_string(0, root_id)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match query_args {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_documents_provider__query_recent_documents_bundle_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__query_recent_documents_bundle_cancellation_signal.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn DocumentsProvider::query_recent_documents_bundle_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_documents_provider__query_roots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"queryRoots", b"([Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Return all roots currently provided.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#queryRoots(java.lang.String[])>
pub fn DocumentsProvider::query_roots(
  self : DocumentsProvider,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  let value = m_documents_provider__query_roots.invoke_obj_obj(
    self.0,
    projection.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_search_documents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"querySearchDocuments", b"(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Return documents that match the given query under the requested root.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#querySearchDocuments(java.lang.String,%20java.lang.String,%20java.lang.String[])>
pub fn DocumentsProvider::query_search_documents(
  self : DocumentsProvider,
  root_id : String,
  query : String,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  let args = m_documents_provider__query_search_documents.borrow_args(3)
  args.set_string(0, root_id)
  args.set_string(1, query)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__query_search_documents.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__query_search_documents.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_documents_provider__query_search_documents_array_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"querySearchDocuments", b"(Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;)Landroid/database/Cursor;",
  false,
)

///|
/// Return documents that match the given query under the requested root.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#querySearchDocuments(java.lang.String,%20java.lang.String[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DocumentsProvider::query_search_documents_array_string_bundle(
  self : DocumentsProvider,
  root_id : String,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T,
) -> @AndroidDatabase.Cursor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_documents_provider__query_search_documents_array_string_bundle.borrow_args(
    3,
  )
  args.set_string(0, root_id)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = query_args.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_documents_provider__query_search_documents_array_string_bundle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_documents_provider__query_search_documents_array_string_bundle.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn DocumentsProvider::query_search_documents_array_string_bundle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_documents_provider__remove_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"removeDocument", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Removes the requested document or a document tree.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#removeDocument(java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::remove_document(
  self : DocumentsProvider,
  document_id : String,
  parent_document_id : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_documents_provider__remove_document.borrow_args(2)
  args.set_string(0, document_id)
  args.set_string(1, parent_document_id)
  m_documents_provider__remove_document.invoke_void(self.0, args)
  args.drop_locals()
  m_documents_provider__remove_document.release_args()
  @JniRuntime.check_jni()
}

///|
let m_documents_provider__rename_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"renameDocument", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Rename an existing document.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#renameDocument(java.lang.String,%20java.lang.String)>
pub fn DocumentsProvider::rename_document(
  self : DocumentsProvider,
  document_id : String,
  display_name : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_documents_provider__rename_document.borrow_args(2)
  args.set_string(0, document_id)
  args.set_string(1, display_name)
  let value = m_documents_provider__rename_document.invoke_string(self.0, args)
  args.drop_locals()
  m_documents_provider__rename_document.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_documents_provider__revoke_document_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"revokeDocumentPermission", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Revoke any active permission grants for the given `Document#COLUMN_DOCUMENT_ID`, usually called when a document becomes invalid.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#revokeDocumentPermission(java.lang.String)>
pub fn DocumentsProvider::revoke_document_permission(
  self : DocumentsProvider,
  document_id : String,
) -> Unit {
  let args = m_documents_provider__revoke_document_permission.borrow_args(1)
  args.set_string(0, document_id)
  m_documents_provider__revoke_document_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_documents_provider__revoke_document_permission.release_args()
}

///|
let m_documents_provider__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsProvider", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsProvider#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] DocumentsProvider::update(
  self : DocumentsProvider,
  uri : T0,
  values : T1,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Int32 {
  let args = m_documents_provider__update.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  let value = m_documents_provider__update.invoke_i32(self.0, args)
  args.drop_locals()
  m_documents_provider__update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DocumentsProvider::cast(
  obj : T,
) -> DocumentsProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieves the Context this provider is running in.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getContext()>
pub fn DocumentsProvider::context(
  self : DocumentsProvider,
) -> @AndroidContent.Context? {
  self.as_content_provider().context()
}

///|
/// Retrieves a Non-Nullable Context this provider is running in, this is intended to be called after `#onCreate`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#requireContext()>
pub fn DocumentsProvider::require_context(
  self : DocumentsProvider,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_content_provider().require_context()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackage()>
pub fn DocumentsProvider::calling_package(self : DocumentsProvider) -> String? {
  self.as_content_provider().calling_package()
}

///|
/// Gets the attribution source of the calling app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionSource()>
pub fn DocumentsProvider::calling_attribution_source(
  self : DocumentsProvider,
) -> @AndroidContent.AttributionSource? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_source()
}

///|
/// Return the attribution tag of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionTag()>
pub fn DocumentsProvider::calling_attribution_tag(
  self : DocumentsProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_tag()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackageUnchecked()>
pub fn DocumentsProvider::calling_package_unchecked(
  self : DocumentsProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_package_unchecked()
}

///|
/// Called whenever the value of `#getCallingPackage()` changes, giving the provider an opportunity to invalidate any security related caching it may be performing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCallingPackageChanged()>
pub fn DocumentsProvider::on_calling_package_changed(
  self : DocumentsProvider,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().on_calling_package_changed()
}

///|
/// Reset the identity of the incoming IPC on the current thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#clearCallingIdentity()>
pub fn DocumentsProvider::clear_calling_identity(
  self : DocumentsProvider,
) -> @AndroidContent.ContentProvider_CallingIdentity raise @JniRuntime.JniError {
  self.as_content_provider().clear_calling_identity()
}

///|
/// Restore the identity of the incoming IPC on the current thread back to a previously identity that was returned by `#clearCallingIdentity`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#restoreCallingIdentity(android.content.ContentProvider.CallingIdentity)>
pub fn[T : @AndroidContent.IsContentProvider_CallingIdentity] DocumentsProvider::restore_calling_identity(
  self : DocumentsProvider,
  identity : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().restore_calling_identity(identity)
}

///|
/// Change the permission required to read data from the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setReadPermission(java.lang.String)>
pub fn DocumentsProvider::set_read_permission(
  self : DocumentsProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_read_permission(permission)
}

///|
/// Return the name of the permission required for read-only access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getReadPermission()>
pub fn DocumentsProvider::read_permission(self : DocumentsProvider) -> String? {
  self.as_content_provider().read_permission()
}

///|
/// Change the permission required to read and write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setWritePermission(java.lang.String)>
pub fn DocumentsProvider::set_write_permission(
  self : DocumentsProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_write_permission(permission)
}

///|
/// Return the name of the permission required for read/write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getWritePermission()>
pub fn DocumentsProvider::write_permission(self : DocumentsProvider) -> String? {
  self.as_content_provider().write_permission()
}

///|
/// Implement this to initialize your content provider on startup.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCreate()>
pub fn DocumentsProvider::on_create(self : DocumentsProvider) -> Bool {
  self.as_content_provider().on_create()
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] DocumentsProvider::on_configuration_changed(
  self : DocumentsProvider,
  new_config : T,
) -> Unit {
  self.as_content_provider().on_configuration_changed(new_config)
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onLowMemory()>
pub fn DocumentsProvider::on_low_memory(self : DocumentsProvider) -> Unit {
  self.as_content_provider().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onTrimMemory(int)>
pub fn DocumentsProvider::on_trim_memory(
  self : DocumentsProvider,
  level : Int32,
) -> Unit {
  self.as_content_provider().on_trim_memory(level)
}

///|
/// Remove canonicalization from canonical URIs previously returned by `#canonicalize`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::uncanonicalize(
  self : DocumentsProvider,
  url : T,
) -> @AndroidNet.Uri? {
  self.as_content_provider().uncanonicalize(url)
}

///|
/// Implement this to support refresh of content identified by `uri`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#refresh(android.net.Uri,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsCancellationSignal,
] DocumentsProvider::refresh(
  self : DocumentsProvider,
  uri : T0,
  extras : T1?,
  cancellation_signal : T2?,
) -> Bool {
  self.as_content_provider().refresh(uri, extras, cancellation_signal)
}

///|
/// Implement this to handle requests to insert a new row.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#insert(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidContent.IsContentValues,
  T2 : @AndroidOs.IsBundle,
] DocumentsProvider::insert_bundle(
  self : DocumentsProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  self.as_content_provider().insert_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to insert a set of new rows, or the default implementation will iterate over the values and call `#insert` on each of them.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::bulk_insert(
  self : DocumentsProvider,
  uri : T,
  values : @JniRuntime.JObjectArray[@AndroidContent.ContentValues],
) -> Int32 {
  self.as_content_provider().bulk_insert(uri, values)
}

///|
/// Implement this to handle requests to delete one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] DocumentsProvider::delete_bundle(
  self : DocumentsProvider,
  uri : T0,
  extras : T1?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().delete_bundle(uri, extras)
}

///|
/// Implement this to handle requests to update one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#update(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidContent.IsContentValues,
  T2 : @AndroidOs.IsBundle,
] DocumentsProvider::update_bundle(
  self : DocumentsProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().update_bundle(uri, values, extras)
}

///|
/// Convenience for subclasses that wish to implement `#openFile` by looking up a column named "_data" at the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFileHelper(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DocumentsProvider::open_file_helper(
  self : DocumentsProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  self.as_content_provider().open_file_helper(uri, mode)
}

///|
/// A helper function for implementing `#openTypedAssetFile`, for creating a data pipe and background thread allowing you to stream generated data back to the client.
/// signature: <T:Ljava/lang/Object;>(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;TT;Landroid/content/ContentProvider$PipeDataWriter<TT;>;)Landroid/os/ParcelFileDescriptor;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openPipeHelper(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20java.lang.Object,%20android.content.ContentProvider.PipeDataWriter)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T4 : @AndroidContent.IsContentProvider_PipeDataWriter,
] DocumentsProvider::open_pipe_helper(
  self : DocumentsProvider,
  uri : T0,
  mime_type : String,
  opts : T2?,
  args_ : T?,
  func : T4,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  self.as_content_provider().open_pipe_helper(uri, mime_type, opts, args_, func)
}

///|
/// Returns true if this instance is a temporary content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#isTemporary()>
pub fn DocumentsProvider::is_temporary(self : DocumentsProvider) -> Bool {
  self.as_content_provider().is_temporary()
}

///|
/// Override this to handle requests to perform a batch of operations, or the default implementation will iterate over the operations and call `ContentProviderOperation#apply` on each of
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] DocumentsProvider::apply_batch_string_array_list(
  self : DocumentsProvider,
  authority : String,
  operations : T,
) -> @JniRuntime.JObjectArray[@AndroidContent.ContentProviderResult] raise @JniRuntime.JniError {
  self
  .as_content_provider()
  .apply_batch_string_array_list(authority, operations)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] DocumentsProvider::apply_batch(
  self : DocumentsProvider,
  operations : T,
) -> @JniRuntime.JObjectArray[@AndroidContent.ContentProviderResult] raise @JniRuntime.JniError {
  self.as_content_provider().apply_batch(operations)
}

///|
/// Call a provider-defined method.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DocumentsProvider::call_string_bundle(
  self : DocumentsProvider,
  authority : String,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  self.as_content_provider().call_string_bundle(authority, method_, arg, extras)
}

///|
/// Implement this to shut down the ContentProvider instance.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#shutdown()>
pub fn DocumentsProvider::shutdown(self : DocumentsProvider) -> Unit {
  self.as_content_provider().shutdown()
}

///|
/// Print the Provider's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] DocumentsProvider::dump(
  self : DocumentsProvider,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_content_provider().dump(fd, writer, args_)
}
