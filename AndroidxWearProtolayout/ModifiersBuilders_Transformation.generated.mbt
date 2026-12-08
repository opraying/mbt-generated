///|
/// A modifier to apply transformations to the element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation>
/// java: androidx.wear.protolayout.ModifiersBuilders$Transformation
pub struct ModifiersBuilders_Transformation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Transformation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Transformation with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Transformation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Transformation with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Transformation")
}

///|
pub impl Eq for ModifiersBuilders_Transformation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Transformation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Transformation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Transformation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Transformation with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Transformation with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Transformation with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Transformation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Transformation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Transformation with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Transformation {
  fn as_modifiers_builders_transformation(Self) -> ModifiersBuilders_Transformation
}

///|
pub impl IsModifiersBuilders_Transformation for ModifiersBuilders_Transformation with fn as_modifiers_builders_transformation(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Transformation with IsModifiersBuilders_Transformation::{
  as_modifiers_builders_transformation,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Transformation with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Transformation with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_transformation__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getFingerprint()>
pub fn ModifiersBuilders_Transformation::fingerprint(
  self : ModifiersBuilders_Transformation,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_transformation__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_transformation__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Transformation;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Transformation,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_Transformation,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_Transformation::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_Transformation {
  let args = m_modifiers_builders_transformation__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_transformation().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_transformation__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_transformation__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Transformation::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation__pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getPivotX", b"()Landroidx/wear/protolayout/DimensionBuilders$PivotDimension;",
  false,
)

///|
/// Gets the horizontal location of the point around which the element is rotated and scaled.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getPivotX()>
pub fn ModifiersBuilders_Transformation::pivot_x(
  self : ModifiersBuilders_Transformation,
) -> DimensionBuilders_PivotDimension {
  let value = m_modifiers_builders_transformation__pivot_x.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_PivotDimension::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_PivotDimension::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation__pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getPivotY", b"()Landroidx/wear/protolayout/DimensionBuilders$PivotDimension;",
  false,
)

///|
/// Gets the vertical location of the point around which the element is rotated and scaled.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getPivotY()>
pub fn ModifiersBuilders_Transformation::pivot_y(
  self : ModifiersBuilders_Transformation,
) -> DimensionBuilders_PivotDimension {
  let value = m_modifiers_builders_transformation__pivot_y.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_PivotDimension::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_PivotDimension::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation__rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getRotation",
  b"()Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;", false,
)

///|
/// Gets the clockwise Degrees that the element is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getRotation()>
pub fn ModifiersBuilders_Transformation::rotation(
  self : ModifiersBuilders_Transformation,
) -> DimensionBuilders_DegreesProp {
  let value = m_modifiers_builders_transformation__rotation.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DegreesProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation__scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getScaleX", b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  false,
)

///|
/// Gets the scale of this element in the x direction around the pivot point, as a proportion of the element's unscaled width.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getScaleX()>
pub fn ModifiersBuilders_Transformation::scale_x(
  self : ModifiersBuilders_Transformation,
) -> TypeBuilders_FloatProp {
  let value = m_modifiers_builders_transformation__scale_x.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_FloatProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation__scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getScaleY", b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  false,
)

///|
/// Gets the scale of this element in the y direction around the pivot point, as a proportion of the element's unscaled height.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getScaleY()>
pub fn ModifiersBuilders_Transformation::scale_y(
  self : ModifiersBuilders_Transformation,
) -> TypeBuilders_FloatProp {
  let value = m_modifiers_builders_transformation__scale_y.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_FloatProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Transformation;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#toProto()>
pub fn ModifiersBuilders_Transformation::to_proto(
  self : ModifiersBuilders_Transformation,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Transformation {
  let value = m_modifiers_builders_transformation__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Transformation::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Transformation::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_transformation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#toString()>
pub fn ModifiersBuilders_Transformation::to_string_(
  self : ModifiersBuilders_Transformation,
) -> String {
  let value = m_modifiers_builders_transformation__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_modifiers_builders_transformation__translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getTranslationX",
  b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;", false,
)

///|
/// Gets the horizontal offset of this element relative to the location where the element's layout placed it.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getTranslationX()>
pub fn ModifiersBuilders_Transformation::translation_x(
  self : ModifiersBuilders_Transformation,
) -> DimensionBuilders_DpProp {
  let value = m_modifiers_builders_transformation__translation_x.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation__translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation", b"getTranslationY",
  b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;", false,
)

///|
/// Gets the vertical offset of this element in addition to the location where the element's layout placed it.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation#getTranslationY()>
pub fn ModifiersBuilders_Transformation::translation_y(
  self : ModifiersBuilders_Transformation,
) -> DimensionBuilders_DpProp {
  let value = m_modifiers_builders_transformation__translation_y.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Transformation::cast(
  obj : T,
) -> ModifiersBuilders_Transformation? {
  @JniRuntime.cast(obj.as_jobject())
}
