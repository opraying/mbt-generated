///|
/// A modifier to apply a background to an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background>
/// java: androidx.wear.protolayout.ModifiersBuilders$Background
pub struct ModifiersBuilders_Background(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Background(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Background")
}

///|
pub impl Eq for ModifiersBuilders_Background with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Background with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Background with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Background with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Background with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Background with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Background with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Background with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Background",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Background with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Background {
  fn as_modifiers_builders_background(Self) -> ModifiersBuilders_Background
}

///|
pub impl IsModifiersBuilders_Background for ModifiersBuilders_Background with fn as_modifiers_builders_background(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Background with IsModifiersBuilders_Background::{
  as_modifiers_builders_background,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Background with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Background with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_background__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background", b"getColor", b"()Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the background color for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background#getColor()>
pub fn ModifiersBuilders_Background::color(
  self : ModifiersBuilders_Background,
) -> ColorBuilders_ColorProp? {
  let value = m_modifiers_builders_background__color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_ColorProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_background__corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background", b"getCorner", b"()Landroidx/wear/protolayout/ModifiersBuilders$Corner;",
  false,
)

///|
/// Gets the corner properties of this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background#getCorner()>
pub fn ModifiersBuilders_Background::corner(
  self : ModifiersBuilders_Background,
) -> ModifiersBuilders_Corner? {
  let value = m_modifiers_builders_background__corner.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Corner::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_background__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background#getFingerprint()>
pub fn ModifiersBuilders_Background::fingerprint(
  self : ModifiersBuilders_Background,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_background__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_background__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Background;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$Background;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Background,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_Background,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_Background::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_Background {
  let args = m_modifiers_builders_background__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_background().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_background__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_background__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Background::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Background::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_background__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Background;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background#toProto()>
pub fn ModifiersBuilders_Background::to_proto(
  self : ModifiersBuilders_Background,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Background {
  let value = m_modifiers_builders_background__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Background::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Background::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_background__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Background", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Background#toString()>
pub fn ModifiersBuilders_Background::to_string_(
  self : ModifiersBuilders_Background,
) -> String {
  let value = m_modifiers_builders_background__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Background::cast(
  obj : T,
) -> ModifiersBuilders_Background? {
  @JniRuntime.cast(obj.as_jobject())
}
