///|
/// A seekable animated image resource that maps to an Android drawable by resource ID.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId>
/// java: androidx.wear.protolayout.ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId
pub struct ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn from_jobject(
  obj,
) {
  ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId",
  )
}

///|
pub impl Eq for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceBuilders_AndroidSeekableAnimatedImageResourceByResId {
  fn as_resource_builders_android_seekable_animated_image_resource_by_res_id(
    Self,
  ) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId
}

///|
pub impl IsResourceBuilders_AndroidSeekableAnimatedImageResourceByResId for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn as_resource_builders_android_seekable_animated_image_resource_by_res_id(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with IsResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::{
  as_resource_builders_android_seekable_animated_image_resource_by_res_id,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id__animated_image_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId",
  b"getAnimatedImageFormat", b"()I", false,
)

///|
/// Gets the format for the animated image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId#getAnimatedImageFormat()>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::animated_image_format(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId,
) -> Int32 {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id__animated_image_format.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId",
  b"fromProto", b"(Landroidx/wear/protolayout/proto/ResourceProto$AndroidSeekableAnimatedImageResourceByResId;)Landroidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId#fromProto(androidx.wear.protolayout.proto.ResourceProto.AndroidSeekableAnimatedImageResourceByResId)>
pub fn[
  T : @AndroidxWearProtolayoutProto.IsResourceProto_AndroidSeekableAnimatedImageResourceByResId,
] ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::from_proto(
  proto : T,
) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id__from_proto.invoke_static_obj_obj(
    proto
    .as_resource_proto_android_seekable_animated_image_resource_by_res_id()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId",
  b"getProgress", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Gets a `androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat`, normally transformed from certain states with the data binding pipeline to control the progress of the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId#getProgress()>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::progress(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat? {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id__progress.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id__resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId",
  b"getResourceId", b"()I", false,
)

///|
/// Gets the Android resource ID, e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId#getResourceId()>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::resource_id(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId,
) -> Int32 {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id__resource_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId",
  b"toProto", b"()Landroidx/wear/protolayout/proto/ResourceProto$AndroidSeekableAnimatedImageResourceByResId;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId#toProto()>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::to_proto(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId,
) -> @AndroidxWearProtolayoutProto.ResourceProto_AndroidSeekableAnimatedImageResourceByResId {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ResourceProto_AndroidSeekableAnimatedImageResourceByResId::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ResourceProto_AndroidSeekableAnimatedImageResourceByResId::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId#toString()>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::to_string_(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId,
) -> String {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::cast(
  obj : T,
) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId? {
  @JniRuntime.cast(obj.as_jobject())
}
