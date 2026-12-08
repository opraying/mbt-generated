///|
/// The shadow definition.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow>
/// java: androidx.wear.protolayout.ModifiersBuilders$Shadow
pub struct ModifiersBuilders_Shadow(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Shadow with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Shadow with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Shadow(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Shadow with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Shadow")
}

///|
pub impl Eq for ModifiersBuilders_Shadow with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Shadow with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Shadow with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Shadow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Shadow with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Shadow with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Shadow with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Shadow with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Shadow",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Shadow with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Shadow {
  fn as_modifiers_builders_shadow(Self) -> ModifiersBuilders_Shadow
}

///|
pub impl IsModifiersBuilders_Shadow for ModifiersBuilders_Shadow with fn as_modifiers_builders_shadow(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Shadow with IsModifiersBuilders_Shadow::{
  as_modifiers_builders_shadow,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Shadow with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Shadow with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_shadow__blur_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow", b"getBlurRadius", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the blur radius of the shadow.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow#getBlurRadius()>
pub fn ModifiersBuilders_Shadow::blur_radius(
  self : ModifiersBuilders_Shadow,
) -> DimensionBuilders_DpProp {
  let value = m_modifiers_builders_shadow__blur_radius.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_shadow__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow", b"getColor", b"()Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the color used in the shadow.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow#getColor()>
pub fn ModifiersBuilders_Shadow::color(
  self : ModifiersBuilders_Shadow,
) -> ColorBuilders_ColorProp {
  let value = m_modifiers_builders_shadow__color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_shadow__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow#getFingerprint()>
pub fn ModifiersBuilders_Shadow::fingerprint(
  self : ModifiersBuilders_Shadow,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_shadow__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_shadow__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Shadow;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$Shadow;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Shadow,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_Shadow,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_Shadow::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_Shadow {
  let args = m_modifiers_builders_shadow__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_shadow().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_shadow__from_proto.invoke_static_obj(args)
  m_modifiers_builders_shadow__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Shadow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Shadow::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_shadow__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Shadow;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow#toProto()>
pub fn ModifiersBuilders_Shadow::to_proto(
  self : ModifiersBuilders_Shadow,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Shadow {
  let value = m_modifiers_builders_shadow__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Shadow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Shadow::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_shadow__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Shadow", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Shadow#toString()>
pub fn ModifiersBuilders_Shadow::to_string_(
  self : ModifiersBuilders_Shadow,
) -> String {
  let value = m_modifiers_builders_shadow__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Shadow::cast(
  obj : T,
) -> ModifiersBuilders_Shadow? {
  @JniRuntime.cast(obj.as_jobject())
}
