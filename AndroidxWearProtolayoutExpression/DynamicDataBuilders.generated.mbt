///|
/// Builders for dynamic data value of a provider.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders>
/// java: androidx.wear.protolayout.expression.DynamicDataBuilders
pub struct DynamicDataBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicDataBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicDataBuilders with fn from_jobject(
  obj,
) {
  DynamicDataBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicDataBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicDataBuilders")
}

///|
pub impl Eq for DynamicDataBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicDataBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicDataBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicDataBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicDataBuilders with Eq::{equal, not_equal}

///|
pub extend DynamicDataBuilders with Hash::{hash_combine, hash}

///|
pub extend DynamicDataBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicDataBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicDataBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicDataBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicDataBuilders {
  fn as_dynamic_data_builders(Self) -> DynamicDataBuilders
}

///|
pub impl IsDynamicDataBuilders for DynamicDataBuilders with fn as_dynamic_data_builders(
  self,
) {
  self
}

///|
pub extend DynamicDataBuilders with IsDynamicDataBuilders::{
  as_dynamic_data_builders,
}

///|
pub impl @JavaLang.IsObject for DynamicDataBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicDataBuilders with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_data_builders__dynamic_data_value_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders", b"dynamicDataValueFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValue;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// signature: (Landroidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValue;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<*>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders#dynamicDataValueFromProto(androidx.wear.protolayout.expression.proto.DynamicDataProto.DynamicDataValue)>
pub fn[
  T : @AndroidxWearProtolayoutExpressionProto.IsDynamicDataProto_DynamicDataValue,
] DynamicDataBuilders::dynamic_data_value_from_proto(
  proto : T,
) -> DynamicDataBuilders_DynamicDataValue[@JniRuntime.JObject] {
  let value = m_dynamic_data_builders__dynamic_data_value_from_proto.invoke_static_obj_obj(
    proto.as_dynamic_data_proto_dynamic_data_value().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders__dynamic_data_value_from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders", b"dynamicDataValueFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValue;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// signature: (Landroidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValue;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<*>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders#dynamicDataValueFromProto(androidx.wear.protolayout.expression.proto.DynamicDataProto.DynamicDataValue,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicDataProto_DynamicDataValue,
  T1 : IsFingerprint,
] DynamicDataBuilders::dynamic_data_value_from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicDataBuilders_DynamicDataValue[@JniRuntime.JObject] {
  let args = m_dynamic_data_builders__dynamic_data_value_from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_data_proto_dynamic_data_value().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_data_builders__dynamic_data_value_from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_data_builders__dynamic_data_value_from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicDataBuilders::cast(
  obj : T,
) -> DynamicDataBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
