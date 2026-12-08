///|
/// Listener for choosing an activity.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.OnChooseActivityListener>
/// java: androidx.appcompat.widget.ActivityChooserModel$OnChooseActivityListener
pub struct ActivityChooserModel_OnChooseActivityListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_OnChooseActivityListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_OnChooseActivityListener with fn from_jobject(
  obj,
) {
  ActivityChooserModel_OnChooseActivityListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_OnChooseActivityListener with fn static_class_name() {
  Some(
    b"androidx/appcompat/widget/ActivityChooserModel$OnChooseActivityListener",
  )
}

///|
pub impl Eq for ActivityChooserModel_OnChooseActivityListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityChooserModel_OnChooseActivityListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityChooserModel_OnChooseActivityListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityChooserModel_OnChooseActivityListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityChooserModel_OnChooseActivityListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityChooserModel_OnChooseActivityListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityChooserModel_OnChooseActivityListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityChooserModel_OnChooseActivityListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityChooserModel_OnChooseActivityListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityChooserModel_OnChooseActivityListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityChooserModel_OnChooseActivityListener {
  fn as_activity_chooser_model_on_choose_activity_listener(Self) -> ActivityChooserModel_OnChooseActivityListener
}

///|
pub impl IsActivityChooserModel_OnChooseActivityListener for ActivityChooserModel_OnChooseActivityListener with fn as_activity_chooser_model_on_choose_activity_listener(
  self,
) {
  self
}

///|
pub extend ActivityChooserModel_OnChooseActivityListener with IsActivityChooserModel_OnChooseActivityListener::{
  as_activity_chooser_model_on_choose_activity_listener,
}

///|
pub impl @JavaLang.IsObject for ActivityChooserModel_OnChooseActivityListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityChooserModel_OnChooseActivityListener with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityChooserModel_OnChooseActivityListener::cast(
  obj : T,
) -> ActivityChooserModel_OnChooseActivityListener? {
  @JniRuntime.cast(obj.as_jobject())
}
