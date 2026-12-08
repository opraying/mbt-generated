///|
/// Client that utilizes an `ActivityChooserModel`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityChooserModelClient>
/// java: androidx.appcompat.widget.ActivityChooserModel$ActivityChooserModelClient
pub struct ActivityChooserModel_ActivityChooserModelClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivityChooserModelClient with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivityChooserModelClient with fn from_jobject(
  obj,
) {
  ActivityChooserModel_ActivityChooserModelClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivityChooserModelClient with fn static_class_name() {
  Some(
    b"androidx/appcompat/widget/ActivityChooserModel$ActivityChooserModelClient",
  )
}

///|
pub impl Eq for ActivityChooserModel_ActivityChooserModelClient with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityChooserModel_ActivityChooserModelClient with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityChooserModel_ActivityChooserModelClient with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityChooserModel_ActivityChooserModelClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityChooserModel_ActivityChooserModelClient with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityChooserModel_ActivityChooserModelClient with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityChooserModel_ActivityChooserModelClient with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityChooserModel_ActivityChooserModelClient with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityChooserModel_ActivityChooserModelClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityChooserModel_ActivityChooserModelClient with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityChooserModel_ActivityChooserModelClient {
  fn as_activity_chooser_model_activity_chooser_model_client(Self) -> ActivityChooserModel_ActivityChooserModelClient
}

///|
pub impl IsActivityChooserModel_ActivityChooserModelClient for ActivityChooserModel_ActivityChooserModelClient with fn as_activity_chooser_model_activity_chooser_model_client(
  self,
) {
  self
}

///|
pub extend ActivityChooserModel_ActivityChooserModelClient with IsActivityChooserModel_ActivityChooserModelClient::{
  as_activity_chooser_model_activity_chooser_model_client,
}

///|
pub impl @JavaLang.IsObject for ActivityChooserModel_ActivityChooserModelClient with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityChooserModel_ActivityChooserModelClient with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityChooserModel_ActivityChooserModelClient::cast(
  obj : T,
) -> ActivityChooserModel_ActivityChooserModelClient? {
  @JniRuntime.cast(obj.as_jobject())
}
