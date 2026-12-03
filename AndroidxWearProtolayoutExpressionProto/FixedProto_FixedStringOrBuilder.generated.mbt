/// java: androidx.wear.protolayout.expression.proto.FixedProto$FixedStringOrBuilder
/// shell: name only
pub struct FixedProto_FixedStringOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FixedProto_FixedStringOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FixedProto_FixedStringOrBuilder with from_jobject(obj) {
  FixedProto_FixedStringOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for FixedProto_FixedStringOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/FixedProto$FixedStringOrBuilder")
}

pub impl Eq for FixedProto_FixedStringOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FixedProto_FixedStringOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FixedProto_FixedStringOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FixedProto_FixedStringOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FixedProto_FixedStringOrBuilder with Eq::{equal, not_equal}

pub extend FixedProto_FixedStringOrBuilder with Hash::{hash_combine, hash}

pub extend FixedProto_FixedStringOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for FixedProto_FixedStringOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("FixedProto_FixedStringOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend FixedProto_FixedStringOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsFixedProto_FixedStringOrBuilder {
  as_fixed_proto_fixed_string_or_builder(Self) -> FixedProto_FixedStringOrBuilder
}

pub impl IsFixedProto_FixedStringOrBuilder for FixedProto_FixedStringOrBuilder with as_fixed_proto_fixed_string_or_builder(self) {
  self
}

pub extend FixedProto_FixedStringOrBuilder with IsFixedProto_FixedStringOrBuilder::{as_fixed_proto_fixed_string_or_builder}

