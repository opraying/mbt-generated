///|
/// A modifier to apply padding around an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding>
/// java: androidx.wear.protolayout.ModifiersBuilders$Padding
pub struct ModifiersBuilders_Padding(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Padding(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Padding")
}

///|
pub impl Eq for ModifiersBuilders_Padding with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Padding with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Padding with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Padding with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Padding with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Padding with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Padding with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Padding with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Padding",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Padding with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Padding {
  fn as_modifiers_builders_padding(Self) -> ModifiersBuilders_Padding
}

///|
pub impl IsModifiersBuilders_Padding for ModifiersBuilders_Padding with fn as_modifiers_builders_padding(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Padding with IsModifiersBuilders_Padding::{
  as_modifiers_builders_padding,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Padding with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Padding with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_padding__bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"getBottom", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding at the bottom, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#getBottom()>
pub fn ModifiersBuilders_Padding::bottom(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__bottom.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"getEnd", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding on the end of the content, depending on the layout direction, in DP and the value of "rtl_aware".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#getEnd()>
pub fn ModifiersBuilders_Padding::end(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__end.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#getFingerprint()>
pub fn ModifiersBuilders_Padding::fingerprint(
  self : ModifiersBuilders_Padding,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_padding__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Padding;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$Padding;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Padding,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_Padding,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_Padding::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_Padding {
  let args = m_modifiers_builders_padding__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_padding().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_padding__from_proto.invoke_static_obj(args)
  m_modifiers_builders_padding__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Padding::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Padding::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding__rtl_aware : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"getRtlAware", b"()Landroidx/wear/protolayout/TypeBuilders$BoolProp;",
  false,
)

///|
/// Gets whether the start/end padding is aware of RTL support.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#getRtlAware()>
pub fn ModifiersBuilders_Padding::rtl_aware(
  self : ModifiersBuilders_Padding,
) -> TypeBuilders_BoolProp? {
  let value = m_modifiers_builders_padding__rtl_aware.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_BoolProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"getStart", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding on the start of the content, depending on the layout direction, in DP and the value of "rtl_aware".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#getStart()>
pub fn ModifiersBuilders_Padding::start(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Padding;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#toProto()>
pub fn ModifiersBuilders_Padding::to_proto(
  self : ModifiersBuilders_Padding,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Padding {
  let value = m_modifiers_builders_padding__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Padding::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Padding::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_padding__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#toString()>
pub fn ModifiersBuilders_Padding::to_string_(
  self : ModifiersBuilders_Padding,
) -> String {
  let value = m_modifiers_builders_padding__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_modifiers_builders_padding__top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Padding", b"getTop", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding at the top, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Padding#getTop()>
pub fn ModifiersBuilders_Padding::top(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__top.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Padding::cast(
  obj : T,
) -> ModifiersBuilders_Padding? {
  @JniRuntime.cast(obj.as_jobject())
}
