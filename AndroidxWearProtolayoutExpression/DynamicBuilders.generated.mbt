///|
/// Builders for dynamic primitive types used by layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders>
/// java: androidx.wear.protolayout.expression.DynamicBuilders
pub struct DynamicBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders with fn from_jobject(obj) {
  DynamicBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders")
}

///|
pub impl Eq for DynamicBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders {
  fn as_dynamic_builders(Self) -> DynamicBuilders
}

///|
pub impl IsDynamicBuilders for DynamicBuilders with fn as_dynamic_builders(self) {
  self
}

///|
pub extend DynamicBuilders with IsDynamicBuilders::{as_dynamic_builders}

///|
pub impl @JavaLang.IsObject for DynamicBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders__dynamic_bool_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicBoolFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicBool;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicBoolFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicBool)>
pub fn[T : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicBool] DynamicBuilders::dynamic_bool_from_proto(
  proto : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders__dynamic_bool_from_proto.invoke_static_obj_obj(
    proto.as_dynamic_proto_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_bool_from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicBoolFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicBool;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicBoolFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicBool,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicBool,
  T1 : IsFingerprint,
] DynamicBuilders::dynamic_bool_from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders__dynamic_bool_from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_proto_dynamic_bool().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_builders__dynamic_bool_from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_builders__dynamic_bool_from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_color_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicColorFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicColor;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicColorFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicColor)>
pub fn[T : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicColor] DynamicBuilders::dynamic_color_from_proto(
  proto : T,
) -> DynamicBuilders_DynamicColor {
  let value = m_dynamic_builders__dynamic_color_from_proto.invoke_static_obj_obj(
    proto.as_dynamic_proto_dynamic_color().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_color_from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicColorFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicColor;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicColorFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicColor,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicColor,
  T1 : IsFingerprint,
] DynamicBuilders::dynamic_color_from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicBuilders_DynamicColor {
  let args = m_dynamic_builders__dynamic_color_from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_proto_dynamic_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_builders__dynamic_color_from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_builders__dynamic_color_from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_duration_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicDurationFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicDuration;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicDurationFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicDuration)>
pub fn[
  T : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicDuration,
] DynamicBuilders::dynamic_duration_from_proto(
  proto : T,
) -> DynamicBuilders_DynamicDuration {
  let value = m_dynamic_builders__dynamic_duration_from_proto.invoke_static_obj_obj(
    proto.as_dynamic_proto_dynamic_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicDuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicDuration::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_duration_from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicDurationFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicDuration;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicDurationFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicDuration,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicDuration,
  T1 : IsFingerprint,
] DynamicBuilders::dynamic_duration_from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicBuilders_DynamicDuration {
  let args = m_dynamic_builders__dynamic_duration_from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_proto_dynamic_duration().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_builders__dynamic_duration_from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_builders__dynamic_duration_from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicDuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicDuration::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_float_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicFloatFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicFloatFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicFloat)>
pub fn[T : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicFloat] DynamicBuilders::dynamic_float_from_proto(
  proto : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders__dynamic_float_from_proto.invoke_static_obj_obj(
    proto.as_dynamic_proto_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_float_from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicFloatFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloat;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicFloatFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicFloat,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicFloat,
  T1 : IsFingerprint,
] DynamicBuilders::dynamic_float_from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders__dynamic_float_from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_proto_dynamic_float().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_builders__dynamic_float_from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_builders__dynamic_float_from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_instant_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicInstantFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstant;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicInstantFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicInstant)>
pub fn[
  T : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicInstant,
] DynamicBuilders::dynamic_instant_from_proto(
  proto : T,
) -> DynamicBuilders_DynamicInstant {
  let value = m_dynamic_builders__dynamic_instant_from_proto.invoke_static_obj_obj(
    proto.as_dynamic_proto_dynamic_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInstant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInstant::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_instant_from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicInstantFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstant;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicInstantFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicInstant,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicInstant,
  T1 : IsFingerprint,
] DynamicBuilders::dynamic_instant_from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicBuilders_DynamicInstant {
  let args = m_dynamic_builders__dynamic_instant_from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_proto_dynamic_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_builders__dynamic_instant_from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_builders__dynamic_instant_from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInstant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInstant::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_int32from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicInt32FromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicInt32FromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicInt32)>
pub fn[T : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicInt32] DynamicBuilders::dynamic_int32from_proto(
  proto : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders__dynamic_int32from_proto.invoke_static_obj_obj(
    proto.as_dynamic_proto_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_int32from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicInt32FromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicInt32FromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicInt32,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicInt32,
  T1 : IsFingerprint,
] DynamicBuilders::dynamic_int32from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicBuilders_DynamicInt32 {
  let args = m_dynamic_builders__dynamic_int32from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_proto_dynamic_int32().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_builders__dynamic_int32from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_builders__dynamic_int32from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_string_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicStringFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicString;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicStringFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicString)>
pub fn[T : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicString] DynamicBuilders::dynamic_string_from_proto(
  proto : T,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders__dynamic_string_from_proto.invoke_static_obj_obj(
    proto.as_dynamic_proto_dynamic_string().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders__dynamic_string_from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders", b"dynamicStringFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicString;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders#dynamicStringFromProto(androidx.wear.protolayout.expression.proto.DynamicProto.DynamicString,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsDynamicProto_DynamicString,
  T1 : IsFingerprint,
] DynamicBuilders::dynamic_string_from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> DynamicBuilders_DynamicString {
  let args = m_dynamic_builders__dynamic_string_from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_dynamic_proto_dynamic_string().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dynamic_builders__dynamic_string_from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_dynamic_builders__dynamic_string_from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders::cast(
  obj : T,
) -> DynamicBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
