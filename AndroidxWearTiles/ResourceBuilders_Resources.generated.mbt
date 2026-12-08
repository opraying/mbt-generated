///|
/// The resources for a layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.Resources>
/// java: androidx.wear.tiles.ResourceBuilders$Resources
pub struct ResourceBuilders_Resources(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_Resources with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_Resources with fn from_jobject(
  obj,
) {
  ResourceBuilders_Resources(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_Resources with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourceBuilders$Resources")
}

///|
pub impl Eq for ResourceBuilders_Resources with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_Resources with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_Resources with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_Resources with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_Resources with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders_Resources with Hash::{hash_combine, hash}

///|
pub extend ResourceBuilders_Resources with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders_Resources with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceBuilders_Resources",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_Resources with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders_Resources {
  fn as_resource_builders_resources(Self) -> ResourceBuilders_Resources
}

///|
pub impl IsResourceBuilders_Resources for ResourceBuilders_Resources with fn as_resource_builders_resources(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_Resources with IsResourceBuilders_Resources::{
  as_resource_builders_resources,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_Resources with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_Resources with @JavaLang.IsObject::{as_object}

///|
let m_resource_builders_resources__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$Resources", b"fromByteArray", b"([B)Landroidx/wear/tiles/ResourceBuilders$Resources;",
  true,
)

///|
/// Converts from byte array representation.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.Resources#fromByteArray(byte[])>
pub fn ResourceBuilders_Resources::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> ResourceBuilders_Resources? {
  let value = m_resource_builders_resources__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ResourceBuilders_Resources::from_jobject(obj))
  }
}

///|
let m_resource_builders_resources__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$Resources", b"fromProto", b"(Landroidx/wear/protolayout/proto/ResourceProto$Resources;)Landroidx/wear/tiles/ResourceBuilders$Resources;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.Resources#fromProto(androidx.wear.protolayout.proto.ResourceProto.Resources)>
pub fn[T : @AndroidxWearProtolayoutProto.IsResourceProto_Resources] ResourceBuilders_Resources::from_proto(
  proto : T,
) -> ResourceBuilders_Resources {
  let value = m_resource_builders_resources__from_proto.invoke_static_obj_obj(
    proto.as_resource_proto_resources().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ResourceBuilders_Resources::from_jobject(obj)
  }
}

///|
let m_resource_builders_resources__id_to_image_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$Resources", b"getIdToImageMapping", b"()Ljava/util/Map;",
  false,
)

///|
/// Gets a map of resource_ids to images, which can be used by layouts.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Landroidx/wear/tiles/ResourceBuilders$ImageResource;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.Resources#getIdToImageMapping()>
pub fn ResourceBuilders_Resources::id_to_image_mapping(
  self : ResourceBuilders_Resources,
) -> @JavaUtil.Map[@JavaLang.JString, ResourceBuilders_ImageResource] {
  let value = m_resource_builders_resources__id_to_image_mapping.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_resource_builders_resources__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$Resources", b"toByteArray", b"()[B", false,
)

///|
/// Converts to byte array representation.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.Resources#toByteArray()>
pub fn ResourceBuilders_Resources::to_byte_array(
  self : ResourceBuilders_Resources,
) -> @JniRuntime.JByteArray {
  let value = m_resource_builders_resources__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_resource_builders_resources__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$Resources", b"toProto", b"()Landroidx/wear/protolayout/proto/ResourceProto$Resources;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.Resources#toProto()>
pub fn ResourceBuilders_Resources::to_proto(
  self : ResourceBuilders_Resources,
) -> @AndroidxWearProtolayoutProto.ResourceProto_Resources {
  let value = m_resource_builders_resources__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ResourceProto_Resources::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ResourceProto_Resources::from_jobject(obj)
  }
}

///|
let m_resource_builders_resources__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$Resources", b"getVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the version of this `Resources` instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.Resources#getVersion()>
pub fn ResourceBuilders_Resources::version(
  self : ResourceBuilders_Resources,
) -> String {
  let value = m_resource_builders_resources__version.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_Resources::cast(
  obj : T,
) -> ResourceBuilders_Resources? {
  @JniRuntime.cast(obj.as_jobject())
}
