///|
/// An image resource whose data is fully inlined, with no dependency on a system or app resource.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource>
/// java: androidx.wear.protolayout.ResourceBuilders$InlineImageResource
pub struct ResourceBuilders_InlineImageResource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_InlineImageResource with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_InlineImageResource with fn from_jobject(
  obj,
) {
  ResourceBuilders_InlineImageResource(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_InlineImageResource with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource")
}

///|
pub impl Eq for ResourceBuilders_InlineImageResource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_InlineImageResource with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_InlineImageResource with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_InlineImageResource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_InlineImageResource with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders_InlineImageResource with Hash::{hash_combine, hash}

///|
pub extend ResourceBuilders_InlineImageResource with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders_InlineImageResource with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_InlineImageResource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_InlineImageResource with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders_InlineImageResource {
  fn as_resource_builders_inline_image_resource(Self) -> ResourceBuilders_InlineImageResource
}

///|
pub impl IsResourceBuilders_InlineImageResource for ResourceBuilders_InlineImageResource with fn as_resource_builders_inline_image_resource(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_InlineImageResource with IsResourceBuilders_InlineImageResource::{
  as_resource_builders_inline_image_resource,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_InlineImageResource with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_InlineImageResource with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_inline_image_resource__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource", b"getData",
  b"()[B", false,
)

///|
/// Gets the byte array representing the image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource#getData()>
pub fn ResourceBuilders_InlineImageResource::data(
  self : ResourceBuilders_InlineImageResource,
) -> @JniRuntime.JByteArray {
  let value = m_resource_builders_inline_image_resource__data.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_resource_builders_inline_image_resource__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource", b"getFormat",
  b"()I", false,
)

///|
/// Gets the format of the byte array data representing the image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource#getFormat()>
pub fn ResourceBuilders_InlineImageResource::format(
  self : ResourceBuilders_InlineImageResource,
) -> Int32 {
  let value = m_resource_builders_inline_image_resource__format.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_resource_builders_inline_image_resource__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/ResourceProto$InlineImageResource;)Landroidx/wear/protolayout/ResourceBuilders$InlineImageResource;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource#fromProto(androidx.wear.protolayout.proto.ResourceProto.InlineImageResource)>
pub fn[T : @AndroidxWearProtolayoutProto.IsResourceProto_InlineImageResource] ResourceBuilders_InlineImageResource::from_proto(
  proto : T,
) -> ResourceBuilders_InlineImageResource {
  let value = m_resource_builders_inline_image_resource__from_proto.invoke_static_obj_obj(
    proto.as_resource_proto_inline_image_resource().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_InlineImageResource::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_InlineImageResource::from_jobject(obj)
  }
}

///|
let m_resource_builders_inline_image_resource__height_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource", b"getHeightPx",
  b"()I", false,
)

///|
/// Gets the native height of the image, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource#getHeightPx()>
pub fn ResourceBuilders_InlineImageResource::height_px(
  self : ResourceBuilders_InlineImageResource,
) -> Int32 {
  let value = m_resource_builders_inline_image_resource__height_px.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_resource_builders_inline_image_resource__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource", b"toProto",
  b"()Landroidx/wear/protolayout/proto/ResourceProto$InlineImageResource;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource#toProto()>
pub fn ResourceBuilders_InlineImageResource::to_proto(
  self : ResourceBuilders_InlineImageResource,
) -> @AndroidxWearProtolayoutProto.ResourceProto_InlineImageResource {
  let value = m_resource_builders_inline_image_resource__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ResourceProto_InlineImageResource::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ResourceProto_InlineImageResource::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_inline_image_resource__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource#toString()>
pub fn ResourceBuilders_InlineImageResource::to_string_(
  self : ResourceBuilders_InlineImageResource,
) -> String {
  let value = m_resource_builders_inline_image_resource__to_string_.invoke_string_0(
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
let m_resource_builders_inline_image_resource__width_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource", b"getWidthPx",
  b"()I", false,
)

///|
/// Gets the native width of the image, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource#getWidthPx()>
pub fn ResourceBuilders_InlineImageResource::width_px(
  self : ResourceBuilders_InlineImageResource,
) -> Int32 {
  let value = m_resource_builders_inline_image_resource__width_px.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_InlineImageResource::cast(
  obj : T,
) -> ResourceBuilders_InlineImageResource? {
  @JniRuntime.cast(obj.as_jobject())
}
