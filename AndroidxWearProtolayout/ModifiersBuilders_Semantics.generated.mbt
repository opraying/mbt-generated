///|
/// A modifier for an element which has accessibility semantics associated with it.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics>
/// java: androidx.wear.protolayout.ModifiersBuilders$Semantics
pub struct ModifiersBuilders_Semantics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Semantics(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Semantics")
}

///|
pub impl Eq for ModifiersBuilders_Semantics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Semantics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Semantics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Semantics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Semantics with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Semantics with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Semantics with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Semantics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Semantics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Semantics with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Semantics {
  fn as_modifiers_builders_semantics(Self) -> ModifiersBuilders_Semantics
}

///|
pub impl IsModifiersBuilders_Semantics for ModifiersBuilders_Semantics with fn as_modifiers_builders_semantics(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Semantics with IsModifiersBuilders_Semantics::{
  as_modifiers_builders_semantics,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Semantics with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Semantics with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_semantics__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics", b"getContentDescription",
  b"()Landroidx/wear/protolayout/TypeBuilders$StringProp;", false,
)

///|
/// Gets the content description associated with this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics#getContentDescription()>
pub fn ModifiersBuilders_Semantics::content_description(
  self : ModifiersBuilders_Semantics,
) -> TypeBuilders_StringProp? {
  let value = m_modifiers_builders_semantics__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_semantics__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics#getFingerprint()>
pub fn ModifiersBuilders_Semantics::fingerprint(
  self : ModifiersBuilders_Semantics,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_semantics__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_semantics__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Semantics;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$Semantics;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Semantics,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_Semantics,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_Semantics::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_Semantics {
  let args = m_modifiers_builders_semantics__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_semantics().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_semantics__from_proto.invoke_static_obj(args)
  m_modifiers_builders_semantics__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Semantics::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Semantics::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_semantics__role : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics", b"getRole", b"()I", false,
)

///|
/// Gets the type of user interface element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics#getRole()>
pub fn ModifiersBuilders_Semantics::role(
  self : ModifiersBuilders_Semantics,
) -> Int32 {
  let value = m_modifiers_builders_semantics__role.invoke_i32_0(self.0)
  value
}

///|
let m_modifiers_builders_semantics__state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics", b"getStateDescription",
  b"()Landroidx/wear/protolayout/TypeBuilders$StringProp;", false,
)

///|
/// Gets the localized state description of the semantics node.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics#getStateDescription()>
pub fn ModifiersBuilders_Semantics::state_description(
  self : ModifiersBuilders_Semantics,
) -> TypeBuilders_StringProp? {
  let value = m_modifiers_builders_semantics__state_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_semantics__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Semantics;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics#toProto()>
pub fn ModifiersBuilders_Semantics::to_proto(
  self : ModifiersBuilders_Semantics,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Semantics {
  let value = m_modifiers_builders_semantics__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Semantics::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Semantics::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_semantics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Semantics", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Semantics#toString()>
pub fn ModifiersBuilders_Semantics::to_string_(
  self : ModifiersBuilders_Semantics,
) -> String {
  let value = m_modifiers_builders_semantics__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Semantics::cast(
  obj : T,
) -> ModifiersBuilders_Semantics? {
  @JniRuntime.cast(obj.as_jobject())
}
