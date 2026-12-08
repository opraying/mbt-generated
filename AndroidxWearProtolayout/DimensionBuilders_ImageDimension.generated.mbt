///|
/// Interface defining a dimension that can be applied to an image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ImageDimension>
/// java: androidx.wear.protolayout.DimensionBuilders$ImageDimension
pub struct DimensionBuilders_ImageDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ImageDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ImageDimension with fn from_jobject(
  obj,
) {
  DimensionBuilders_ImageDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ImageDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$ImageDimension")
}

///|
pub impl Eq for DimensionBuilders_ImageDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ImageDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ImageDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ImageDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ImageDimension with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_ImageDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_ImageDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_ImageDimension with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ImageDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ImageDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_ImageDimension {
  fn as_dimension_builders_image_dimension(Self) -> DimensionBuilders_ImageDimension
}

///|
pub impl IsDimensionBuilders_ImageDimension for DimensionBuilders_ImageDimension with fn as_dimension_builders_image_dimension(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ImageDimension with IsDimensionBuilders_ImageDimension::{
  as_dimension_builders_image_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ImageDimension with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ImageDimension with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_image_dimension__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ImageDimension", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ImageDimension#getFingerprint()>
pub fn DimensionBuilders_ImageDimension::fingerprint(
  self : DimensionBuilders_ImageDimension,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_image_dimension__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_image_dimension__to_image_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ImageDimension", b"toImageDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ImageDimension;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ImageDimension#toImageDimensionProto()>
pub fn DimensionBuilders_ImageDimension::to_image_dimension_proto(
  self : DimensionBuilders_ImageDimension,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension {
  let value = m_dimension_builders_image_dimension__to_image_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ImageDimension::cast(
  obj : T,
) -> DimensionBuilders_ImageDimension? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DimensionBuilders$ImageDimension`.
pub fn DimensionBuilders_ImageDimension::implement(
  to_image_dimension_proto~ : () -> @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> DimensionBuilders_ImageDimension raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DimensionBuilders$ImageDimension"],
    (__sig, _args) => {
      if __sig ==
        "toImageDimensionProto()Landroidx/wear/protolayout/proto/DimensionProto$ImageDimension;" {
        Some(to_image_dimension_proto().as_jobject())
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
  DimensionBuilders_ImageDimension::from_jobject(__proxy)
}
