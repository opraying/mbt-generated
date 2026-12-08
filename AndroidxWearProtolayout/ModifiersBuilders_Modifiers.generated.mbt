///|
/// `Modifiers` for an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers>
/// java: androidx.wear.protolayout.ModifiersBuilders$Modifiers
pub struct ModifiersBuilders_Modifiers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Modifiers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Modifiers with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Modifiers(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Modifiers with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Modifiers")
}

///|
pub impl Eq for ModifiersBuilders_Modifiers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Modifiers with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Modifiers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Modifiers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Modifiers with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Modifiers with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Modifiers with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Modifiers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Modifiers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Modifiers with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Modifiers {
  fn as_modifiers_builders_modifiers(Self) -> ModifiersBuilders_Modifiers
}

///|
pub impl IsModifiersBuilders_Modifiers for ModifiersBuilders_Modifiers with fn as_modifiers_builders_modifiers(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Modifiers with IsModifiersBuilders_Modifiers::{
  as_modifiers_builders_modifiers,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Modifiers with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Modifiers with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_modifiers__background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getBackground", b"()Landroidx/wear/protolayout/ModifiersBuilders$Background;",
  false,
)

///|
/// Gets the background (with optional corner radius) of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getBackground()>
pub fn ModifiersBuilders_Modifiers::background(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_Background? {
  let value = m_modifiers_builders_modifiers__background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Background::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__border : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getBorder", b"()Landroidx/wear/protolayout/ModifiersBuilders$Border;",
  false,
)

///|
/// Gets the border of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getBorder()>
pub fn ModifiersBuilders_Modifiers::border(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_Border? {
  let value = m_modifiers_builders_modifiers__border.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Border::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getClickable", b"()Landroidx/wear/protolayout/ModifiersBuilders$Clickable;",
  false,
)

///|
/// Gets the clickable property of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getClickable()>
pub fn ModifiersBuilders_Modifiers::clickable(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_Clickable? {
  let value = m_modifiers_builders_modifiers__clickable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Clickable::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__content_update_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getContentUpdateAnimation",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility;", false,
)

///|
/// Gets the content transition of an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getContentUpdateAnimation()>
pub fn ModifiersBuilders_Modifiers::content_update_animation(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_AnimatedVisibility? {
  let value = m_modifiers_builders_modifiers__content_update_animation.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_AnimatedVisibility::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getFingerprint()>
pub fn ModifiersBuilders_Modifiers::fingerprint(
  self : ModifiersBuilders_Modifiers,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_modifiers__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Modifiers;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Modifiers)>
pub fn[T : @AndroidxWearProtolayoutProto.IsModifiersProto_Modifiers] ModifiersBuilders_Modifiers::from_proto(
  proto : T,
) -> ModifiersBuilders_Modifiers {
  let value = m_modifiers_builders_modifiers__from_proto.invoke_static_obj_obj(
    proto.as_modifiers_proto_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Modifiers::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers__from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Modifiers;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Modifiers,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_Modifiers,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_Modifiers::from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_Modifiers {
  let args = m_modifiers_builders_modifiers__from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_modifiers_proto_modifiers().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_modifiers__from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_modifiers_builders_modifiers__from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Modifiers::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Modifiers::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"isVisible", b"()Landroidx/wear/protolayout/TypeBuilders$BoolProp;",
  false,
)

///|
/// Gets whether the attached element is visible, or hidden.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#isVisible()>
pub fn ModifiersBuilders_Modifiers::is_visible(
  self : ModifiersBuilders_Modifiers,
) -> TypeBuilders_BoolProp {
  let value = m_modifiers_builders_modifiers__is_visible.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_BoolProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_BoolProp::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers__metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getMetadata", b"()Landroidx/wear/protolayout/ModifiersBuilders$ElementMetadata;",
  false,
)

///|
/// Gets metadata about an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getMetadata()>
pub fn ModifiersBuilders_Modifiers::metadata(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_ElementMetadata? {
  let value = m_modifiers_builders_modifiers__metadata.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_ElementMetadata::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getOpacity", b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  false,
)

///|
/// Gets the opacity of the element with a value from 0 to 1, where 0 means the view is the element is completely transparent and 1 means the element is completely opaque.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getOpacity()>
pub fn ModifiersBuilders_Modifiers::opacity(
  self : ModifiersBuilders_Modifiers,
) -> TypeBuilders_FloatProp? {
  let value = m_modifiers_builders_modifiers__opacity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_FloatProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getPadding", b"()Landroidx/wear/protolayout/ModifiersBuilders$Padding;",
  false,
)

///|
/// Gets the padding of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getPadding()>
pub fn ModifiersBuilders_Modifiers::padding(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_Padding? {
  let value = m_modifiers_builders_modifiers__padding.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Padding::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__semantics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getSemantics", b"()Landroidx/wear/protolayout/ModifiersBuilders$Semantics;",
  false,
)

///|
/// Gets the semantics of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getSemantics()>
pub fn ModifiersBuilders_Modifiers::semantics(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_Semantics? {
  let value = m_modifiers_builders_modifiers__semantics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Semantics::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_modifiers__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Modifiers;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#toProto()>
pub fn ModifiersBuilders_Modifiers::to_proto(
  self : ModifiersBuilders_Modifiers,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Modifiers {
  let value = m_modifiers_builders_modifiers__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Modifiers::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Modifiers::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_modifiers__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#toString()>
pub fn ModifiersBuilders_Modifiers::to_string_(
  self : ModifiersBuilders_Modifiers,
) -> String {
  let value = m_modifiers_builders_modifiers__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_modifiers_builders_modifiers__transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Modifiers", b"getTransformation",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$Transformation;", false,
)

///|
/// Gets the transformation applied to the element post-layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Modifiers#getTransformation()>
pub fn ModifiersBuilders_Modifiers::transformation(
  self : ModifiersBuilders_Modifiers,
) -> ModifiersBuilders_Transformation? {
  let value = m_modifiers_builders_modifiers__transformation.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Transformation::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Modifiers::cast(
  obj : T,
) -> ModifiersBuilders_Modifiers? {
  @JniRuntime.cast(obj.as_jobject())
}
