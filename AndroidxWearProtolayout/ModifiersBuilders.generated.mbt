///|
/// Builders for modifiers for composable layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders>
/// java: androidx.wear.protolayout.ModifiersBuilders
pub struct ModifiersBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders with fn from_jobject(obj) {
  ModifiersBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders")
}

///|
pub impl Eq for ModifiersBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders {
  fn as_modifiers_builders(Self) -> ModifiersBuilders
}

///|
pub impl IsModifiersBuilders for ModifiersBuilders with fn as_modifiers_builders(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders with IsModifiersBuilders::{as_modifiers_builders}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SEMANTICS_ROLE_BUTTON>
pub const ModifiersBuilders_SEMANTICS_ROLE_BUTTON : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SEMANTICS_ROLE_CHECKBOX>
pub const ModifiersBuilders_SEMANTICS_ROLE_CHECKBOX : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SEMANTICS_ROLE_IMAGE>
pub const ModifiersBuilders_SEMANTICS_ROLE_IMAGE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SEMANTICS_ROLE_NONE>
pub const ModifiersBuilders_SEMANTICS_ROLE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SEMANTICS_ROLE_RADIOBUTTON>
pub const ModifiersBuilders_SEMANTICS_ROLE_RADIOBUTTON : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SEMANTICS_ROLE_SWITCH>
pub const ModifiersBuilders_SEMANTICS_ROLE_SWITCH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_DIRECTION_BOTTOM_TO_TOP>
pub const ModifiersBuilders_SLIDE_DIRECTION_BOTTOM_TO_TOP : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_DIRECTION_LEFT_TO_RIGHT>
pub const ModifiersBuilders_SLIDE_DIRECTION_LEFT_TO_RIGHT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_DIRECTION_RIGHT_TO_LEFT>
pub const ModifiersBuilders_SLIDE_DIRECTION_RIGHT_TO_LEFT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_DIRECTION_TOP_TO_BOTTOM>
pub const ModifiersBuilders_SLIDE_DIRECTION_TOP_TO_BOTTOM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_DIRECTION_UNDEFINED>
pub const ModifiersBuilders_SLIDE_DIRECTION_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_PARENT_SNAP_TO_INSIDE>
pub const ModifiersBuilders_SLIDE_PARENT_SNAP_TO_INSIDE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_PARENT_SNAP_TO_OUTSIDE>
pub const ModifiersBuilders_SLIDE_PARENT_SNAP_TO_OUTSIDE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#SLIDE_PARENT_SNAP_UNDEFINED>
pub const ModifiersBuilders_SLIDE_PARENT_SNAP_UNDEFINED : Int32 = 0

///|
let m_modifiers_builders__slide_bound_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders", b"slideBoundFromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$SlideBound;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$SlideBound;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders#slideBoundFromProto(androidx.wear.protolayout.proto.ModifiersProto.SlideBound,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_SlideBound,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders::slide_bound_from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_SlideBound {
  let args = m_modifiers_builders__slide_bound_from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_slide_bound().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders__slide_bound_from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders__slide_bound_from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideBound::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_SlideBound::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders::cast(
  obj : T,
) -> ModifiersBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
