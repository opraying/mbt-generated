///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcLayoutElementOrBuilder
/// shell: name only
pub struct LayoutElementProto_ArcLayoutElementOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLayoutElementOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLayoutElementOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcLayoutElementOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLayoutElementOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElementOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_ArcLayoutElementOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcLayoutElementOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcLayoutElementOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcLayoutElementOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcLayoutElementOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_ArcLayoutElementOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_ArcLayoutElementOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_ArcLayoutElementOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcLayoutElementOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcLayoutElementOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_ArcLayoutElementOrBuilder {
  fn as_layout_element_proto_arc_layout_element_or_builder(Self) -> LayoutElementProto_ArcLayoutElementOrBuilder
}

///|
pub impl IsLayoutElementProto_ArcLayoutElementOrBuilder for LayoutElementProto_ArcLayoutElementOrBuilder with fn as_layout_element_proto_arc_layout_element_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcLayoutElementOrBuilder with IsLayoutElementProto_ArcLayoutElementOrBuilder::{
  as_layout_element_proto_arc_layout_element_or_builder,
}
