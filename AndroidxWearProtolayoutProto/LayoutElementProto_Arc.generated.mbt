///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Arc
/// shell: name only
pub struct LayoutElementProto_Arc(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Arc with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Arc with fn from_jobject(
  obj,
) {
  LayoutElementProto_Arc(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Arc with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Arc")
}

///|
pub impl Eq for LayoutElementProto_Arc with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Arc with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Arc with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Arc with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Arc with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Arc with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Arc with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Arc with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Arc",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Arc with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Arc {
  fn as_layout_element_proto_arc(Self) -> LayoutElementProto_Arc
}

///|
pub impl IsLayoutElementProto_Arc for LayoutElementProto_Arc with fn as_layout_element_proto_arc(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Arc with IsLayoutElementProto_Arc::{
  as_layout_element_proto_arc,
}

///|
pub impl IsLayoutElementProto_ArcOrBuilder for LayoutElementProto_Arc with fn as_layout_element_proto_arc_or_builder(
  self,
) {
  LayoutElementProto_ArcOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Arc with IsLayoutElementProto_ArcOrBuilder::{
  as_layout_element_proto_arc_or_builder,
}
