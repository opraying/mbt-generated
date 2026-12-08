///|
/// Interface defining the boundary that a Slide animation will use for start/end.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideBound>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideBound
pub struct ModifiersBuilders_SlideBound(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideBound with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideBound with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideBound(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideBound with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideBound")
}

///|
pub impl Eq for ModifiersBuilders_SlideBound with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideBound with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideBound with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideBound with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideBound with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SlideBound with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_SlideBound with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideBound with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideBound",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideBound with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SlideBound {
  fn as_modifiers_builders_slide_bound(Self) -> ModifiersBuilders_SlideBound
}

///|
pub impl IsModifiersBuilders_SlideBound for ModifiersBuilders_SlideBound with fn as_modifiers_builders_slide_bound(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideBound with IsModifiersBuilders_SlideBound::{
  as_modifiers_builders_slide_bound,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideBound with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideBound with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_slide_bound__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideBound", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideBound#getFingerprint()>
pub fn ModifiersBuilders_SlideBound::fingerprint(
  self : ModifiersBuilders_SlideBound,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_slide_bound__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_slide_bound__to_slide_bound_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideBound", b"toSlideBoundProto",
  b"()Landroidx/wear/protolayout/proto/ModifiersProto$SlideBound;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideBound#toSlideBoundProto()>
pub fn ModifiersBuilders_SlideBound::to_slide_bound_proto(
  self : ModifiersBuilders_SlideBound,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_SlideBound {
  let value = m_modifiers_builders_slide_bound__to_slide_bound_proto.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideBound::cast(
  obj : T,
) -> ModifiersBuilders_SlideBound? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ModifiersBuilders$SlideBound`.
pub fn ModifiersBuilders_SlideBound::implement(
  to_slide_bound_proto~ : () -> @AndroidxWearProtolayoutProto.ModifiersProto_SlideBound raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> ModifiersBuilders_SlideBound raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ModifiersBuilders$SlideBound"],
    (__sig, _args) => {
      if __sig ==
        "toSlideBoundProto()Landroidx/wear/protolayout/proto/ModifiersProto$SlideBound;" {
        Some(to_slide_bound_proto().as_jobject())
      } else if __sig ==
        "getFingerprint()Landroidx/wear/protolayout/expression/Fingerprint;" {
        match fingerprint {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  ModifiersBuilders_SlideBound::from_jobject(__proxy)
}
