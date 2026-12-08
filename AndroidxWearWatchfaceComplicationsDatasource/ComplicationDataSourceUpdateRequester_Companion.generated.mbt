///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester.Companion>
/// java: androidx.wear.watchface.complications.datasource.ComplicationDataSourceUpdateRequester$Companion
pub struct ComplicationDataSourceUpdateRequester_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceUpdateRequester_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceUpdateRequester_Companion with fn from_jobject(
  obj,
) {
  ComplicationDataSourceUpdateRequester_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceUpdateRequester_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester$Companion",
  )
}

///|
pub impl Eq for ComplicationDataSourceUpdateRequester_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataSourceUpdateRequester_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataSourceUpdateRequester_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataSourceUpdateRequester_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataSourceUpdateRequester_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend ComplicationDataSourceUpdateRequester_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ComplicationDataSourceUpdateRequester_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ComplicationDataSourceUpdateRequester_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationDataSourceUpdateRequester_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataSourceUpdateRequester_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsComplicationDataSourceUpdateRequester_Companion {
  fn as_complication_data_source_update_requester_companion(Self) -> ComplicationDataSourceUpdateRequester_Companion
}

///|
pub impl IsComplicationDataSourceUpdateRequester_Companion for ComplicationDataSourceUpdateRequester_Companion with fn as_complication_data_source_update_requester_companion(
  self,
) {
  self
}

///|
pub extend ComplicationDataSourceUpdateRequester_Companion with IsComplicationDataSourceUpdateRequester_Companion::{
  as_complication_data_source_update_requester_companion,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataSourceUpdateRequester_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataSourceUpdateRequester_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester.Companion#ACTION_REQUEST_UPDATE>
pub const ComplicationDataSourceUpdateRequester_Companion_ACTION_REQUEST_UPDATE : String = "android.support.wearable.complications.ACTION_REQUEST_UPDATE"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester.Companion#ACTION_REQUEST_UPDATE_ALL>
pub const ComplicationDataSourceUpdateRequester_Companion_ACTION_REQUEST_UPDATE_ALL : String = "android.support.wearable.complications.ACTION_REQUEST_UPDATE_ALL"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester.Companion#EXTRA_COMPLICATION_IDS>
pub const ComplicationDataSourceUpdateRequester_Companion_EXTRA_COMPLICATION_IDS : String = "android.support.wearable.complications.EXTRA_COMPLICATION_IDS"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester.Companion#EXTRA_PROVIDER_COMPONENT>
pub const ComplicationDataSourceUpdateRequester_Companion_EXTRA_PROVIDER_COMPONENT : String = "android.support.wearable.complications.EXTRA_PROVIDER_COMPONENT"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester.Companion#UPDATE_REQUEST_RECEIVER_PACKAGE>
pub const ComplicationDataSourceUpdateRequester_Companion_UPDATE_REQUEST_RECEIVER_PACKAGE : String = "com.google.android.wearable.app"

///|
let m_complication_data_source_update_requester_companion__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester$Companion",
  b"create", b"(Landroid/content/Context;Landroid/content/ComponentName;)Landroidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester.Companion#create(android.content.Context,%20android.content.ComponentName)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsComponentName] ComplicationDataSourceUpdateRequester_Companion::create(
  self : ComplicationDataSourceUpdateRequester_Companion,
  context : T0,
  complication_data_source_component : T1,
) -> ComplicationDataSourceUpdateRequester {
  let value = m_complication_data_source_update_requester_companion__create.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    complication_data_source_component.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationDataSourceUpdateRequester::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ComplicationDataSourceUpdateRequester::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataSourceUpdateRequester_Companion::cast(
  obj : T,
) -> ComplicationDataSourceUpdateRequester_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
