///|
/// Interface defining a dimension that can be applied to a pivot location for scale and rotate transformations.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.PivotDimension>
/// java: androidx.wear.protolayout.DimensionBuilders$PivotDimension
pub struct DimensionBuilders_PivotDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_PivotDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_PivotDimension with fn from_jobject(
  obj,
) {
  DimensionBuilders_PivotDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_PivotDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$PivotDimension")
}

///|
pub impl Eq for DimensionBuilders_PivotDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_PivotDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_PivotDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_PivotDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_PivotDimension with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_PivotDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_PivotDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_PivotDimension with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_PivotDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_PivotDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_PivotDimension {
  fn as_dimension_builders_pivot_dimension(Self) -> DimensionBuilders_PivotDimension
}

///|
pub impl IsDimensionBuilders_PivotDimension for DimensionBuilders_PivotDimension with fn as_dimension_builders_pivot_dimension(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_PivotDimension with IsDimensionBuilders_PivotDimension::{
  as_dimension_builders_pivot_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_PivotDimension with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_PivotDimension with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_pivot_dimension__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$PivotDimension", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.PivotDimension#getFingerprint()>
pub fn DimensionBuilders_PivotDimension::fingerprint(
  self : DimensionBuilders_PivotDimension,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_pivot_dimension__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_pivot_dimension__to_pivot_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$PivotDimension", b"toPivotDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$PivotDimension;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.PivotDimension#toPivotDimensionProto()>
pub fn DimensionBuilders_PivotDimension::to_pivot_dimension_proto(
  self : DimensionBuilders_PivotDimension,
) -> @AndroidxWearProtolayoutProto.DimensionProto_PivotDimension {
  let value = m_dimension_builders_pivot_dimension__to_pivot_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_PivotDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_PivotDimension::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_PivotDimension::cast(
  obj : T,
) -> DimensionBuilders_PivotDimension? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DimensionBuilders$PivotDimension`.
pub fn DimensionBuilders_PivotDimension::implement(
  to_pivot_dimension_proto~ : () -> @AndroidxWearProtolayoutProto.DimensionProto_PivotDimension raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> DimensionBuilders_PivotDimension raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DimensionBuilders$PivotDimension"],
    (__sig, _args) => {
      if __sig ==
        "toPivotDimensionProto()Landroidx/wear/protolayout/proto/DimensionProto$PivotDimension;" {
        Some(to_pivot_dimension_proto().as_jobject())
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
  DimensionBuilders_PivotDimension::from_jobject(__proxy)
}
