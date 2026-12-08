///|
/// This class is used to specify meta information of a wallpaper service.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo>
/// java: android.app.WallpaperInfo
pub struct WallpaperInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WallpaperInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WallpaperInfo with fn from_jobject(obj) {
  WallpaperInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for WallpaperInfo with fn static_class_name() {
  Some(b"android/app/WallpaperInfo")
}

///|
pub impl Eq for WallpaperInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WallpaperInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WallpaperInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WallpaperInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WallpaperInfo with Eq::{equal, not_equal}

///|
pub extend WallpaperInfo with Hash::{hash_combine, hash}

///|
pub extend WallpaperInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for WallpaperInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WallpaperInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WallpaperInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsWallpaperInfo {
  fn as_wallpaper_info(Self) -> WallpaperInfo
}

///|
pub impl IsWallpaperInfo for WallpaperInfo with fn as_wallpaper_info(self) {
  self
}

///|
pub extend WallpaperInfo with IsWallpaperInfo::{as_wallpaper_info}

///|
pub impl @AndroidOs.IsParcelable for WallpaperInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend WallpaperInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for WallpaperInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WallpaperInfo with @JavaLang.IsObject::{as_object}

///|
let f_wallpaper_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/WallpaperInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/WallpaperInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#CREATOR>
pub fn WallpaperInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_wallpaper_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_wallpaper_info__component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"getComponent", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Return the component of the service that implements this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#getComponent()>
pub fn WallpaperInfo::component(
  self : WallpaperInfo,
) -> @AndroidContent.ComponentName? {
  let value = m_wallpaper_info__component.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#describeContents()>
pub fn WallpaperInfo::describe_contents(self : WallpaperInfo) -> Int32 {
  let value = m_wallpaper_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_wallpaper_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] WallpaperInfo::dump(
  self : WallpaperInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_wallpaper_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_wallpaper_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_wallpaper_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_wallpaper_info__load_author : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"loadAuthor", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Return a string indicating the author(s) of this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#loadAuthor(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] WallpaperInfo::load_author(
  self : WallpaperInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_wallpaper_info__load_author.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__load_context_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"loadContextDescription", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Retrieves a title of the URI that specifies a link for further context about this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#loadContextDescription(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] WallpaperInfo::load_context_description(
  self : WallpaperInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_wallpaper_info__load_context_description.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__load_context_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"loadContextUri", b"(Landroid/content/pm/PackageManager;)Landroid/net/Uri;",
  false,
)

///|
/// Returns an URI that specifies a link for further context about this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#loadContextUri(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] WallpaperInfo::load_context_uri(
  self : WallpaperInfo,
  pm : T,
) -> @AndroidNet.Uri? {
  let value = m_wallpaper_info__load_context_uri.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__load_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"loadDescription", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Return a brief summary of this wallpaper's behavior.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#loadDescription(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] WallpaperInfo::load_description(
  self : WallpaperInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_wallpaper_info__load_description.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__load_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"loadIcon", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Load the user-displayed icon for this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] WallpaperInfo::load_icon(
  self : WallpaperInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_info__load_icon.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__load_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"loadLabel", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Load the user-displayed label for this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] WallpaperInfo::load_label(
  self : WallpaperInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_wallpaper_info__load_label.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__load_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"loadThumbnail", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Load the thumbnail image for this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#loadThumbnail(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] WallpaperInfo::load_thumbnail(
  self : WallpaperInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_info__load_thumbnail.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"<init>", b"(Landroid/content/Context;Landroid/content/pm/ResolveInfo;)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#WallpaperInfo(android.content.Context,%20android.content.pm.ResolveInfo)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentPm.IsResolveInfo] WallpaperInfo::new(
  context : T0,
  service : T1,
) -> WallpaperInfo raise @JniRuntime.JniError {
  let args = m_wallpaper_info__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = service.as_resolve_info().as_jobject()
  args.set_obj(1, held1)
  let made = m_wallpaper_info__new.invoke_new(args)
  m_wallpaper_info__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WallpaperInfo::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_wallpaper_info__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"getPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Return the .apk package that implements this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#getPackageName()>
pub fn WallpaperInfo::package_name(self : WallpaperInfo) -> String? {
  let value = m_wallpaper_info__package_name.invoke_string_0(self.0)
  value
}

///|
let m_wallpaper_info__service_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"getServiceInfo", b"()Landroid/content/pm/ServiceInfo;",
  false,
)

///|
/// Return the raw information about the Service implementing this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#getServiceInfo()>
pub fn WallpaperInfo::service_info(
  self : WallpaperInfo,
) -> @AndroidContentPm.ServiceInfo? {
  let value = m_wallpaper_info__service_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentPm.ServiceInfo::from_jobject(obj))
  }
}

///|
let m_wallpaper_info__service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"getServiceName", b"()Ljava/lang/String;", false,
)

///|
/// Return the class name of the service component that implements this wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#getServiceName()>
pub fn WallpaperInfo::service_name(self : WallpaperInfo) -> String? {
  let value = m_wallpaper_info__service_name.invoke_string_0(self.0)
  value
}

///|
let m_wallpaper_info__settings_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"getSettingsActivity", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the class name of an activity that provides a settings UI for the wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#getSettingsActivity()>
pub fn WallpaperInfo::settings_activity(self : WallpaperInfo) -> String? {
  let value = m_wallpaper_info__settings_activity.invoke_string_0(self.0)
  value
}

///|
let m_wallpaper_info__settings_slice_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"getSettingsSliceUri", b"()Landroid/net/Uri;", false,
)

///|
/// Returns an URI that provides a settings `Slice` for this wallpaper.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#getSettingsSliceUri()>
pub fn WallpaperInfo::settings_slice_uri(
  self : WallpaperInfo,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_wallpaper_info__settings_slice_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn WallpaperInfo::settings_slice_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_wallpaper_info__should_use_default_unfold_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"shouldUseDefaultUnfoldTransition", b"()Z", false,
)

///|
/// Returns whether this wallpaper should receive default zooming updates when the device changes its state (e.g.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#shouldUseDefaultUnfoldTransition()>
pub fn WallpaperInfo::should_use_default_unfold_transition(
  self : WallpaperInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_wallpaper_info__should_use_default_unfold_transition.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WallpaperInfo::should_use_default_unfold_transition_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_wallpaper_info__show_metadata_in_preview : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"getShowMetadataInPreview", b"()Z", false,
)

///|
/// Queries whether any metadata should be shown when previewing the wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#getShowMetadataInPreview()>
pub fn WallpaperInfo::show_metadata_in_preview(self : WallpaperInfo) -> Bool {
  let value = m_wallpaper_info__show_metadata_in_preview.invoke_bool_0(self.0)
  value
}

///|
let m_wallpaper_info__supports_multiple_displays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"supportsMultipleDisplays", b"()Z", false,
)

///|
/// Returns whether this wallpaper service can support multiple engines to render on each surface independently.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#supportsMultipleDisplays()>
pub fn WallpaperInfo::supports_multiple_displays(
  self : WallpaperInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_wallpaper_info__supports_multiple_displays.invoke_bool_0(self.0)
  value
}

///|
pub fn WallpaperInfo::supports_multiple_displays_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_wallpaper_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#toString()>
pub fn WallpaperInfo::to_string_(self : WallpaperInfo) -> String? {
  let value = m_wallpaper_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_wallpaper_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Used to package this object into a `Parcel`.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] WallpaperInfo::write_to_parcel(
  self : WallpaperInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_wallpaper_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WallpaperInfo::cast(
  obj : T,
) -> WallpaperInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
