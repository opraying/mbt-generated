/// java: java.nio.file.attribute.AttributeView
/// shell: name only
pub struct AttributeView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AttributeView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AttributeView with from_jobject(obj) {
  AttributeView(obj)
}

pub impl @JniRuntime.JavaObject for AttributeView with static_class_name() {
  Some(b"java/nio/file/attribute/AttributeView")
}

pub impl Eq for AttributeView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AttributeView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AttributeView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AttributeView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AttributeView with Eq::{equal, not_equal}

pub extend AttributeView with Hash::{hash_combine, hash}

pub extend AttributeView with Show::{output, to_string}

pub impl @debug.Debug for AttributeView with to_repr(self) {
  @debug.Repr::opaque_("AttributeView", @debug.Repr::literal(self.0.to_string()))
}

pub extend AttributeView with @debug.Debug::{to_repr}

pub(open) trait IsAttributeView {
  as_attribute_view(Self) -> AttributeView
}

pub impl IsAttributeView for AttributeView with as_attribute_view(self) {
  self
}

pub extend AttributeView with IsAttributeView::{as_attribute_view}

