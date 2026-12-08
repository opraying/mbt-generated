///|
/// signature: Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<Landroidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder;Landroidx/wear/watchface/complications/data/PhotoImageComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData.Builder>
/// java: androidx.wear.watchface.complications.data.PhotoImageComplicationData$Builder
pub struct PhotoImageComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PhotoImageComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PhotoImageComplicationData_Builder with fn from_jobject(
  obj,
) {
  PhotoImageComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PhotoImageComplicationData_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder",
  )
}

///|
pub impl Eq for PhotoImageComplicationData_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PhotoImageComplicationData_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PhotoImageComplicationData_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PhotoImageComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PhotoImageComplicationData_Builder with Eq::{equal, not_equal}

///|
pub extend PhotoImageComplicationData_Builder with Hash::{hash_combine, hash}

///|
pub extend PhotoImageComplicationData_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PhotoImageComplicationData_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PhotoImageComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PhotoImageComplicationData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPhotoImageComplicationData_Builder {
  fn as_photo_image_complication_data_builder(Self) -> PhotoImageComplicationData_Builder
}

///|
pub impl IsPhotoImageComplicationData_Builder for PhotoImageComplicationData_Builder with fn as_photo_image_complication_data_builder(
  self,
) {
  self
}

///|
pub extend PhotoImageComplicationData_Builder with IsPhotoImageComplicationData_Builder::{
  as_photo_image_complication_data_builder,
}

///|
pub impl IsComplicationData_BaseBuilder for PhotoImageComplicationData_Builder with fn as_complication_data_base_builder(
  self,
) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend PhotoImageComplicationData_Builder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl @JavaLang.IsObject for PhotoImageComplicationData_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PhotoImageComplicationData_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_photo_image_complication_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/PhotoImageComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData.Builder#build()>
pub fn PhotoImageComplicationData_Builder::build(
  self : PhotoImageComplicationData_Builder,
) -> PhotoImageComplicationData {
  let value = m_photo_image_complication_data_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PhotoImageComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PhotoImageComplicationData::from_jobject(obj)
  }
}

///|
let m_photo_image_complication_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder",
  b"<init>", b"(Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData.Builder#Builder(android.graphics.drawable.Icon,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T0 : @AndroidGraphicsDrawable.IsIcon, T1 : IsComplicationText] PhotoImageComplicationData_Builder::new(
  photo_image : T0,
  content_description : T1,
) -> PhotoImageComplicationData_Builder {
  let args = m_photo_image_complication_data_builder__new.borrow_args(2)
  let held0 = photo_image.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = content_description.as_complication_text().as_jobject()
  args.set_obj(1, held1)
  let made = m_photo_image_complication_data_builder__new.invoke_new(args)
  m_photo_image_complication_data_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PhotoImageComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PhotoImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_photo_image_complication_data_builder__set_tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder",
  b"setTapAction", b"(Landroid/app/PendingIntent;)Landroidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData.Builder#setTapAction(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] PhotoImageComplicationData_Builder::set_tap_action(
  self : PhotoImageComplicationData_Builder,
  tap_action : T?,
) -> PhotoImageComplicationData_Builder {
  let held0 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_photo_image_complication_data_builder__set_tap_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PhotoImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PhotoImageComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_photo_image_complication_data_builder__set_valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder",
  b"setValidTimeRange", b"(Landroidx/wear/watchface/complications/data/TimeRange;)Landroidx/wear/watchface/complications/data/PhotoImageComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData.Builder#setValidTimeRange(androidx.wear.watchface.complications.data.TimeRange)>
pub fn[T : IsTimeRange] PhotoImageComplicationData_Builder::set_valid_time_range(
  self : PhotoImageComplicationData_Builder,
  valid_time_range : T?,
) -> PhotoImageComplicationData_Builder {
  let held0 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  let value = m_photo_image_complication_data_builder__set_valid_time_range.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PhotoImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PhotoImageComplicationData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PhotoImageComplicationData_Builder::cast(
  obj : T,
) -> PhotoImageComplicationData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PhotoImageComplicationData_Builder::set_data_source(
  self : PhotoImageComplicationData_Builder,
  data_source : T?,
) -> PhotoImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    PhotoImageComplicationData_Builder,
    PhotoImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_data_source(data_source)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn PhotoImageComplicationData_Builder::set_persistence_policy(
  self : PhotoImageComplicationData_Builder,
  persistence_policy : Int32,
) -> PhotoImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    PhotoImageComplicationData_Builder,
    PhotoImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_persistence_policy(persistence_policy)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn PhotoImageComplicationData_Builder::set_display_policy(
  self : PhotoImageComplicationData_Builder,
  display_policy : Int32,
) -> PhotoImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    PhotoImageComplicationData_Builder,
    PhotoImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_display_policy(display_policy)
}

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[T : IsPhotoImageComplicationData] PhotoImageComplicationData_Builder::set_dynamic_value_invalidation_fallback(
  self : PhotoImageComplicationData_Builder,
  fallback : T?,
) -> PhotoImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    PhotoImageComplicationData_Builder,
    PhotoImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_dynamic_value_invalidation_fallback(
    fallback.map(x => x.as_photo_image_complication_data()),
  )
}
