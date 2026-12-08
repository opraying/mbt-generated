///|
/// Representation of a document backed by either a `android.provider.DocumentsProvider` or a raw file on disk.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile>
/// java: androidx.documentfile.provider.DocumentFile
pub struct DocumentFile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DocumentFile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DocumentFile with fn from_jobject(obj) {
  DocumentFile(obj)
}

///|
pub impl @JniRuntime.JavaObject for DocumentFile with fn static_class_name() {
  Some(b"androidx/documentfile/provider/DocumentFile")
}

///|
pub impl Eq for DocumentFile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DocumentFile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DocumentFile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DocumentFile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DocumentFile with Eq::{equal, not_equal}

///|
pub extend DocumentFile with Hash::{hash_combine, hash}

///|
pub extend DocumentFile with Show::{output, to_string}

///|
pub impl @debug.Debug for DocumentFile with fn to_repr(self) {
  @debug.Repr::opaque_("DocumentFile", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DocumentFile with @debug.Debug::{to_repr}

///|
pub(open) trait IsDocumentFile {
  fn as_document_file(Self) -> DocumentFile
}

///|
pub impl IsDocumentFile for DocumentFile with fn as_document_file(self) {
  self
}

///|
pub extend DocumentFile with IsDocumentFile::{as_document_file}

///|
pub impl @JavaLang.IsObject for DocumentFile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DocumentFile with @JavaLang.IsObject::{as_object}

///|
let m_document_file__can_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"canRead", b"()Z", false,
)

///|
/// Indicates whether the current context is allowed to read from this file.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#canRead()>
pub fn DocumentFile::can_read(self : DocumentFile) -> Bool {
  let value = m_document_file__can_read.invoke_bool_0(self.0)
  value
}

///|
let m_document_file__can_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"canWrite", b"()Z", false,
)

///|
/// Indicates whether the current context is allowed to write to this file.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#canWrite()>
pub fn DocumentFile::can_write(self : DocumentFile) -> Bool {
  let value = m_document_file__can_write.invoke_bool_0(self.0)
  value
}

///|
let m_document_file__create_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"createDirectory", b"(Ljava/lang/String;)Landroidx/documentfile/provider/DocumentFile;",
  false,
)

///|
/// Create a new directory as a direct child of this directory.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#createDirectory(java.lang.String)>
pub fn DocumentFile::create_directory(
  self : DocumentFile,
  display_name : String,
) -> DocumentFile? {
  let args = m_document_file__create_directory.borrow_args(1)
  args.set_string(0, display_name)
  let value = m_document_file__create_directory.invoke_obj(self.0, args)
  args.drop_locals()
  m_document_file__create_directory.release_args()
  match value {
    None => None
    Some(obj) => Some(DocumentFile::from_jobject(obj))
  }
}

///|
let m_document_file__create_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"createFile", b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/documentfile/provider/DocumentFile;",
  false,
)

///|
/// Create a new document as a direct child of this directory.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#createFile(java.lang.String,%20java.lang.String)>
pub fn DocumentFile::create_file(
  self : DocumentFile,
  mime_type : String,
  display_name : String,
) -> DocumentFile? {
  let args = m_document_file__create_file.borrow_args(2)
  args.set_string(0, mime_type)
  args.set_string(1, display_name)
  let value = m_document_file__create_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_document_file__create_file.release_args()
  match value {
    None => None
    Some(obj) => Some(DocumentFile::from_jobject(obj))
  }
}

///|
let m_document_file__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"delete", b"()Z", false,
)

///|
/// Deletes this file.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#delete()>
pub fn DocumentFile::delete(self : DocumentFile) -> Bool {
  let value = m_document_file__delete.invoke_bool_0(self.0)
  value
}

///|
let m_document_file__exists : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"exists", b"()Z", false,
)

///|
/// Returns a boolean indicating whether this file can be found.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#exists()>
pub fn DocumentFile::exists(self : DocumentFile) -> Bool {
  let value = m_document_file__exists.invoke_bool_0(self.0)
  value
}

///|
let m_document_file__find_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"findFile", b"(Ljava/lang/String;)Landroidx/documentfile/provider/DocumentFile;",
  false,
)

///|
/// Search through `#listFiles()` for the first document matching the given display name.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#findFile(java.lang.String)>
pub fn DocumentFile::find_file(
  self : DocumentFile,
  display_name : String,
) -> DocumentFile? {
  let args = m_document_file__find_file.borrow_args(1)
  args.set_string(0, display_name)
  let value = m_document_file__find_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_document_file__find_file.release_args()
  match value {
    None => None
    Some(obj) => Some(DocumentFile::from_jobject(obj))
  }
}

///|
let m_document_file__from_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"fromFile", b"(Ljava/io/File;)Landroidx/documentfile/provider/DocumentFile;",
  true,
)

///|
/// Create a `DocumentFile` representing the filesystem tree rooted at the given `File`.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#fromFile(java.io.File)>
pub fn[T : @JavaIo.IsFile] DocumentFile::from_file(file : T) -> DocumentFile {
  let value = m_document_file__from_file.invoke_static_obj_obj(
    file.as_file().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DocumentFile::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DocumentFile::from_jobject(obj)
  }
}

///|
let m_document_file__from_single_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"fromSingleUri", b"(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;",
  true,
)

///|
/// Create a `DocumentFile` representing the single document at the given `Uri`.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#fromSingleUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] DocumentFile::from_single_uri(
  context : T0,
  single_uri : T1,
) -> DocumentFile? {
  let args = m_document_file__from_single_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = single_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_document_file__from_single_uri.invoke_static_obj(args)
  m_document_file__from_single_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DocumentFile::from_jobject(obj))
  }
}

///|
let m_document_file__from_tree_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"fromTreeUri", b"(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;",
  true,
)

///|
/// Create a `DocumentFile` representing the document tree rooted at the given `Uri`.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#fromTreeUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] DocumentFile::from_tree_uri(
  context : T0,
  tree_uri : T1,
) -> DocumentFile? {
  let args = m_document_file__from_tree_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = tree_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_document_file__from_tree_uri.invoke_static_obj(args)
  m_document_file__from_tree_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DocumentFile::from_jobject(obj))
  }
}

///|
let m_document_file__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"getType", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the MIME type of this document.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#getType()>
pub fn DocumentFile::get_type(self : DocumentFile) -> String? {
  let value = m_document_file__get_type.invoke_string_0(self.0)
  value
}

///|
let m_document_file__is_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"isDirectory", b"()Z", false,
)

///|
/// Indicates if this file represents a directory.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#isDirectory()>
pub fn DocumentFile::is_directory(self : DocumentFile) -> Bool {
  let value = m_document_file__is_directory.invoke_bool_0(self.0)
  value
}

///|
let m_document_file__is_document_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"isDocumentUri", b"(Landroid/content/Context;Landroid/net/Uri;)Z",
  true,
)

///|
/// Test if given Uri is backed by a `android.provider.DocumentsProvider`.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#isDocumentUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] DocumentFile::is_document_uri(
  context : T0,
  uri : T1?,
) -> Bool {
  let args = m_document_file__is_document_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_document_file__is_document_uri.invoke_static_bool(args)
  m_document_file__is_document_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_document_file__is_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"isFile", b"()Z", false,
)

///|
/// Indicates if this file represents a file.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#isFile()>
pub fn DocumentFile::is_file(self : DocumentFile) -> Bool {
  let value = m_document_file__is_file.invoke_bool_0(self.0)
  value
}

///|
let m_document_file__is_virtual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"isVirtual", b"()Z", false,
)

///|
/// Indicates if this file represents a virtual document.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#isVirtual()>
pub fn DocumentFile::is_virtual(self : DocumentFile) -> Bool {
  let value = m_document_file__is_virtual.invoke_bool_0(self.0)
  value
}

///|
let m_document_file__last_modified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"lastModified", b"()J", false,
)

///|
/// Returns the time when this file was last modified, measured in milliseconds since January 1st, 1970, midnight.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#lastModified()>
pub fn DocumentFile::last_modified(self : DocumentFile) -> Int64 {
  let value = m_document_file__last_modified.invoke_i64_0(self.0)
  value
}

///|
let m_document_file__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"length", b"()J", false,
)

///|
/// Returns the length of this file in bytes.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#length()>
pub fn DocumentFile::length(self : DocumentFile) -> Int64 {
  let value = m_document_file__length.invoke_i64_0(self.0)
  value
}

///|
let m_document_file__list_files : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"listFiles", b"()[Landroidx/documentfile/provider/DocumentFile;",
  false,
)

///|
/// Returns an array of files contained in the directory represented by this file.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#listFiles()>
pub fn DocumentFile::list_files(
  self : DocumentFile,
) -> @JniRuntime.JObjectArray[DocumentFile] {
  let value = m_document_file__list_files.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_document_file__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the display name of this document.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#getName()>
pub fn DocumentFile::name(self : DocumentFile) -> String? {
  let value = m_document_file__name.invoke_string_0(self.0)
  value
}

///|
let m_document_file__parent_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"getParentFile", b"()Landroidx/documentfile/provider/DocumentFile;",
  false,
)

///|
/// Return the parent file of this document.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#getParentFile()>
pub fn DocumentFile::parent_file(self : DocumentFile) -> DocumentFile? {
  let value = m_document_file__parent_file.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DocumentFile::from_jobject(obj))
  }
}

///|
let m_document_file__rename_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"renameTo", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Renames this file to `displayName`.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#renameTo(java.lang.String)>
pub fn DocumentFile::rename_to(
  self : DocumentFile,
  display_name : String,
) -> Bool {
  let args = m_document_file__rename_to.borrow_args(1)
  args.set_string(0, display_name)
  let value = m_document_file__rename_to.invoke_bool(self.0, args)
  args.drop_locals()
  m_document_file__rename_to.release_args()
  value
}

///|
let m_document_file__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/documentfile/provider/DocumentFile", b"getUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Return a Uri for the underlying document represented by this file.
/// Docs: <https://developer.android.com/reference/androidx/documentfile/provider/DocumentFile#getUri()>
pub fn DocumentFile::uri(self : DocumentFile) -> @AndroidNet.Uri {
  let value = m_document_file__uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DocumentFile::cast(obj : T) -> DocumentFile? {
  @JniRuntime.cast(obj.as_jobject())
}
