///|
/// Utility class to resize icons to match default icon size.
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.IconResizer>
/// java: android.app.LauncherActivity$IconResizer
pub struct LauncherActivity_IconResizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherActivity_IconResizer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivity_IconResizer with fn from_jobject(
  obj,
) {
  LauncherActivity_IconResizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivity_IconResizer with fn static_class_name() {
  Some(b"android/app/LauncherActivity$IconResizer")
}

///|
pub impl Eq for LauncherActivity_IconResizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherActivity_IconResizer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherActivity_IconResizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherActivity_IconResizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherActivity_IconResizer with Eq::{equal, not_equal}

///|
pub extend LauncherActivity_IconResizer with Hash::{hash_combine, hash}

///|
pub extend LauncherActivity_IconResizer with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherActivity_IconResizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherActivity_IconResizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherActivity_IconResizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherActivity_IconResizer {
  fn as_launcher_activity_icon_resizer(Self) -> LauncherActivity_IconResizer
}

///|
pub impl IsLauncherActivity_IconResizer for LauncherActivity_IconResizer with fn as_launcher_activity_icon_resizer(
  self,
) {
  self
}

///|
pub extend LauncherActivity_IconResizer with IsLauncherActivity_IconResizer::{
  as_launcher_activity_icon_resizer,
}

///|
pub impl @JavaLang.IsObject for LauncherActivity_IconResizer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherActivity_IconResizer with @JavaLang.IsObject::{as_object}

///|
let m_launcher_activity_icon_resizer__create_icon_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity$IconResizer", b"createIconThumbnail", b"(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns a Drawable representing the thumbnail of the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.IconResizer#createIconThumbnail(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] LauncherActivity_IconResizer::create_icon_thumbnail(
  self : LauncherActivity_IconResizer,
  icon : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_launcher_activity_icon_resizer__create_icon_thumbnail.invoke_obj_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_launcher_activity_icon_resizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity$IconResizer", b"<init>", b"(Landroid/app/LauncherActivity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.IconResizer#IconResizer(android.app.LauncherActivity)>
pub fn[T : IsLauncherActivity] LauncherActivity_IconResizer::new(
  arg0 : T,
) -> LauncherActivity_IconResizer {
  let made = m_launcher_activity_icon_resizer__new.invoke_new_obj(
    arg0.as_launcher_activity().as_jobject(),
  )
  match made {
    Some(obj) => LauncherActivity_IconResizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LauncherActivity_IconResizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherActivity_IconResizer::cast(
  obj : T,
) -> LauncherActivity_IconResizer? {
  @JniRuntime.cast(obj.as_jobject())
}
