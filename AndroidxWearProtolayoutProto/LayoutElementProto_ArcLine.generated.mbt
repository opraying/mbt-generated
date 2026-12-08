///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcLine
/// shell: name only
pub struct LayoutElementProto_ArcLine(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLine with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLine with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcLine(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLine with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcLine")
}

///|
pub impl Eq for LayoutElementProto_ArcLine with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcLine with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcLine with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcLine with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcLine with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcLine with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcLine with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcLine with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcLine",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcLine with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcLine {
  fn as_layout_element_proto_arc_line(Self) -> LayoutElementProto_ArcLine
}

///|
pub impl IsLayoutElementProto_ArcLine for LayoutElementProto_ArcLine with fn as_layout_element_proto_arc_line(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcLine with IsLayoutElementProto_ArcLine::{
  as_layout_element_proto_arc_line,
}

///|
pub impl IsLayoutElementProto_ArcLineOrBuilder for LayoutElementProto_ArcLine with fn as_layout_element_proto_arc_line_or_builder(
  self,
) {
  LayoutElementProto_ArcLineOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_ArcLine with IsLayoutElementProto_ArcLineOrBuilder::{
  as_layout_element_proto_arc_line_or_builder,
}
