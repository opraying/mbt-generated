///|
/// The corner of a `androidx.wear.protolayout.LayoutElementBuilders.Box` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner>
/// java: androidx.wear.protolayout.ModifiersBuilders$Corner
pub struct ModifiersBuilders_Corner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Corner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Corner")
}

///|
pub impl Eq for ModifiersBuilders_Corner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Corner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Corner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Corner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Corner with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Corner with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Corner with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Corner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Corner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Corner with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Corner {
  fn as_modifiers_builders_corner(Self) -> ModifiersBuilders_Corner
}

///|
pub impl IsModifiersBuilders_Corner for ModifiersBuilders_Corner with fn as_modifiers_builders_corner(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Corner with IsModifiersBuilders_Corner::{
  as_modifiers_builders_corner,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Corner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Corner with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_corner__bottom_left_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"getBottomLeftRadius",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;", false,
)

///|
/// Gets the radius for the bottom-left corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#getBottomLeftRadius()>
pub fn ModifiersBuilders_Corner::bottom_left_radius(
  self : ModifiersBuilders_Corner,
) -> ModifiersBuilders_CornerRadius {
  let value = m_modifiers_builders_corner__bottom_left_radius.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_CornerRadius::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_CornerRadius::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner__bottom_right_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"getBottomRightRadius",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;", false,
)

///|
/// Gets the radius for the bottom-right corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#getBottomRightRadius()>
pub fn ModifiersBuilders_Corner::bottom_right_radius(
  self : ModifiersBuilders_Corner,
) -> ModifiersBuilders_CornerRadius {
  let value = m_modifiers_builders_corner__bottom_right_radius.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_CornerRadius::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_CornerRadius::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#getFingerprint()>
pub fn ModifiersBuilders_Corner::fingerprint(
  self : ModifiersBuilders_Corner,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_corner__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_corner__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$Corner;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$Corner;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#fromProto(androidx.wear.protolayout.proto.ModifiersProto.Corner,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_Corner,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_Corner::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_Corner {
  let args = m_modifiers_builders_corner__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_corner().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_corner__from_proto.invoke_static_obj(args)
  m_modifiers_builders_corner__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"getRadius", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the radius of the corner in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#getRadius()>
pub fn ModifiersBuilders_Corner::radius(
  self : ModifiersBuilders_Corner,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_corner__radius.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_corner__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Corner;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#toProto()>
pub fn ModifiersBuilders_Corner::to_proto(
  self : ModifiersBuilders_Corner,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Corner {
  let value = m_modifiers_builders_corner__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Corner::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Corner::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#toString()>
pub fn ModifiersBuilders_Corner::to_string_(
  self : ModifiersBuilders_Corner,
) -> String {
  let value = m_modifiers_builders_corner__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_modifiers_builders_corner__top_left_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"getTopLeftRadius", b"()Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;",
  false,
)

///|
/// Gets the radius for the top-left corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#getTopLeftRadius()>
pub fn ModifiersBuilders_Corner::top_left_radius(
  self : ModifiersBuilders_Corner,
) -> ModifiersBuilders_CornerRadius {
  let value = m_modifiers_builders_corner__top_left_radius.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_CornerRadius::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_CornerRadius::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner__top_right_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner", b"getTopRightRadius", b"()Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;",
  false,
)

///|
/// Gets the radius for the top-right corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner#getTopRightRadius()>
pub fn ModifiersBuilders_Corner::top_right_radius(
  self : ModifiersBuilders_Corner,
) -> ModifiersBuilders_CornerRadius {
  let value = m_modifiers_builders_corner__top_right_radius.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_CornerRadius::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_CornerRadius::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Corner::cast(
  obj : T,
) -> ModifiersBuilders_Corner? {
  @JniRuntime.cast(obj.as_jobject())
}
