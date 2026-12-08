///|
/// Utilities to allow watch faces to launch the complication data source chooser.
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent>
/// java: androidx.wear.watchface.ComplicationDataSourceChooserIntent
pub struct ComplicationDataSourceChooserIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceChooserIntent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceChooserIntent with fn from_jobject(
  obj,
) {
  ComplicationDataSourceChooserIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceChooserIntent with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationDataSourceChooserIntent")
}

///|
pub impl Eq for ComplicationDataSourceChooserIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataSourceChooserIntent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataSourceChooserIntent with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataSourceChooserIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataSourceChooserIntent with Eq::{equal, not_equal}

///|
pub extend ComplicationDataSourceChooserIntent with Hash::{hash_combine, hash}

///|
pub extend ComplicationDataSourceChooserIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDataSourceChooserIntent with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationDataSourceChooserIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataSourceChooserIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDataSourceChooserIntent {
  fn as_complication_data_source_chooser_intent(Self) -> ComplicationDataSourceChooserIntent
}

///|
pub impl IsComplicationDataSourceChooserIntent for ComplicationDataSourceChooserIntent with fn as_complication_data_source_chooser_intent(
  self,
) {
  self
}

///|
pub extend ComplicationDataSourceChooserIntent with IsComplicationDataSourceChooserIntent::{
  as_complication_data_source_chooser_intent,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataSourceChooserIntent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataSourceChooserIntent with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_COMPLICATION_DENIED>
pub const ComplicationDataSourceChooserIntent_EXTRA_COMPLICATION_DENIED : String = "androidx.wear.watchface.complications.EXTRA_COMPLICATION_DENIED"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_COMPLICATION_ID>
pub const ComplicationDataSourceChooserIntent_EXTRA_COMPLICATION_ID : String = "android.support.wearable.complications.EXTRA_COMPLICATION_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_COMPLICATION_RATIONALE>
pub const ComplicationDataSourceChooserIntent_EXTRA_COMPLICATION_RATIONALE : String = "androidx.wear.watchface.complications.EXTRA_COMPLICATION_RATIONALE"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_PENDING_INTENT>
pub const ComplicationDataSourceChooserIntent_EXTRA_PENDING_INTENT : String = "android.support.wearable.complications.EXTRA_PENDING_INTENT"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_PROVIDER_INFO>
pub const ComplicationDataSourceChooserIntent_EXTRA_PROVIDER_INFO : String = "android.support.wearable.complications.EXTRA_PROVIDER_INFO"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_SUPPORTED_TYPES>
pub const ComplicationDataSourceChooserIntent_EXTRA_SUPPORTED_TYPES : String = "android.support.wearable.complications.EXTRA_SUPPORTED_TYPES"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_USER_STYLE>
pub const ComplicationDataSourceChooserIntent_EXTRA_USER_STYLE : String = "androidx.wear.watchface.complications.EXTRA_USER_STYLE"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_WATCHFACE_INSTANCE_ID>
pub const ComplicationDataSourceChooserIntent_EXTRA_WATCHFACE_INSTANCE_ID : String = "androidx.wear.watchface.complications.EXTRA_WATCHFACE_INSTANCE_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#EXTRA_WATCH_FACE_COMPONENT_NAME>
pub const ComplicationDataSourceChooserIntent_EXTRA_WATCH_FACE_COMPONENT_NAME : String = "android.support.wearable.complications.EXTRA_WATCH_FACE_COMPONENT_NAME"

///|
let m_complication_data_source_chooser_intent__create_complication_data_source_chooser_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationDataSourceChooserIntent", b"createComplicationDataSourceChooserIntent",
  b"(Landroid/content/ComponentName;I[I)Landroid/content/Intent;", true,
)

///|
/// Returns an intent that may be used to start an activity to allow the user to select a complication data source for the given complication.
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#createComplicationDataSourceChooserIntent(android.content.ComponentName,%20int,%20int[])>
pub fn[T : @AndroidContent.IsComponentName] ComplicationDataSourceChooserIntent::create_complication_data_source_chooser_intent(
  watch_face : T,
  watch_face_complication_id : Int32,
  supported_types : @JniRuntime.JIntArray,
) -> @AndroidContent.Intent {
  let args = m_complication_data_source_chooser_intent__create_complication_data_source_chooser_intent.borrow_args(
    3,
  )
  let held0 = watch_face.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, watch_face_complication_id)
  let held2 = supported_types.as_jobject()
  args.set_obj(2, held2)
  let value = m_complication_data_source_chooser_intent__create_complication_data_source_chooser_intent.invoke_static_obj(
    args,
  )
  m_complication_data_source_chooser_intent__create_complication_data_source_chooser_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_complication_data_source_chooser_intent__start_provider_chooser_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationDataSourceChooserIntent", b"startProviderChooserActivity",
  b"(Landroid/content/Context;Landroid/content/ComponentName;I[I)V", true,
)

///|
/// Starts an activity to allow the user to select a data source for the given complication.
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationDataSourceChooserIntent#startProviderChooserActivity(android.content.Context,%20android.content.ComponentName,%20int,%20int[])>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsComponentName] ComplicationDataSourceChooserIntent::start_provider_chooser_activity(
  context : T0,
  watch_face : T1,
  watch_face_complication_id : Int32,
  supported_types : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_complication_data_source_chooser_intent__start_provider_chooser_activity.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = watch_face.as_component_name().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, watch_face_complication_id)
  let held3 = supported_types.as_jobject()
  args.set_obj(3, held3)
  m_complication_data_source_chooser_intent__start_provider_chooser_activity.invoke_static_void(
    args,
  )
  m_complication_data_source_chooser_intent__start_provider_chooser_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataSourceChooserIntent::cast(
  obj : T,
) -> ComplicationDataSourceChooserIntent? {
  @JniRuntime.cast(obj.as_jobject())
}
