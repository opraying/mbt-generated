///|
/// `Modifiers` for an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers>
/// java: androidx.wear.tiles.ModifiersBuilders$Modifiers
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
  Some(b"androidx/wear/tiles/ModifiersBuilders$Modifiers")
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"getBackground", b"()Landroidx/wear/tiles/ModifiersBuilders$Background;",
  false,
)

///|
/// Gets the background (with optional corner radius) of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#getBackground()>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"getBorder", b"()Landroidx/wear/tiles/ModifiersBuilders$Border;",
  false,
)

///|
/// Gets the border of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#getBorder()>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"getClickable", b"()Landroidx/wear/tiles/ModifiersBuilders$Clickable;",
  false,
)

///|
/// Gets the clickable property of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#getClickable()>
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
let m_modifiers_builders_modifiers__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#getFingerprint()>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Modifiers;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Modifiers)>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Modifiers;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/tiles/ModifiersBuilders$Modifiers;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Modifiers,%20androidx.wear.protolayout.expression.Fingerprint)>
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
let m_modifiers_builders_modifiers__metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"getMetadata", b"()Landroidx/wear/tiles/ModifiersBuilders$ElementMetadata;",
  false,
)

///|
/// Gets metadata about an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#getMetadata()>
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
let m_modifiers_builders_modifiers__padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"getPadding", b"()Landroidx/wear/tiles/ModifiersBuilders$Padding;",
  false,
)

///|
/// Gets the padding of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#getPadding()>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"getSemantics", b"()Landroidx/wear/tiles/ModifiersBuilders$Semantics;",
  false,
)

///|
/// Gets the semantics of the modified element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#getSemantics()>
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
  b"androidx/wear/tiles/ModifiersBuilders$Modifiers", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Modifiers;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Modifiers#toProto()>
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Modifiers::cast(
  obj : T,
) -> ModifiersBuilders_Modifiers? {
  @JniRuntime.cast(obj.as_jobject())
}
