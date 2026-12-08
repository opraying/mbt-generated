///|
/// A non-seekable animated image resource that maps to an Android drawable by resource ID.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId>
/// java: androidx.wear.protolayout.ResourceBuilders$AndroidAnimatedImageResourceByResId
pub struct ResourceBuilders_AndroidAnimatedImageResourceByResId(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn from_jobject(
  obj,
) {
  ResourceBuilders_AndroidAnimatedImageResourceByResId(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId",
  )
}

///|
pub impl Eq for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_AndroidAnimatedImageResourceByResId",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceBuilders_AndroidAnimatedImageResourceByResId {
  fn as_resource_builders_android_animated_image_resource_by_res_id(Self) -> ResourceBuilders_AndroidAnimatedImageResourceByResId
}

///|
pub impl IsResourceBuilders_AndroidAnimatedImageResourceByResId for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn as_resource_builders_android_animated_image_resource_by_res_id(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId with IsResourceBuilders_AndroidAnimatedImageResourceByResId::{
  as_resource_builders_android_animated_image_resource_by_res_id,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_AndroidAnimatedImageResourceByResId with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id__animated_image_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId",
  b"getAnimatedImageFormat", b"()I", false,
)

///|
/// Gets the format for the animated image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId#getAnimatedImageFormat()>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId::animated_image_format(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId,
) -> Int32 {
  let value = m_resource_builders_android_animated_image_resource_by_res_id__animated_image_format.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId",
  b"fromProto", b"(Landroidx/wear/protolayout/proto/ResourceProto$AndroidAnimatedImageResourceByResId;)Landroidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId#fromProto(androidx.wear.protolayout.proto.ResourceProto.AndroidAnimatedImageResourceByResId)>
pub fn[
  T : @AndroidxWearProtolayoutProto.IsResourceProto_AndroidAnimatedImageResourceByResId,
] ResourceBuilders_AndroidAnimatedImageResourceByResId::from_proto(
  proto : T,
) -> ResourceBuilders_AndroidAnimatedImageResourceByResId {
  let value = m_resource_builders_android_animated_image_resource_by_res_id__from_proto.invoke_static_obj_obj(
    proto
    .as_resource_proto_android_animated_image_resource_by_res_id()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidAnimatedImageResourceByResId::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidAnimatedImageResourceByResId::from_jobject(obj)
  }
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id__resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId",
  b"getResourceId", b"()I", false,
)

///|
/// Gets the Android resource ID, e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId#getResourceId()>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId::resource_id(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId,
) -> Int32 {
  let value = m_resource_builders_android_animated_image_resource_by_res_id__resource_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id__start_trigger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId",
  b"getStartTrigger", b"()Landroidx/wear/protolayout/TriggerBuilders$Trigger;", false,
)

///|
/// Gets the trigger to start the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId#getStartTrigger()>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId::start_trigger(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId,
) -> TriggerBuilders_Trigger? {
  let value = m_resource_builders_android_animated_image_resource_by_res_id__start_trigger.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TriggerBuilders_Trigger::from_jobject(obj))
  }
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId",
  b"toProto", b"()Landroidx/wear/protolayout/proto/ResourceProto$AndroidAnimatedImageResourceByResId;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId#toProto()>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId::to_proto(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId,
) -> @AndroidxWearProtolayoutProto.ResourceProto_AndroidAnimatedImageResourceByResId {
  let value = m_resource_builders_android_animated_image_resource_by_res_id__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ResourceProto_AndroidAnimatedImageResourceByResId::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ResourceProto_AndroidAnimatedImageResourceByResId::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId#toString()>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId::to_string_(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId,
) -> String {
  let value = m_resource_builders_android_animated_image_resource_by_res_id__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_AndroidAnimatedImageResourceByResId::cast(
  obj : T,
) -> ResourceBuilders_AndroidAnimatedImageResourceByResId? {
  @JniRuntime.cast(obj.as_jobject())
}
