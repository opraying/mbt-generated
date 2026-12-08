///|
/// Interface defining a dimension that can be applied to a container.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ContainerDimension>
/// java: androidx.wear.protolayout.DimensionBuilders$ContainerDimension
pub struct DimensionBuilders_ContainerDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ContainerDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ContainerDimension with fn from_jobject(
  obj,
) {
  DimensionBuilders_ContainerDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ContainerDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$ContainerDimension")
}

///|
pub impl Eq for DimensionBuilders_ContainerDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ContainerDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ContainerDimension with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ContainerDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ContainerDimension with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_ContainerDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_ContainerDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_ContainerDimension with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ContainerDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ContainerDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_ContainerDimension {
  fn as_dimension_builders_container_dimension(Self) -> DimensionBuilders_ContainerDimension
}

///|
pub impl IsDimensionBuilders_ContainerDimension for DimensionBuilders_ContainerDimension with fn as_dimension_builders_container_dimension(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ContainerDimension with IsDimensionBuilders_ContainerDimension::{
  as_dimension_builders_container_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ContainerDimension with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ContainerDimension with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_container_dimension__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ContainerDimension", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ContainerDimension#getFingerprint()>
pub fn DimensionBuilders_ContainerDimension::fingerprint(
  self : DimensionBuilders_ContainerDimension,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_container_dimension__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_container_dimension__to_container_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ContainerDimension", b"toContainerDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ContainerDimension;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ContainerDimension#toContainerDimensionProto()>
pub fn DimensionBuilders_ContainerDimension::to_container_dimension_proto(
  self : DimensionBuilders_ContainerDimension,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension {
  let value = m_dimension_builders_container_dimension__to_container_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ContainerDimension::cast(
  obj : T,
) -> DimensionBuilders_ContainerDimension? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DimensionBuilders$ContainerDimension`.
pub fn DimensionBuilders_ContainerDimension::implement(
  to_container_dimension_proto~ : () -> @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> DimensionBuilders_ContainerDimension raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DimensionBuilders$ContainerDimension"],
    (__sig, _args) => {
      if __sig ==
        "toContainerDimensionProto()Landroidx/wear/protolayout/proto/DimensionProto$ContainerDimension;" {
        Some(to_container_dimension_proto().as_jobject())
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
  DimensionBuilders_ContainerDimension::from_jobject(__proxy)
}
