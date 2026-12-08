///|
/// Builder for `InlineImageResource`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource.Builder>
/// java: androidx.wear.protolayout.ResourceBuilders$InlineImageResource$Builder
pub struct ResourceBuilders_InlineImageResource_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_InlineImageResource_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_InlineImageResource_Builder with fn from_jobject(
  obj,
) {
  ResourceBuilders_InlineImageResource_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_InlineImageResource_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder",
  )
}

///|
pub impl Eq for ResourceBuilders_InlineImageResource_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_InlineImageResource_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_InlineImageResource_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_InlineImageResource_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_InlineImageResource_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceBuilders_InlineImageResource_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_InlineImageResource_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceBuilders_InlineImageResource_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_InlineImageResource_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_InlineImageResource_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceBuilders_InlineImageResource_Builder {
  fn as_resource_builders_inline_image_resource_builder(Self) -> ResourceBuilders_InlineImageResource_Builder
}

///|
pub impl IsResourceBuilders_InlineImageResource_Builder for ResourceBuilders_InlineImageResource_Builder with fn as_resource_builders_inline_image_resource_builder(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_InlineImageResource_Builder with IsResourceBuilders_InlineImageResource_Builder::{
  as_resource_builders_inline_image_resource_builder,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_InlineImageResource_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_InlineImageResource_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_inline_image_resource_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder", b"build",
  b"()Landroidx/wear/protolayout/ResourceBuilders$InlineImageResource;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource.Builder#build()>
pub fn ResourceBuilders_InlineImageResource_Builder::build(
  self : ResourceBuilders_InlineImageResource_Builder,
) -> ResourceBuilders_InlineImageResource {
  let value = m_resource_builders_inline_image_resource_builder__build.invoke_obj_0(
    self.0,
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
let m_resource_builders_inline_image_resource_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource.Builder#Builder()>
pub fn ResourceBuilders_InlineImageResource_Builder::new() -> ResourceBuilders_InlineImageResource_Builder {
  let made = m_resource_builders_inline_image_resource_builder__new.invoke_new_0()
  match made {
    Some(obj) => ResourceBuilders_InlineImageResource_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_InlineImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_resource_builders_inline_image_resource_builder__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder", b"setData",
  b"([B)Landroidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder;",
  false,
)

///|
/// Sets the byte array representing the image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource.Builder#setData(byte[])>
pub fn ResourceBuilders_InlineImageResource_Builder::set_data(
  self : ResourceBuilders_InlineImageResource_Builder,
  data : @JniRuntime.JByteArray,
) -> ResourceBuilders_InlineImageResource_Builder {
  let value = m_resource_builders_inline_image_resource_builder__set_data.invoke_obj_obj(
    self.0,
    data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_InlineImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_InlineImageResource_Builder::from_jobject(obj)
  }
}

///|
let m_resource_builders_inline_image_resource_builder__set_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder", b"setFormat",
  b"(I)Landroidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder;",
  false,
)

///|
/// Sets the format of the byte array data representing the image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource.Builder#setFormat(int)>
pub fn ResourceBuilders_InlineImageResource_Builder::set_format(
  self : ResourceBuilders_InlineImageResource_Builder,
  format : Int32,
) -> ResourceBuilders_InlineImageResource_Builder {
  let value = m_resource_builders_inline_image_resource_builder__set_format.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_InlineImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_InlineImageResource_Builder::from_jobject(obj)
  }
}

///|
let m_resource_builders_inline_image_resource_builder__set_height_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder", b"setHeightPx",
  b"(I)Landroidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder;",
  false,
)

///|
/// Sets the native height of the image, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource.Builder#setHeightPx(int)>
pub fn ResourceBuilders_InlineImageResource_Builder::set_height_px(
  self : ResourceBuilders_InlineImageResource_Builder,
  height_px : Int32,
) -> ResourceBuilders_InlineImageResource_Builder {
  let value = m_resource_builders_inline_image_resource_builder__set_height_px.invoke_obj_i32(
    self.0,
    height_px,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_InlineImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_InlineImageResource_Builder::from_jobject(obj)
  }
}

///|
let m_resource_builders_inline_image_resource_builder__set_width_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder", b"setWidthPx",
  b"(I)Landroidx/wear/protolayout/ResourceBuilders$InlineImageResource$Builder;",
  false,
)

///|
/// Sets the native width of the image, in pixels.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.InlineImageResource.Builder#setWidthPx(int)>
pub fn ResourceBuilders_InlineImageResource_Builder::set_width_px(
  self : ResourceBuilders_InlineImageResource_Builder,
  width_px : Int32,
) -> ResourceBuilders_InlineImageResource_Builder {
  let value = m_resource_builders_inline_image_resource_builder__set_width_px.invoke_obj_i32(
    self.0,
    width_px,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_InlineImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_InlineImageResource_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_InlineImageResource_Builder::cast(
  obj : T,
) -> ResourceBuilders_InlineImageResource_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
