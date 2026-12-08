///|
/// The slide animation will animate from/to the parent elements boundaries.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideParentBound
pub struct ModifiersBuilders_SlideParentBound(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentBound with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentBound with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideParentBound(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentBound with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound")
}

///|
pub impl Eq for ModifiersBuilders_SlideParentBound with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideParentBound with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideParentBound with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideParentBound with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideParentBound with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SlideParentBound with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_SlideParentBound with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideParentBound with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideParentBound",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideParentBound with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SlideParentBound {
  fn as_modifiers_builders_slide_parent_bound(Self) -> ModifiersBuilders_SlideParentBound
}

///|
pub impl IsModifiersBuilders_SlideParentBound for ModifiersBuilders_SlideParentBound with fn as_modifiers_builders_slide_parent_bound(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideParentBound with IsModifiersBuilders_SlideParentBound::{
  as_modifiers_builders_slide_parent_bound,
}

///|
pub impl IsModifiersBuilders_SlideBound for ModifiersBuilders_SlideParentBound with fn as_modifiers_builders_slide_bound(
  self,
) {
  ModifiersBuilders_SlideBound::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideParentBound with IsModifiersBuilders_SlideBound::{
  as_modifiers_builders_slide_bound,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideParentBound with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideParentBound with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_slide_parent_bound__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound#getFingerprint()>
pub fn ModifiersBuilders_SlideParentBound::fingerprint(
  self : ModifiersBuilders_SlideParentBound,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_slide_parent_bound__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_slide_parent_bound__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/ModifiersProto$SlideParentBound;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$SlideParentBound;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound#fromProto(androidx.wear.protolayout.proto.ModifiersProto.SlideParentBound,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_SlideParentBound,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_SlideParentBound::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_SlideParentBound {
  let args = m_modifiers_builders_slide_parent_bound__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_slide_parent_bound().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_slide_parent_bound__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_slide_parent_bound__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideParentBound::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideParentBound::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_parent_bound__snap_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound", b"getSnapTo",
  b"()I", false,
)

///|
/// Gets the snap options to use when sliding using parent boundaries.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound#getSnapTo()>
pub fn ModifiersBuilders_SlideParentBound::snap_to(
  self : ModifiersBuilders_SlideParentBound,
) -> Int32 {
  let value = m_modifiers_builders_slide_parent_bound__snap_to.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_modifiers_builders_slide_parent_bound__to_slide_bound_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound", b"toSlideBoundProto",
  b"()Landroidx/wear/protolayout/proto/ModifiersProto$SlideBound;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound#toSlideBoundProto()>
pub fn ModifiersBuilders_SlideParentBound::to_slide_bound_proto(
  self : ModifiersBuilders_SlideParentBound,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_SlideBound {
  let value = m_modifiers_builders_slide_parent_bound__to_slide_bound_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_SlideBound::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_SlideBound::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_parent_bound__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound#toString()>
pub fn ModifiersBuilders_SlideParentBound::to_string_(
  self : ModifiersBuilders_SlideParentBound,
) -> String {
  let value = m_modifiers_builders_slide_parent_bound__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideParentBound::cast(
  obj : T,
) -> ModifiersBuilders_SlideParentBound? {
  @JniRuntime.cast(obj.as_jobject())
}
