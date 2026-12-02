/// Constants related to a document, including `Cursor` column names and flags.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document>
/// java: android.provider.DocumentsContract$Document
pub struct DocumentsContract_Document(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DocumentsContract_Document with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DocumentsContract_Document with from_jobject(obj) {
  DocumentsContract_Document(obj)
}

pub impl @JniRuntime.JavaObject for DocumentsContract_Document with static_class_name() {
  Some(b"android/provider/DocumentsContract$Document")
}

pub impl Eq for DocumentsContract_Document with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DocumentsContract_Document with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DocumentsContract_Document with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DocumentsContract_Document with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DocumentsContract_Document with Eq::{equal, not_equal}

pub extend DocumentsContract_Document with Hash::{hash_combine, hash}

pub extend DocumentsContract_Document with Show::{output, to_string}

pub impl @debug.Debug for DocumentsContract_Document with to_repr(self) {
  @debug.Repr::opaque_("DocumentsContract_Document", @debug.Repr::literal(self.0.to_string()))
}

pub extend DocumentsContract_Document with @debug.Debug::{to_repr}

pub(open) trait IsDocumentsContract_Document {
  as_documents_contract_document(Self) -> DocumentsContract_Document
}

pub impl IsDocumentsContract_Document for DocumentsContract_Document with as_documents_contract_document(self) {
  self
}

pub extend DocumentsContract_Document with IsDocumentsContract_Document::{as_documents_contract_document}

pub impl @JavaLang.IsObject for DocumentsContract_Document with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DocumentsContract_Document with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_DISPLAY_NAME>
pub const DocumentsContract_Document_COLUMN_DISPLAY_NAME : String = "_display_name"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_DOCUMENT_ID>
pub const DocumentsContract_Document_COLUMN_DOCUMENT_ID : String = "document_id"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_FLAGS>
pub const DocumentsContract_Document_COLUMN_FLAGS : String = "flags"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_ICON>
pub const DocumentsContract_Document_COLUMN_ICON : String = "icon"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_LAST_MODIFIED>
pub const DocumentsContract_Document_COLUMN_LAST_MODIFIED : String = "last_modified"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_MIME_TYPE>
pub const DocumentsContract_Document_COLUMN_MIME_TYPE : String = "mime_type"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_SIZE>
pub const DocumentsContract_Document_COLUMN_SIZE : String = "_size"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#COLUMN_SUMMARY>
pub const DocumentsContract_Document_COLUMN_SUMMARY : String = "summary"

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_DIR_BLOCKS_OPEN_DOCUMENT_TREE>
pub const DocumentsContract_Document_FLAG_DIR_BLOCKS_OPEN_DOCUMENT_TREE : Int = 32768

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_DIR_PREFERS_GRID>
pub const DocumentsContract_Document_FLAG_DIR_PREFERS_GRID : Int = 16

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_DIR_PREFERS_LAST_MODIFIED>
pub const DocumentsContract_Document_FLAG_DIR_PREFERS_LAST_MODIFIED : Int = 32

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_DIR_SUPPORTS_CREATE>
pub const DocumentsContract_Document_FLAG_DIR_SUPPORTS_CREATE : Int = 8

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_PARTIAL>
pub const DocumentsContract_Document_FLAG_PARTIAL : Int = 8192

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_COPY>
pub const DocumentsContract_Document_FLAG_SUPPORTS_COPY : Int = 128

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_DELETE>
pub const DocumentsContract_Document_FLAG_SUPPORTS_DELETE : Int = 4

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_METADATA>
pub const DocumentsContract_Document_FLAG_SUPPORTS_METADATA : Int = 16384

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_MOVE>
pub const DocumentsContract_Document_FLAG_SUPPORTS_MOVE : Int = 256

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_REMOVE>
pub const DocumentsContract_Document_FLAG_SUPPORTS_REMOVE : Int = 1024

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_RENAME>
pub const DocumentsContract_Document_FLAG_SUPPORTS_RENAME : Int = 64

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_SETTINGS>
pub const DocumentsContract_Document_FLAG_SUPPORTS_SETTINGS : Int = 2048

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_THUMBNAIL>
pub const DocumentsContract_Document_FLAG_SUPPORTS_THUMBNAIL : Int = 1

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_SUPPORTS_WRITE>
pub const DocumentsContract_Document_FLAG_SUPPORTS_WRITE : Int = 2

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_VIRTUAL_DOCUMENT>
pub const DocumentsContract_Document_FLAG_VIRTUAL_DOCUMENT : Int = 512

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#FLAG_WEB_LINKABLE>
pub const DocumentsContract_Document_FLAG_WEB_LINKABLE : Int = 4096

/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Document#MIME_TYPE_DIR>
pub const DocumentsContract_Document_MIME_TYPE_DIR : String = "vnd.android.document/directory"

pub fn[T : @JniRuntime.JavaObject] DocumentsContract_Document::cast(obj : T) -> DocumentsContract_Document? {
  @JniRuntime.cast(obj.as_jobject())
}

