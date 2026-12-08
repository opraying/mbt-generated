///|
/// Builder for `ImageResource`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource.Builder>
/// java: androidx.wear.tiles.ResourceBuilders$ImageResource$Builder
pub struct ResourceBuilders_ImageResource_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageResource_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageResource_Builder with fn from_jobject(
  obj,
) {
  ResourceBuilders_ImageResource_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageResource_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourceBuilders$ImageResource$Builder")
}

///|
pub impl Eq for ResourceBuilders_ImageResource_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_ImageResource_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_ImageResource_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_ImageResource_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_ImageResource_Builder with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders_ImageResource_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_ImageResource_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders_ImageResource_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_ImageResource_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_ImageResource_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders_ImageResource_Builder {
  fn as_resource_builders_image_resource_builder(Self) -> ResourceBuilders_ImageResource_Builder
}

///|
pub impl IsResourceBuilders_ImageResource_Builder for ResourceBuilders_ImageResource_Builder with fn as_resource_builders_image_resource_builder(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_ImageResource_Builder with IsResourceBuilders_ImageResource_Builder::{
  as_resource_builders_image_resource_builder,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_ImageResource_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_ImageResource_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_image_resource_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$ImageResource$Builder", b"build", b"()Landroidx/wear/tiles/ResourceBuilders$ImageResource;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource.Builder#build()>
pub fn ResourceBuilders_ImageResource_Builder::build(
  self : ResourceBuilders_ImageResource_Builder,
) -> ResourceBuilders_ImageResource {
  let value = m_resource_builders_image_resource_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_ImageResource::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ResourceBuilders_ImageResource::from_jobject(obj)
  }
}

///|
let m_resource_builders_image_resource_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$ImageResource$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource.Builder#Builder()>
pub fn ResourceBuilders_ImageResource_Builder::new() -> ResourceBuilders_ImageResource_Builder {
  let made = m_resource_builders_image_resource_builder__new.invoke_new_0()
  match made {
    Some(obj) => ResourceBuilders_ImageResource_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_ImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_resource_builders_image_resource_builder__set_android_resource_by_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$ImageResource$Builder", b"setAndroidResourceByResId",
  b"(Landroidx/wear/tiles/ResourceBuilders$AndroidImageResourceByResId;)Landroidx/wear/tiles/ResourceBuilders$ImageResource$Builder;",
  false,
)

///|
/// Sets an image resource that maps to an Android drawable by resource ID.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource.Builder#setAndroidResourceByResId(androidx.wear.tiles.ResourceBuilders.AndroidImageResourceByResId)>
pub fn[T : IsResourceBuilders_AndroidImageResourceByResId] ResourceBuilders_ImageResource_Builder::set_android_resource_by_res_id(
  self : ResourceBuilders_ImageResource_Builder,
  android_resource_by_res_id : T,
) -> ResourceBuilders_ImageResource_Builder {
  let value = m_resource_builders_image_resource_builder__set_android_resource_by_res_id.invoke_obj_obj(
    self.0,
    android_resource_by_res_id
    .as_resource_builders_android_image_resource_by_res_id()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_ImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_ImageResource_Builder::from_jobject(obj)
  }
}

///|
let m_resource_builders_image_resource_builder__set_inline_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$ImageResource$Builder", b"setInlineResource",
  b"(Landroidx/wear/tiles/ResourceBuilders$InlineImageResource;)Landroidx/wear/tiles/ResourceBuilders$ImageResource$Builder;",
  false,
)

///|
/// Sets an image resource that contains the image data inline.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource.Builder#setInlineResource(androidx.wear.tiles.ResourceBuilders.InlineImageResource)>
pub fn[T : IsResourceBuilders_InlineImageResource] ResourceBuilders_ImageResource_Builder::set_inline_resource(
  self : ResourceBuilders_ImageResource_Builder,
  inline_resource : T,
) -> ResourceBuilders_ImageResource_Builder {
  let value = m_resource_builders_image_resource_builder__set_inline_resource.invoke_obj_obj(
    self.0,
    inline_resource.as_resource_builders_inline_image_resource().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_ImageResource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_ImageResource_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_ImageResource_Builder::cast(
  obj : T,
) -> ResourceBuilders_ImageResource_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
