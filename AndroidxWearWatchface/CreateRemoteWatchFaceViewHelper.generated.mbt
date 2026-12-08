///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CreateRemoteWatchFaceViewHelper>
/// java: androidx.wear.watchface.CreateRemoteWatchFaceViewHelper
pub struct CreateRemoteWatchFaceViewHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CreateRemoteWatchFaceViewHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CreateRemoteWatchFaceViewHelper with fn from_jobject(
  obj,
) {
  CreateRemoteWatchFaceViewHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for CreateRemoteWatchFaceViewHelper with fn static_class_name() {
  Some(b"androidx/wear/watchface/CreateRemoteWatchFaceViewHelper")
}

///|
pub impl Eq for CreateRemoteWatchFaceViewHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CreateRemoteWatchFaceViewHelper with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CreateRemoteWatchFaceViewHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CreateRemoteWatchFaceViewHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CreateRemoteWatchFaceViewHelper with Eq::{equal, not_equal}

///|
pub extend CreateRemoteWatchFaceViewHelper with Hash::{hash_combine, hash}

///|
pub extend CreateRemoteWatchFaceViewHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for CreateRemoteWatchFaceViewHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CreateRemoteWatchFaceViewHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CreateRemoteWatchFaceViewHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsCreateRemoteWatchFaceViewHelper {
  fn as_create_remote_watch_face_view_helper(Self) -> CreateRemoteWatchFaceViewHelper
}

///|
pub impl IsCreateRemoteWatchFaceViewHelper for CreateRemoteWatchFaceViewHelper with fn as_create_remote_watch_face_view_helper(
  self,
) {
  self
}

///|
pub extend CreateRemoteWatchFaceViewHelper with IsCreateRemoteWatchFaceViewHelper::{
  as_create_remote_watch_face_view_helper,
}

///|
pub impl @JavaLang.IsObject for CreateRemoteWatchFaceViewHelper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CreateRemoteWatchFaceViewHelper with @JavaLang.IsObject::{as_object}

///|
let f_create_remote_watch_face_view_helper__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/CreateRemoteWatchFaceViewHelper", b"INSTANCE", b"Landroidx/wear/watchface/CreateRemoteWatchFaceViewHelper;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CreateRemoteWatchFaceViewHelper#INSTANCE>
pub fn CreateRemoteWatchFaceViewHelper::get_instance() -> CreateRemoteWatchFaceViewHelper {
  match f_create_remote_watch_face_view_helper__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CreateRemoteWatchFaceViewHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CreateRemoteWatchFaceViewHelper::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CreateRemoteWatchFaceViewHelper::cast(
  obj : T,
) -> CreateRemoteWatchFaceViewHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
