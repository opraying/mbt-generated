///|
/// Builder for `Resources`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.Resources.Builder>
/// java: androidx.wear.protolayout.ResourceBuilders$Resources$Builder
pub struct ResourceBuilders_Resources_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_Resources_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_Resources_Builder with fn from_jobject(
  obj,
) {
  ResourceBuilders_Resources_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_Resources_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ResourceBuilders$Resources$Builder")
}

///|
pub impl Eq for ResourceBuilders_Resources_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_Resources_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_Resources_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_Resources_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_Resources_Builder with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders_Resources_Builder with Hash::{hash_combine, hash}

///|
pub extend ResourceBuilders_Resources_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders_Resources_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_Resources_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_Resources_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders_Resources_Builder {
  fn as_resource_builders_resources_builder(Self) -> ResourceBuilders_Resources_Builder
}

///|
pub impl IsResourceBuilders_Resources_Builder for ResourceBuilders_Resources_Builder with fn as_resource_builders_resources_builder(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_Resources_Builder with IsResourceBuilders_Resources_Builder::{
  as_resource_builders_resources_builder,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_Resources_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_Resources_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_resources_builder__add_id_to_image_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$Resources$Builder", b"addIdToImageMapping",
  b"(Ljava/lang/String;Landroidx/wear/protolayout/ResourceBuilders$ImageResource;)Landroidx/wear/protolayout/ResourceBuilders$Resources$Builder;",
  false,
)

///|
/// Adds an entry into a map of resource_ids to images, which can be used by layouts.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.Resources.Builder#addIdToImageMapping(java.lang.String,%20androidx.wear.protolayout.ResourceBuilders.ImageResource)>
pub fn[T : IsResourceBuilders_ImageResource] ResourceBuilders_Resources_Builder::add_id_to_image_mapping(
  self : ResourceBuilders_Resources_Builder,
  id : String,
  image : T,
) -> ResourceBuilders_Resources_Builder {
  let args = m_resource_builders_resources_builder__add_id_to_image_mapping.borrow_args(
    2,
  )
  args.set_string(0, id)
  let held1 = image.as_resource_builders_image_resource().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_builders_resources_builder__add_id_to_image_mapping.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_resource_builders_resources_builder__add_id_to_image_mapping.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_Resources_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_Resources_Builder::from_jobject(obj)
  }
}

///|
let m_resource_builders_resources_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$Resources$Builder", b"build", b"()Landroidx/wear/protolayout/ResourceBuilders$Resources;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.Resources.Builder#build()>
pub fn ResourceBuilders_Resources_Builder::build(
  self : ResourceBuilders_Resources_Builder,
) -> ResourceBuilders_Resources {
  let value = m_resource_builders_resources_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ResourceBuilders_Resources::from_jobject(obj)
  }
}

///|
let m_resource_builders_resources_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$Resources$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.Resources.Builder#Builder()>
pub fn ResourceBuilders_Resources_Builder::new() -> ResourceBuilders_Resources_Builder {
  let made = m_resource_builders_resources_builder__new.invoke_new_0()
  match made {
    Some(obj) => ResourceBuilders_Resources_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_Resources_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_resource_builders_resources_builder__set_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$Resources$Builder", b"setVersion",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/ResourceBuilders$Resources$Builder;",
  false,
)

///|
/// Sets the version of this `Resources` instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.Resources.Builder#setVersion(java.lang.String)>
pub fn ResourceBuilders_Resources_Builder::set_version(
  self : ResourceBuilders_Resources_Builder,
  version : String,
) -> ResourceBuilders_Resources_Builder {
  let args = m_resource_builders_resources_builder__set_version.borrow_args(1)
  args.set_string(0, version)
  let value = m_resource_builders_resources_builder__set_version.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_resource_builders_resources_builder__set_version.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_Resources_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_Resources_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_Resources_Builder::cast(
  obj : T,
) -> ResourceBuilders_Resources_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
