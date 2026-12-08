///|
/// Provides access to the system wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager>
/// java: android.app.WallpaperManager
pub struct WallpaperManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WallpaperManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WallpaperManager with fn from_jobject(obj) {
  WallpaperManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for WallpaperManager with fn static_class_name() {
  Some(b"android/app/WallpaperManager")
}

///|
pub impl Eq for WallpaperManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WallpaperManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WallpaperManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WallpaperManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WallpaperManager with Eq::{equal, not_equal}

///|
pub extend WallpaperManager with Hash::{hash_combine, hash}

///|
pub extend WallpaperManager with Show::{output, to_string}

///|
pub impl @debug.Debug for WallpaperManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WallpaperManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WallpaperManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsWallpaperManager {
  fn as_wallpaper_manager(Self) -> WallpaperManager
}

///|
pub impl IsWallpaperManager for WallpaperManager with fn as_wallpaper_manager(
  self,
) {
  self
}

///|
pub extend WallpaperManager with IsWallpaperManager::{as_wallpaper_manager}

///|
pub impl @JavaLang.IsObject for WallpaperManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WallpaperManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#ACTION_CHANGE_LIVE_WALLPAPER>
pub const WallpaperManager_ACTION_CHANGE_LIVE_WALLPAPER : String = "android.service.wallpaper.CHANGE_LIVE_WALLPAPER"

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#ACTION_CROP_AND_SET_WALLPAPER>
pub const WallpaperManager_ACTION_CROP_AND_SET_WALLPAPER : String = "android.service.wallpaper.CROP_AND_SET_WALLPAPER"

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#ACTION_LIVE_WALLPAPER_CHOOSER>
pub const WallpaperManager_ACTION_LIVE_WALLPAPER_CHOOSER : String = "android.service.wallpaper.LIVE_WALLPAPER_CHOOSER"

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#COMMAND_DROP>
pub const WallpaperManager_COMMAND_DROP : String = "android.home.drop"

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#COMMAND_SECONDARY_TAP>
pub const WallpaperManager_COMMAND_SECONDARY_TAP : String = "android.wallpaper.secondaryTap"

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#COMMAND_TAP>
pub const WallpaperManager_COMMAND_TAP : String = "android.wallpaper.tap"

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#EXTRA_LIVE_WALLPAPER_COMPONENT>
pub const WallpaperManager_EXTRA_LIVE_WALLPAPER_COMPONENT : String = "android.service.wallpaper.extra.LIVE_WALLPAPER_COMPONENT"

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#FLAG_LOCK>
pub const WallpaperManager_FLAG_LOCK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#FLAG_SYSTEM>
pub const WallpaperManager_FLAG_SYSTEM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#WALLPAPER_PREVIEW_META_DATA>
pub const WallpaperManager_WALLPAPER_PREVIEW_META_DATA : String = "android.wallpaper.preview"

///|
let m_wallpaper_manager__add_on_colors_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"addOnColorsChangedListener", b"(Landroid/app/WallpaperManager$OnColorsChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Registers a listener to get notified when the wallpaper colors change.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#addOnColorsChangedListener(android.app.WallpaperManager.OnColorsChangedListener,%20android.os.Handler)>
pub fn[
  T0 : IsWallpaperManager_OnColorsChangedListener,
  T1 : @AndroidOs.IsHandler,
] WallpaperManager::add_on_colors_changed_listener(
  self : WallpaperManager,
  listener : T0,
  handler : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_wallpaper_manager__add_on_colors_changed_listener.invoke_void_obj_obj(
    self.0,
    listener.as_wallpaper_manager_on_colors_changed_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
pub fn WallpaperManager::add_on_colors_changed_listener_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_manager__built_in_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getBuiltInDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Obtain a drawable for the built-in static system wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getBuiltInDrawable()>
pub fn WallpaperManager::built_in_drawable(
  self : WallpaperManager,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_manager__built_in_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"clear", b"()V", false,
)

///|
/// Remove any currently set system wallpaper, reverting to the system's built-in wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#clear()>
pub fn WallpaperManager::clear(
  self : WallpaperManager,
) -> Unit raise @JniRuntime.JniError {
  m_wallpaper_manager__clear.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_wallpaper_manager__clear_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"clear", b"(I)V", false,
)

///|
/// Remove one or more currently set wallpapers, reverting to the system default display for each one.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#clear(int)>
pub fn WallpaperManager::clear_int(
  self : WallpaperManager,
  which : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_wallpaper_manager__clear_int.invoke_void_i32(self.0, which)
  @JniRuntime.check_jni()
}

///|
let m_wallpaper_manager__clear_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"clearWallpaper", b"()V", false,
)

///|
/// Equivalent to `#clear()`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#clearWallpaper()>
pub fn WallpaperManager::clear_wallpaper(
  self : WallpaperManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_wallpaper_manager__clear_wallpaper.invoke_void_0(self.0)
}

///|
pub fn WallpaperManager::clear_wallpaper_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_wallpaper_manager__clear_wallpaper_offsets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"clearWallpaperOffsets", b"(Landroid/os/IBinder;)V",
  false,
)

///|
/// Clear the offsets previously associated with this window through `#setWallpaperOffsets(IBinder, float, float)`.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#clearWallpaperOffsets(android.os.IBinder)>
pub fn[T : @AndroidOs.IsIBinder] WallpaperManager::clear_wallpaper_offsets(
  self : WallpaperManager,
  window_token : T,
) -> Unit {
  m_wallpaper_manager__clear_wallpaper_offsets.invoke_void_obj(
    self.0,
    window_token.as_i_binder().as_jobject(),
  )
}

///|
let m_wallpaper_manager__desired_minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getDesiredMinimumHeight", b"()I", false,
)

///|
/// Returns the desired minimum height for the wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getDesiredMinimumHeight()>
pub fn WallpaperManager::desired_minimum_height(
  self : WallpaperManager,
) -> Int32 {
  let value = m_wallpaper_manager__desired_minimum_height.invoke_i32_0(self.0)
  value
}

///|
let m_wallpaper_manager__desired_minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getDesiredMinimumWidth", b"()I", false,
)

///|
/// Returns the desired minimum width for the wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getDesiredMinimumWidth()>
pub fn WallpaperManager::desired_minimum_width(
  self : WallpaperManager,
) -> Int32 {
  let value = m_wallpaper_manager__desired_minimum_width.invoke_i32_0(self.0)
  value
}

///|
let m_wallpaper_manager__drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: Up to Android 12, this method requires the `android.Manifest.permission#READ_EXTERNAL_STORAGE` permission. Starting in Android 13, directly accessing the wallpaper is
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getDrawable()>
pub fn WallpaperManager::drawable(
  self : WallpaperManager,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_manager__drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__fast_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getFastDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: Up to Android 12, this method requires the `android.Manifest.permission#READ_EXTERNAL_STORAGE` permission. Starting in Android 13, directly accessing the wallpaper is
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getFastDrawable()>
pub fn WallpaperManager::fast_drawable(
  self : WallpaperManager,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_manager__fast_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__forget_loaded_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"forgetLoadedWallpaper", b"()V", false,
)

///|
/// Remove all internal references to the last loaded wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#forgetLoadedWallpaper()>
pub fn WallpaperManager::forget_loaded_wallpaper(
  self : WallpaperManager,
) -> Unit {
  m_wallpaper_manager__forget_loaded_wallpaper.invoke_void_0(self.0)
}

///|
let m_wallpaper_manager__get_built_in_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getBuiltInDrawable", b"(IIZFF)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns a drawable for the system built-in static wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getBuiltInDrawable(int,%20int,%20boolean,%20float,%20float)>
pub fn WallpaperManager::get_built_in_drawable(
  self : WallpaperManager,
  out_width : Int32,
  out_height : Int32,
  scale_to_fit : Bool,
  horizontal_alignment : Float,
  vertical_alignment : Float,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_wallpaper_manager__get_built_in_drawable.borrow_args(5)
  args.set_i32(0, out_width)
  args.set_i32(1, out_height)
  args.set_bool(2, scale_to_fit)
  args.set_f32(3, horizontal_alignment)
  args.set_f32(4, vertical_alignment)
  let value = m_wallpaper_manager__get_built_in_drawable.invoke_obj(
    self.0,
    args,
  )
  m_wallpaper_manager__get_built_in_drawable.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__get_built_in_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getBuiltInDrawable", b"(IIZFFI)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns a drawable for the built-in static wallpaper of the specified type.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getBuiltInDrawable(int,%20int,%20boolean,%20float,%20float,%20int)>
pub fn WallpaperManager::get_built_in_drawable_int(
  self : WallpaperManager,
  out_width : Int32,
  out_height : Int32,
  scale_to_fit : Bool,
  horizontal_alignment : Float,
  vertical_alignment : Float,
  which : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_wallpaper_manager__get_built_in_drawable_int.borrow_args(6)
  args.set_i32(0, out_width)
  args.set_i32(1, out_height)
  args.set_bool(2, scale_to_fit)
  args.set_f32(3, horizontal_alignment)
  args.set_f32(4, vertical_alignment)
  args.set_i32(5, which)
  let value = m_wallpaper_manager__get_built_in_drawable_int.invoke_obj(
    self.0,
    args,
  )
  m_wallpaper_manager__get_built_in_drawable_int.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__get_built_in_drawable_ret_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getBuiltInDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Obtain a drawable for the specified built-in static system wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getBuiltInDrawable(int)>
pub fn WallpaperManager::get_built_in_drawable_ret_drawable(
  self : WallpaperManager,
  which : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_manager__get_built_in_drawable_ret_drawable.invoke_obj_i32(
    self.0,
    which,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__get_crop_and_set_wallpaper_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getCropAndSetWallpaperIntent", b"(Landroid/net/Uri;)Landroid/content/Intent;",
  false,
)

///|
/// Gets an Intent that will launch an activity that crops the given image and sets the device's wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getCropAndSetWallpaperIntent(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] WallpaperManager::get_crop_and_set_wallpaper_intent(
  self : WallpaperManager,
  image_uri : T,
) -> @AndroidContent.Intent? {
  let value = m_wallpaper_manager__get_crop_and_set_wallpaper_intent.invoke_obj_obj(
    self.0,
    image_uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: only apps with `android.Manifest.permission#MANAGE_EXTERNAL_STORAGE` should use this method.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getDrawable(int)>
pub fn WallpaperManager::get_drawable(
  self : WallpaperManager,
  which : Int32,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_wallpaper_manager__get_drawable.invoke_obj_i32(self.0, which)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn WallpaperManager::get_drawable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_wallpaper_manager__get_fast_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getFastDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: only apps with `android.Manifest.permission#MANAGE_EXTERNAL_STORAGE` should use this method.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getFastDrawable(int)>
pub fn WallpaperManager::get_fast_drawable(
  self : WallpaperManager,
  which : Int32,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_wallpaper_manager__get_fast_drawable.invoke_obj_i32(
    self.0,
    which,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn WallpaperManager::get_fast_drawable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_wallpaper_manager__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getInstance", b"(Landroid/content/Context;)Landroid/app/WallpaperManager;",
  true,
)

///|
/// Retrieve a WallpaperManager associated with the given Context.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getInstance(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WallpaperManager::get_instance(
  context : T,
) -> WallpaperManager? {
  let value = m_wallpaper_manager__get_instance.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WallpaperManager::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__get_wallpaper_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getWallpaperColors", b"(I)Landroid/app/WallpaperColors;",
  false,
)

///|
/// Get the primary colors of a wallpaper.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getWallpaperColors(int)>
pub fn WallpaperManager::get_wallpaper_colors(
  self : WallpaperManager,
  which : Int32,
) -> WallpaperColors? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_wallpaper_manager__get_wallpaper_colors.invoke_obj_i32(
    self.0,
    which,
  )
  match value {
    None => None
    Some(obj) => Some(WallpaperColors::from_jobject(obj))
  }
}

///|
pub fn WallpaperManager::get_wallpaper_colors_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_manager__get_wallpaper_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getWallpaperFile", b"(I)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Important note: Up to Android 12, this method requires the `android.Manifest.permission#READ_EXTERNAL_STORAGE` permission. Starting in Android 13, directly accessing the wallpaper is
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getWallpaperFile(int)>
pub fn WallpaperManager::get_wallpaper_file(
  self : WallpaperManager,
  which : Int32,
) -> @AndroidOs.ParcelFileDescriptor? {
  let value = m_wallpaper_manager__get_wallpaper_file.invoke_obj_i32(
    self.0,
    which,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__get_wallpaper_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getWallpaperId", b"(I)I", false,
)

///|
/// Get the ID of the current wallpaper of the given kind.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getWallpaperId(int)>
pub fn WallpaperManager::get_wallpaper_id(
  self : WallpaperManager,
  which : Int32,
) -> Int32 {
  let value = m_wallpaper_manager__get_wallpaper_id.invoke_i32_i32(
    self.0,
    which,
  )
  value
}

///|
let m_wallpaper_manager__get_wallpaper_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getWallpaperInfo", b"(I)Landroid/app/WallpaperInfo;",
  false,
)

///|
/// Returns the information about the designated wallpaper if its current wallpaper is a live wallpaper component.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getWallpaperInfo(int)>
pub fn WallpaperManager::get_wallpaper_info(
  self : WallpaperManager,
  which : Int32,
) -> WallpaperInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_wallpaper_manager__get_wallpaper_info.invoke_obj_i32(
    self.0,
    which,
  )
  match value {
    None => None
    Some(obj) => Some(WallpaperInfo::from_jobject(obj))
  }
}

///|
pub fn WallpaperManager::get_wallpaper_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_wallpaper_manager__has_resource_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"hasResourceWallpaper", b"(I)Z", false,
)

///|
/// Return whether any users are currently set to use the wallpaper with the given resource ID.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#hasResourceWallpaper(int)>
pub fn WallpaperManager::has_resource_wallpaper(
  self : WallpaperManager,
  resid : Int32,
) -> Bool {
  let value = m_wallpaper_manager__has_resource_wallpaper.invoke_bool_i32(
    self.0,
    resid,
  )
  value
}

///|
let m_wallpaper_manager__is_set_wallpaper_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"isSetWallpaperAllowed", b"()Z", false,
)

///|
/// Returns whether the calling package is allowed to set the wallpaper for the calling user.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#isSetWallpaperAllowed()>
pub fn WallpaperManager::is_set_wallpaper_allowed(
  self : WallpaperManager,
) -> Bool {
  let value = m_wallpaper_manager__is_set_wallpaper_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_wallpaper_manager__is_wallpaper_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"isWallpaperSupported", b"()Z", false,
)

///|
/// Returns whether wallpapers are supported for the calling user.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#isWallpaperSupported()>
pub fn WallpaperManager::is_wallpaper_supported(
  self : WallpaperManager,
) -> Bool {
  let value = m_wallpaper_manager__is_wallpaper_supported.invoke_bool_0(self.0)
  value
}

///|
let m_wallpaper_manager__peek_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"peekDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: Up to Android 12, this method requires the `android.Manifest.permission#READ_EXTERNAL_STORAGE` permission. Starting in Android 13, directly accessing the wallpaper is
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#peekDrawable()>
pub fn WallpaperManager::peek_drawable(
  self : WallpaperManager,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_manager__peek_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__peek_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"peekDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: only apps with `android.Manifest.permission#MANAGE_EXTERNAL_STORAGE` should use this method.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#peekDrawable(int)>
pub fn WallpaperManager::peek_drawable_int(
  self : WallpaperManager,
  which : Int32,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_wallpaper_manager__peek_drawable_int.invoke_obj_i32(
    self.0,
    which,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn WallpaperManager::peek_drawable_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_wallpaper_manager__peek_fast_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"peekFastDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: only apps with `android.Manifest.permission#MANAGE_EXTERNAL_STORAGE` should use this method.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#peekFastDrawable()>
pub fn WallpaperManager::peek_fast_drawable(
  self : WallpaperManager,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_wallpaper_manager__peek_fast_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_wallpaper_manager__peek_fast_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"peekFastDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Important note: only apps with `android.Manifest.permission#MANAGE_EXTERNAL_STORAGE` should use this method.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#peekFastDrawable(int)>
pub fn WallpaperManager::peek_fast_drawable_int(
  self : WallpaperManager,
  which : Int32,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_wallpaper_manager__peek_fast_drawable_int.invoke_obj_i32(
    self.0,
    which,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn WallpaperManager::peek_fast_drawable_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_wallpaper_manager__remove_on_colors_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"removeOnColorsChangedListener", b"(Landroid/app/WallpaperManager$OnColorsChangedListener;)V",
  false,
)

///|
/// Stop listening to color updates.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#removeOnColorsChangedListener(android.app.WallpaperManager.OnColorsChangedListener)>
pub fn[T : IsWallpaperManager_OnColorsChangedListener] WallpaperManager::remove_on_colors_changed_listener(
  self : WallpaperManager,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_wallpaper_manager__remove_on_colors_changed_listener.invoke_void_obj(
    self.0,
    callback.as_wallpaper_manager_on_colors_changed_listener().as_jobject(),
  )
}

///|
pub fn WallpaperManager::remove_on_colors_changed_listener_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_wallpaper_manager__send_wallpaper_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"sendWallpaperCommand", b"(Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Send an arbitrary command to the current active wallpaper.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#sendWallpaperCommand(android.os.IBinder,%20java.lang.String,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidOs.IsIBinder, T5 : @AndroidOs.IsBundle] WallpaperManager::send_wallpaper_command(
  self : WallpaperManager,
  window_token : T0,
  action : String,
  x : Int32,
  y : Int32,
  z : Int32,
  extras : T5,
) -> Unit {
  let args = m_wallpaper_manager__send_wallpaper_command.borrow_args(6)
  let held0 = window_token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, action)
  args.set_i32(2, x)
  args.set_i32(3, y)
  args.set_i32(4, z)
  let held5 = extras.as_bundle().as_jobject()
  args.set_obj(5, held5)
  m_wallpaper_manager__send_wallpaper_command.invoke_void(self.0, args)
  args.drop_locals()
  m_wallpaper_manager__send_wallpaper_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_wallpaper_manager__set_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setBitmap", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Change the current system wallpaper to a bitmap.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] WallpaperManager::set_bitmap(
  self : WallpaperManager,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  m_wallpaper_manager__set_bitmap.invoke_void_obj(
    self.0,
    bitmap.as_bitmap().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_wallpaper_manager__set_bitmap_rect_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Z)I",
  false,
)

///|
/// Change the current system wallpaper to a bitmap, specifying a hint about which subrectangle of the full image is to be visible.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setBitmap(android.graphics.Bitmap,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsRect] WallpaperManager::set_bitmap_rect_bool(
  self : WallpaperManager,
  full_image : T0,
  visible_crop_hint : T1,
  allow_backup : Bool,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_wallpaper_manager__set_bitmap_rect_bool.borrow_args(3)
  let held0 = full_image.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = visible_crop_hint.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, allow_backup)
  let value = m_wallpaper_manager__set_bitmap_rect_bool.invoke_i32(self.0, args)
  m_wallpaper_manager__set_bitmap_rect_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_wallpaper_manager__set_bitmap_rect_bool_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Rect;ZI)I",
  false,
)

///|
/// Version of `#setBitmap(Bitmap, Rect, boolean)` that allows the caller to specify which of the supported wallpaper categories to set.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setBitmap(android.graphics.Bitmap,%20android.graphics.Rect,%20boolean,%20int)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsRect] WallpaperManager::set_bitmap_rect_bool_int(
  self : WallpaperManager,
  full_image : T0,
  visible_crop_hint : T1,
  allow_backup : Bool,
  which : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_wallpaper_manager__set_bitmap_rect_bool_int.borrow_args(4)
  let held0 = full_image.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = visible_crop_hint.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, allow_backup)
  args.set_i32(3, which)
  let value = m_wallpaper_manager__set_bitmap_rect_bool_int.invoke_i32(
    self.0,
    args,
  )
  m_wallpaper_manager__set_bitmap_rect_bool_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_wallpaper_manager__set_display_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setDisplayPadding", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Specify extra padding that the wallpaper should have outside of the display.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setDisplayPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WallpaperManager::set_display_padding(
  self : WallpaperManager,
  padding : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_wallpaper_manager__set_display_padding.invoke_void_obj(
    self.0,
    padding.as_rect().as_jobject(),
  )
}

///|
pub fn WallpaperManager::set_display_padding_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_wallpaper_manager__set_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setResource", b"(I)V", false,
)

///|
/// Change the current system wallpaper to the bitmap in the given resource.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setResource(int)>
pub fn WallpaperManager::set_resource(
  self : WallpaperManager,
  resid : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_wallpaper_manager__set_resource.invoke_void_i32(self.0, resid)
  @JniRuntime.check_jni()
}

///|
let m_wallpaper_manager__set_resource_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setResource", b"(II)I", false,
)

///|
/// Version of `#setResource(int)` that allows the caller to specify which of the supported wallpaper categories to set.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setResource(int,%20int)>
pub fn WallpaperManager::set_resource_int(
  self : WallpaperManager,
  resid : Int32,
  which : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_wallpaper_manager__set_resource_int.invoke_i32_i32_i32(
    self.0,
    resid,
    which,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_wallpaper_manager__set_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setStream", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Change the current system wallpaper to a specific byte stream.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setStream(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] WallpaperManager::set_stream(
  self : WallpaperManager,
  bitmap_data : T,
) -> Unit raise @JniRuntime.JniError {
  m_wallpaper_manager__set_stream.invoke_void_obj(
    self.0,
    bitmap_data.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_wallpaper_manager__set_stream_rect_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setStream", b"(Ljava/io/InputStream;Landroid/graphics/Rect;Z)I",
  false,
)

///|
/// Change the current system wallpaper to a specific byte stream, specifying a hint about which subrectangle of the full image is to be visible.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setStream(java.io.InputStream,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @JavaIo.IsInputStream, T1 : @AndroidGraphics.IsRect] WallpaperManager::set_stream_rect_bool(
  self : WallpaperManager,
  bitmap_data : T0,
  visible_crop_hint : T1,
  allow_backup : Bool,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_wallpaper_manager__set_stream_rect_bool.borrow_args(3)
  let held0 = bitmap_data.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = visible_crop_hint.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, allow_backup)
  let value = m_wallpaper_manager__set_stream_rect_bool.invoke_i32(self.0, args)
  m_wallpaper_manager__set_stream_rect_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_wallpaper_manager__set_stream_rect_bool_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setStream", b"(Ljava/io/InputStream;Landroid/graphics/Rect;ZI)I",
  false,
)

///|
/// Version of `#setStream(InputStream, Rect, boolean)` that allows the caller to specify which of the supported wallpaper categories to set.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setStream(java.io.InputStream,%20android.graphics.Rect,%20boolean,%20int)>
pub fn[T0 : @JavaIo.IsInputStream, T1 : @AndroidGraphics.IsRect] WallpaperManager::set_stream_rect_bool_int(
  self : WallpaperManager,
  bitmap_data : T0,
  visible_crop_hint : T1,
  allow_backup : Bool,
  which : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_wallpaper_manager__set_stream_rect_bool_int.borrow_args(4)
  let held0 = bitmap_data.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = visible_crop_hint.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, allow_backup)
  args.set_i32(3, which)
  let value = m_wallpaper_manager__set_stream_rect_bool_int.invoke_i32(
    self.0,
    args,
  )
  m_wallpaper_manager__set_stream_rect_bool_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_wallpaper_manager__set_wallpaper_offset_steps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setWallpaperOffsetSteps", b"(FF)V", false,
)

///|
/// For applications that use multiple virtual screens showing a wallpaper, specify the step size between virtual screens.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setWallpaperOffsetSteps(float,%20float)>
pub fn WallpaperManager::set_wallpaper_offset_steps(
  self : WallpaperManager,
  x_step : Float,
  y_step : Float,
) -> Unit {
  m_wallpaper_manager__set_wallpaper_offset_steps.invoke_void_f32_f32(
    self.0,
    x_step,
    y_step,
  )
}

///|
let m_wallpaper_manager__set_wallpaper_offsets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"setWallpaperOffsets", b"(Landroid/os/IBinder;FF)V",
  false,
)

///|
/// Set the display position of the current wallpaper within any larger space, when that wallpaper is visible behind the given window.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#setWallpaperOffsets(android.os.IBinder,%20float,%20float)>
pub fn[T : @AndroidOs.IsIBinder] WallpaperManager::set_wallpaper_offsets(
  self : WallpaperManager,
  window_token : T,
  x_offset : Float,
  y_offset : Float,
) -> Unit {
  let args = m_wallpaper_manager__set_wallpaper_offsets.borrow_args(3)
  let held0 = window_token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x_offset)
  args.set_f32(2, y_offset)
  m_wallpaper_manager__set_wallpaper_offsets.invoke_void(self.0, args)
  m_wallpaper_manager__set_wallpaper_offsets.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_wallpaper_manager__suggest_desired_dimensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"suggestDesiredDimensions", b"(II)V", false,
)

///|
/// For use only by the current home application, to specify the size of wallpaper it would like to use.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#suggestDesiredDimensions(int,%20int)>
pub fn WallpaperManager::suggest_desired_dimensions(
  self : WallpaperManager,
  minimum_width : Int32,
  minimum_height : Int32,
) -> Unit {
  m_wallpaper_manager__suggest_desired_dimensions.invoke_void_i32_i32(
    self.0,
    minimum_width,
    minimum_height,
  )
}

///|
let m_wallpaper_manager__wallpaper_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/WallpaperManager", b"getWallpaperInfo", b"()Landroid/app/WallpaperInfo;",
  false,
)

///|
/// Returns the information about the home screen wallpaper if its current wallpaper is a live wallpaper component.
/// Docs: <https://developer.android.com/reference/android/app/WallpaperManager#getWallpaperInfo()>
pub fn WallpaperManager::wallpaper_info(
  self : WallpaperManager,
) -> WallpaperInfo? {
  let value = m_wallpaper_manager__wallpaper_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WallpaperInfo::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WallpaperManager::cast(
  obj : T,
) -> WallpaperManager? {
  @JniRuntime.cast(obj.as_jobject())
}
