///|
/// java: java.nio.file.attribute.FileStoreAttributeView
/// shell: name only
pub struct FileStoreAttributeView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileStoreAttributeView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileStoreAttributeView with fn from_jobject(
  obj,
) {
  FileStoreAttributeView(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileStoreAttributeView with fn static_class_name() {
  Some(b"java/nio/file/attribute/FileStoreAttributeView")
}

///|
pub impl Eq for FileStoreAttributeView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileStoreAttributeView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileStoreAttributeView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileStoreAttributeView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileStoreAttributeView with Eq::{equal, not_equal}

///|
pub extend FileStoreAttributeView with Hash::{hash_combine, hash}

///|
pub extend FileStoreAttributeView with Show::{output, to_string}

///|
pub impl @debug.Debug for FileStoreAttributeView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileStoreAttributeView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileStoreAttributeView with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileStoreAttributeView {
  fn as_file_store_attribute_view(Self) -> FileStoreAttributeView
}

///|
pub impl IsFileStoreAttributeView for FileStoreAttributeView with fn as_file_store_attribute_view(
  self,
) {
  self
}

///|
pub extend FileStoreAttributeView with IsFileStoreAttributeView::{
  as_file_store_attribute_view,
}

///|
pub impl IsAttributeView for FileStoreAttributeView with fn as_attribute_view(
  self,
) {
  AttributeView::from_jobject(self.0)
}

///|
pub extend FileStoreAttributeView with IsAttributeView::{as_attribute_view}
