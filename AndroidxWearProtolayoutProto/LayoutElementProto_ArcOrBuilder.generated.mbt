///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcOrBuilder
/// shell: name only
pub struct LayoutElementProto_ArcOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_ArcOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcOrBuilder {
  fn as_layout_element_proto_arc_or_builder(Self) -> LayoutElementProto_ArcOrBuilder
}

///|
pub impl IsLayoutElementProto_ArcOrBuilder for LayoutElementProto_ArcOrBuilder with fn as_layout_element_proto_arc_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcOrBuilder with IsLayoutElementProto_ArcOrBuilder::{
  as_layout_element_proto_arc_or_builder,
}
