///|
/// Interface defining a dimension that can be applied to a androidx.wear.protolayout.LayoutElementBuilders.ExtensionLayoutElement} element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExtensionDimension>
/// java: androidx.wear.protolayout.DimensionBuilders$ExtensionDimension
pub struct DimensionBuilders_ExtensionDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExtensionDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExtensionDimension with fn from_jobject(
  obj,
) {
  DimensionBuilders_ExtensionDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExtensionDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$ExtensionDimension")
}

///|
pub impl Eq for DimensionBuilders_ExtensionDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ExtensionDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ExtensionDimension with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ExtensionDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ExtensionDimension with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_ExtensionDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_ExtensionDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_ExtensionDimension with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ExtensionDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ExtensionDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_ExtensionDimension {
  fn as_dimension_builders_extension_dimension(Self) -> DimensionBuilders_ExtensionDimension
}

///|
pub impl IsDimensionBuilders_ExtensionDimension for DimensionBuilders_ExtensionDimension with fn as_dimension_builders_extension_dimension(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ExtensionDimension with IsDimensionBuilders_ExtensionDimension::{
  as_dimension_builders_extension_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ExtensionDimension with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExtensionDimension with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_extension_dimension__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExtensionDimension", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExtensionDimension#getFingerprint()>
pub fn DimensionBuilders_ExtensionDimension::fingerprint(
  self : DimensionBuilders_ExtensionDimension,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_extension_dimension__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_extension_dimension__to_extension_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExtensionDimension", b"toExtensionDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ExtensionDimension;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExtensionDimension#toExtensionDimensionProto()>
pub fn DimensionBuilders_ExtensionDimension::to_extension_dimension_proto(
  self : DimensionBuilders_ExtensionDimension,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ExtensionDimension {
  let value = m_dimension_builders_extension_dimension__to_extension_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_ExtensionDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_ExtensionDimension::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ExtensionDimension::cast(
  obj : T,
) -> DimensionBuilders_ExtensionDimension? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DimensionBuilders$ExtensionDimension`.
pub fn DimensionBuilders_ExtensionDimension::implement(
  to_extension_dimension_proto~ : () -> @AndroidxWearProtolayoutProto.DimensionProto_ExtensionDimension raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> DimensionBuilders_ExtensionDimension raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DimensionBuilders$ExtensionDimension"],
    (__sig, _args) => {
      if __sig ==
        "toExtensionDimensionProto()Landroidx/wear/protolayout/proto/DimensionProto$ExtensionDimension;" {
        Some(to_extension_dimension_proto().as_jobject())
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
  DimensionBuilders_ExtensionDimension::from_jobject(__proxy)
}
