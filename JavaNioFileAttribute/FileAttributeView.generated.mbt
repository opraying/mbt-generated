/// java: java.nio.file.attribute.FileAttributeView
/// shell: name only
pub struct FileAttributeView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FileAttributeView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FileAttributeView with from_jobject(obj) {
  FileAttributeView(obj)
}

pub impl @JniRuntime.JavaObject for FileAttributeView with static_class_name() {
  Some(b"java/nio/file/attribute/FileAttributeView")
}

pub impl Eq for FileAttributeView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FileAttributeView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FileAttributeView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FileAttributeView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FileAttributeView with Eq::{equal, not_equal}

pub extend FileAttributeView with Hash::{hash_combine, hash}

pub extend FileAttributeView with Show::{output, to_string}

pub impl @debug.Debug for FileAttributeView with to_repr(self) {
  @debug.Repr::opaque_("FileAttributeView", @debug.Repr::literal(self.0.to_string()))
}

pub extend FileAttributeView with @debug.Debug::{to_repr}

pub(open) trait IsFileAttributeView {
  as_file_attribute_view(Self) -> FileAttributeView
}

pub impl IsFileAttributeView for FileAttributeView with as_file_attribute_view(self) {
  self
}

pub extend FileAttributeView with IsFileAttributeView::{as_file_attribute_view}

pub impl IsAttributeView for FileAttributeView with as_attribute_view(self) {
  AttributeView::from_jobject(self.0)
}

pub extend FileAttributeView with IsAttributeView::{as_attribute_view}

