///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcLineOrBuilder
/// shell: name only
pub struct LayoutElementProto_ArcLineOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLineOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLineOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcLineOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLineOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcLineOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_ArcLineOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcLineOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcLineOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcLineOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcLineOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcLineOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcLineOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcLineOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcLineOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcLineOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcLineOrBuilder {
  fn as_layout_element_proto_arc_line_or_builder(Self) -> LayoutElementProto_ArcLineOrBuilder
}

///|
pub impl IsLayoutElementProto_ArcLineOrBuilder for LayoutElementProto_ArcLineOrBuilder with fn as_layout_element_proto_arc_line_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcLineOrBuilder with IsLayoutElementProto_ArcLineOrBuilder::{
  as_layout_element_proto_arc_line_or_builder,
}
