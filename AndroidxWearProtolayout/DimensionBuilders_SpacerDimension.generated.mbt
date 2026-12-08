///|
/// Interface defining a dimension that can be applied to a spacer.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.SpacerDimension>
/// java: androidx.wear.protolayout.DimensionBuilders$SpacerDimension
pub struct DimensionBuilders_SpacerDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_SpacerDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_SpacerDimension with fn from_jobject(
  obj,
) {
  DimensionBuilders_SpacerDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_SpacerDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$SpacerDimension")
}

///|
pub impl Eq for DimensionBuilders_SpacerDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_SpacerDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_SpacerDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_SpacerDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_SpacerDimension with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_SpacerDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_SpacerDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_SpacerDimension with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_SpacerDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_SpacerDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_SpacerDimension {
  fn as_dimension_builders_spacer_dimension(Self) -> DimensionBuilders_SpacerDimension
}

///|
pub impl IsDimensionBuilders_SpacerDimension for DimensionBuilders_SpacerDimension with fn as_dimension_builders_spacer_dimension(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_SpacerDimension with IsDimensionBuilders_SpacerDimension::{
  as_dimension_builders_spacer_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_SpacerDimension with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_SpacerDimension with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_spacer_dimension__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$SpacerDimension", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.SpacerDimension#getFingerprint()>
pub fn DimensionBuilders_SpacerDimension::fingerprint(
  self : DimensionBuilders_SpacerDimension,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_spacer_dimension__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_spacer_dimension__to_spacer_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$SpacerDimension", b"toSpacerDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$SpacerDimension;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.SpacerDimension#toSpacerDimensionProto()>
pub fn DimensionBuilders_SpacerDimension::to_spacer_dimension_proto(
  self : DimensionBuilders_SpacerDimension,
) -> @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension {
  let value = m_dimension_builders_spacer_dimension__to_spacer_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_SpacerDimension::cast(
  obj : T,
) -> DimensionBuilders_SpacerDimension? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DimensionBuilders$SpacerDimension`.
pub fn DimensionBuilders_SpacerDimension::implement(
  to_spacer_dimension_proto~ : () -> @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> DimensionBuilders_SpacerDimension raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DimensionBuilders$SpacerDimension"],
    (__sig, _args) => {
      if __sig ==
        "toSpacerDimensionProto()Landroidx/wear/protolayout/proto/DimensionProto$SpacerDimension;" {
        Some(to_spacer_dimension_proto().as_jobject())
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
  DimensionBuilders_SpacerDimension::from_jobject(__proxy)
}
