///|
/// A radius for either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius>
/// java: androidx.wear.protolayout.ModifiersBuilders$CornerRadius
pub struct ModifiersBuilders_CornerRadius(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_CornerRadius with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_CornerRadius with fn from_jobject(
  obj,
) {
  ModifiersBuilders_CornerRadius(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_CornerRadius with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius")
}

///|
pub impl Eq for ModifiersBuilders_CornerRadius with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_CornerRadius with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_CornerRadius with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_CornerRadius with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_CornerRadius with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_CornerRadius with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_CornerRadius with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_CornerRadius with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_CornerRadius",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_CornerRadius with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_CornerRadius {
  fn as_modifiers_builders_corner_radius(Self) -> ModifiersBuilders_CornerRadius
}

///|
pub impl IsModifiersBuilders_CornerRadius for ModifiersBuilders_CornerRadius with fn as_modifiers_builders_corner_radius(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_CornerRadius with IsModifiersBuilders_CornerRadius::{
  as_modifiers_builders_corner_radius,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_CornerRadius with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_CornerRadius with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_corner_radius__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius#getFingerprint()>
pub fn ModifiersBuilders_CornerRadius::fingerprint(
  self : ModifiersBuilders_CornerRadius,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_corner_radius__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_corner_radius__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$CornerRadius;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius#fromProto(androidx.wear.protolayout.proto.ModifiersProto.CornerRadius,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_CornerRadius,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_CornerRadius::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_CornerRadius {
  let args = m_modifiers_builders_corner_radius__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_corner_radius().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_corner_radius__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_corner_radius__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_CornerRadius::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_CornerRadius::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_radius__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$CornerRadius;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius#toProto()>
pub fn ModifiersBuilders_CornerRadius::to_proto(
  self : ModifiersBuilders_CornerRadius,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_CornerRadius {
  let value = m_modifiers_builders_corner_radius__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_CornerRadius::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_CornerRadius::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_corner_radius__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius#toString()>
pub fn ModifiersBuilders_CornerRadius::to_string_(
  self : ModifiersBuilders_CornerRadius,
) -> String {
  let value = m_modifiers_builders_corner_radius__to_string_.invoke_string_0(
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
let m_modifiers_builders_corner_radius__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius", b"getX", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the radius value in dp on the horizontal axis.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius#getX()>
pub fn ModifiersBuilders_CornerRadius::x(
  self : ModifiersBuilders_CornerRadius,
) -> DimensionBuilders_DpProp {
  let value = m_modifiers_builders_corner_radius__x.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_radius__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$CornerRadius", b"getY", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the radius value in dp on the vertical axis.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.CornerRadius#getY()>
pub fn ModifiersBuilders_CornerRadius::y(
  self : ModifiersBuilders_CornerRadius,
) -> DimensionBuilders_DpProp {
  let value = m_modifiers_builders_corner_radius__y.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_CornerRadius::cast(
  obj : T,
) -> ModifiersBuilders_CornerRadius? {
  @JniRuntime.cast(obj.as_jobject())
}
