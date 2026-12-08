///|
/// Constants related to a root of documents, including `Cursor` column names and flags.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root>
/// java: android.provider.DocumentsContract$Root
pub struct DocumentsContract_Root(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DocumentsContract_Root with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DocumentsContract_Root with fn from_jobject(
  obj,
) {
  DocumentsContract_Root(obj)
}

///|
pub impl @JniRuntime.JavaObject for DocumentsContract_Root with fn static_class_name() {
  Some(b"android/provider/DocumentsContract$Root")
}

///|
pub impl Eq for DocumentsContract_Root with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DocumentsContract_Root with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DocumentsContract_Root with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DocumentsContract_Root with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DocumentsContract_Root with Eq::{equal, not_equal}

///|
pub extend DocumentsContract_Root with Hash::{hash_combine, hash}

///|
pub extend DocumentsContract_Root with Show::{output, to_string}

///|
pub impl @debug.Debug for DocumentsContract_Root with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DocumentsContract_Root",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DocumentsContract_Root with @debug.Debug::{to_repr}

///|
pub(open) trait IsDocumentsContract_Root {
  fn as_documents_contract_root(Self) -> DocumentsContract_Root
}

///|
pub impl IsDocumentsContract_Root for DocumentsContract_Root with fn as_documents_contract_root(
  self,
) {
  self
}

///|
pub extend DocumentsContract_Root with IsDocumentsContract_Root::{
  as_documents_contract_root,
}

///|
pub impl @JavaLang.IsObject for DocumentsContract_Root with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DocumentsContract_Root with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_AVAILABLE_BYTES>
pub const DocumentsContract_Root_COLUMN_AVAILABLE_BYTES : String = "available_bytes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_CAPACITY_BYTES>
pub const DocumentsContract_Root_COLUMN_CAPACITY_BYTES : String = "capacity_bytes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_DOCUMENT_ID>
pub const DocumentsContract_Root_COLUMN_DOCUMENT_ID : String = "document_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_FLAGS>
pub const DocumentsContract_Root_COLUMN_FLAGS : String = "flags"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_ICON>
pub const DocumentsContract_Root_COLUMN_ICON : String = "icon"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_MIME_TYPES>
pub const DocumentsContract_Root_COLUMN_MIME_TYPES : String = "mime_types"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_QUERY_ARGS>
pub const DocumentsContract_Root_COLUMN_QUERY_ARGS : String = "query_args"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_ROOT_ID>
pub const DocumentsContract_Root_COLUMN_ROOT_ID : String = "root_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_SUMMARY>
pub const DocumentsContract_Root_COLUMN_SUMMARY : String = "summary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#COLUMN_TITLE>
pub const DocumentsContract_Root_COLUMN_TITLE : String = "title"

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#FLAG_EMPTY>
pub const DocumentsContract_Root_FLAG_EMPTY : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#FLAG_LOCAL_ONLY>
pub const DocumentsContract_Root_FLAG_LOCAL_ONLY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#FLAG_SUPPORTS_CREATE>
pub const DocumentsContract_Root_FLAG_SUPPORTS_CREATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#FLAG_SUPPORTS_EJECT>
pub const DocumentsContract_Root_FLAG_SUPPORTS_EJECT : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#FLAG_SUPPORTS_IS_CHILD>
pub const DocumentsContract_Root_FLAG_SUPPORTS_IS_CHILD : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#FLAG_SUPPORTS_RECENTS>
pub const DocumentsContract_Root_FLAG_SUPPORTS_RECENTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#FLAG_SUPPORTS_SEARCH>
pub const DocumentsContract_Root_FLAG_SUPPORTS_SEARCH : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Root#MIME_TYPE_ITEM>
pub const DocumentsContract_Root_MIME_TYPE_ITEM : String = "vnd.android.document/root"

///|
pub fn[T : @JniRuntime.JavaObject] DocumentsContract_Root::cast(
  obj : T,
) -> DocumentsContract_Root? {
  @JniRuntime.cast(obj.as_jobject())
}
