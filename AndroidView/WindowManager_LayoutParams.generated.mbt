///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams>
/// java: android.view.WindowManager$LayoutParams
pub struct WindowManager_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowManager_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowManager_LayoutParams with fn from_jobject(
  obj,
) {
  WindowManager_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowManager_LayoutParams with fn static_class_name() {
  Some(b"android/view/WindowManager$LayoutParams")
}

///|
pub impl Eq for WindowManager_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowManager_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowManager_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowManager_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowManager_LayoutParams with Eq::{equal, not_equal}

///|
pub extend WindowManager_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend WindowManager_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowManager_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowManager_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowManager_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowManager_LayoutParams {
  fn as_window_manager_layout_params(Self) -> WindowManager_LayoutParams
}

///|
pub impl IsWindowManager_LayoutParams for WindowManager_LayoutParams with fn as_window_manager_layout_params(
  self,
) {
  self
}

///|
pub extend WindowManager_LayoutParams with IsWindowManager_LayoutParams::{
  as_window_manager_layout_params,
}

///|
pub impl @AndroidOs.IsParcelable for WindowManager_LayoutParams with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend WindowManager_LayoutParams with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl IsViewGroup_LayoutParams for WindowManager_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend WindowManager_LayoutParams with IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @JavaLang.IsObject for WindowManager_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowManager_LayoutParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#ALPHA_CHANGED>
pub const WindowManager_LayoutParams_ALPHA_CHANGED : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#ANIMATION_CHANGED>
pub const WindowManager_LayoutParams_ANIMATION_CHANGED : Int32 = 16

///|
let f_window_manager_layout_params__brightness_override_full : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"BRIGHTNESS_OVERRIDE_FULL", b"F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#BRIGHTNESS_OVERRIDE_FULL>
pub fn WindowManager_LayoutParams::get_brightness_override_full() -> Float {
  f_window_manager_layout_params__brightness_override_full.get_static_f32()
}

///|
let f_window_manager_layout_params__brightness_override_none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"BRIGHTNESS_OVERRIDE_NONE", b"F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#BRIGHTNESS_OVERRIDE_NONE>
pub fn WindowManager_LayoutParams::get_brightness_override_none() -> Float {
  f_window_manager_layout_params__brightness_override_none.get_static_f32()
}

///|
let f_window_manager_layout_params__brightness_override_off : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"BRIGHTNESS_OVERRIDE_OFF", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#BRIGHTNESS_OVERRIDE_OFF>
pub fn WindowManager_LayoutParams::get_brightness_override_off() -> Float {
  f_window_manager_layout_params__brightness_override_off.get_static_f32()
}

///|
let f_window_manager_layout_params__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/WindowManager$LayoutParams;>;
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#CREATOR>
pub fn WindowManager_LayoutParams::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_window_manager_layout_params__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#DIM_AMOUNT_CHANGED>
pub const WindowManager_LayoutParams_DIM_AMOUNT_CHANGED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#DISPLAY_FLAG_DISABLE_HDR_CONVERSION>
pub const WindowManager_LayoutParams_DISPLAY_FLAG_DISABLE_HDR_CONVERSION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FIRST_APPLICATION_WINDOW>
pub const WindowManager_LayoutParams_FIRST_APPLICATION_WINDOW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FIRST_SUB_WINDOW>
pub const WindowManager_LayoutParams_FIRST_SUB_WINDOW : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FIRST_SYSTEM_WINDOW>
pub const WindowManager_LayoutParams_FIRST_SYSTEM_WINDOW : Int32 = 2000

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAGS_CHANGED>
pub const WindowManager_LayoutParams_FLAGS_CHANGED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_ALLOW_LOCK_WHILE_SCREEN_ON>
pub const WindowManager_LayoutParams_FLAG_ALLOW_LOCK_WHILE_SCREEN_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_ALT_FOCUSABLE_IM>
pub const WindowManager_LayoutParams_FLAG_ALT_FOCUSABLE_IM : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_BLUR_BEHIND>
pub const WindowManager_LayoutParams_FLAG_BLUR_BEHIND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_DIM_BEHIND>
pub const WindowManager_LayoutParams_FLAG_DIM_BEHIND : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_DISMISS_KEYGUARD>
pub const WindowManager_LayoutParams_FLAG_DISMISS_KEYGUARD : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_DITHER>
pub const WindowManager_LayoutParams_FLAG_DITHER : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS>
pub const WindowManager_LayoutParams_FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_FORCE_NOT_FULLSCREEN>
pub const WindowManager_LayoutParams_FLAG_FORCE_NOT_FULLSCREEN : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_FULLSCREEN>
pub const WindowManager_LayoutParams_FLAG_FULLSCREEN : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_HARDWARE_ACCELERATED>
pub const WindowManager_LayoutParams_FLAG_HARDWARE_ACCELERATED : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_IGNORE_CHEEK_PRESSES>
pub const WindowManager_LayoutParams_FLAG_IGNORE_CHEEK_PRESSES : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_KEEP_SCREEN_ON>
pub const WindowManager_LayoutParams_FLAG_KEEP_SCREEN_ON : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_LAYOUT_ATTACHED_IN_DECOR>
pub const WindowManager_LayoutParams_FLAG_LAYOUT_ATTACHED_IN_DECOR : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_LAYOUT_INSET_DECOR>
pub const WindowManager_LayoutParams_FLAG_LAYOUT_INSET_DECOR : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_LAYOUT_IN_OVERSCAN>
pub const WindowManager_LayoutParams_FLAG_LAYOUT_IN_OVERSCAN : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_LAYOUT_IN_SCREEN>
pub const WindowManager_LayoutParams_FLAG_LAYOUT_IN_SCREEN : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_LAYOUT_NO_LIMITS>
pub const WindowManager_LayoutParams_FLAG_LAYOUT_NO_LIMITS : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_LOCAL_FOCUS_MODE>
pub const WindowManager_LayoutParams_FLAG_LOCAL_FOCUS_MODE : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_NOT_FOCUSABLE>
pub const WindowManager_LayoutParams_FLAG_NOT_FOCUSABLE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_NOT_TOUCHABLE>
pub const WindowManager_LayoutParams_FLAG_NOT_TOUCHABLE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_NOT_TOUCH_MODAL>
pub const WindowManager_LayoutParams_FLAG_NOT_TOUCH_MODAL : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SCALED>
pub const WindowManager_LayoutParams_FLAG_SCALED : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SECURE>
pub const WindowManager_LayoutParams_FLAG_SECURE : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SHOW_WALLPAPER>
pub const WindowManager_LayoutParams_FLAG_SHOW_WALLPAPER : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SHOW_WHEN_LOCKED>
pub const WindowManager_LayoutParams_FLAG_SHOW_WHEN_LOCKED : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SPLIT_TOUCH>
pub const WindowManager_LayoutParams_FLAG_SPLIT_TOUCH : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_TOUCHABLE_WHEN_WAKING>
pub const WindowManager_LayoutParams_FLAG_TOUCHABLE_WHEN_WAKING : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_TRANSLUCENT_NAVIGATION>
pub const WindowManager_LayoutParams_FLAG_TRANSLUCENT_NAVIGATION : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_TRANSLUCENT_STATUS>
pub const WindowManager_LayoutParams_FLAG_TRANSLUCENT_STATUS : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_TURN_SCREEN_ON>
pub const WindowManager_LayoutParams_FLAG_TURN_SCREEN_ON : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_WATCH_OUTSIDE_TOUCH>
pub const WindowManager_LayoutParams_FLAG_WATCH_OUTSIDE_TOUCH : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FORMAT_CHANGED>
pub const WindowManager_LayoutParams_FORMAT_CHANGED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAST_APPLICATION_WINDOW>
pub const WindowManager_LayoutParams_LAST_APPLICATION_WINDOW : Int32 = 99

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAST_SUB_WINDOW>
pub const WindowManager_LayoutParams_LAST_SUB_WINDOW : Int32 = 1999

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAST_SYSTEM_WINDOW>
pub const WindowManager_LayoutParams_LAST_SYSTEM_WINDOW : Int32 = 2999

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAYOUT_CHANGED>
pub const WindowManager_LayoutParams_LAYOUT_CHANGED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS>
pub const WindowManager_LayoutParams_LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAYOUT_IN_DISPLAY_CUTOUT_MODE_DEFAULT>
pub const WindowManager_LayoutParams_LAYOUT_IN_DISPLAY_CUTOUT_MODE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAYOUT_IN_DISPLAY_CUTOUT_MODE_NEVER>
pub const WindowManager_LayoutParams_LAYOUT_IN_DISPLAY_CUTOUT_MODE_NEVER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES>
pub const WindowManager_LayoutParams_LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#MEMORY_TYPE_CHANGED>
pub const WindowManager_LayoutParams_MEMORY_TYPE_CHANGED : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#MEMORY_TYPE_GPU>
pub const WindowManager_LayoutParams_MEMORY_TYPE_GPU : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#MEMORY_TYPE_HARDWARE>
pub const WindowManager_LayoutParams_MEMORY_TYPE_HARDWARE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#MEMORY_TYPE_NORMAL>
pub const WindowManager_LayoutParams_MEMORY_TYPE_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#MEMORY_TYPE_PUSH_BUFFERS>
pub const WindowManager_LayoutParams_MEMORY_TYPE_PUSH_BUFFERS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#ROTATION_ANIMATION_CHANGED>
pub const WindowManager_LayoutParams_ROTATION_ANIMATION_CHANGED : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#ROTATION_ANIMATION_CROSSFADE>
pub const WindowManager_LayoutParams_ROTATION_ANIMATION_CROSSFADE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#ROTATION_ANIMATION_JUMPCUT>
pub const WindowManager_LayoutParams_ROTATION_ANIMATION_JUMPCUT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#ROTATION_ANIMATION_ROTATE>
pub const WindowManager_LayoutParams_ROTATION_ANIMATION_ROTATE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#ROTATION_ANIMATION_SEAMLESS>
pub const WindowManager_LayoutParams_ROTATION_ANIMATION_SEAMLESS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SCREEN_BRIGHTNESS_CHANGED>
pub const WindowManager_LayoutParams_SCREEN_BRIGHTNESS_CHANGED : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SCREEN_ORIENTATION_CHANGED>
pub const WindowManager_LayoutParams_SCREEN_ORIENTATION_CHANGED : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_ADJUST_NOTHING>
pub const WindowManager_LayoutParams_SOFT_INPUT_ADJUST_NOTHING : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_ADJUST_PAN>
pub const WindowManager_LayoutParams_SOFT_INPUT_ADJUST_PAN : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_ADJUST_RESIZE>
pub const WindowManager_LayoutParams_SOFT_INPUT_ADJUST_RESIZE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_ADJUST_UNSPECIFIED>
pub const WindowManager_LayoutParams_SOFT_INPUT_ADJUST_UNSPECIFIED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_IS_FORWARD_NAVIGATION>
pub const WindowManager_LayoutParams_SOFT_INPUT_IS_FORWARD_NAVIGATION : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_MASK_ADJUST>
pub const WindowManager_LayoutParams_SOFT_INPUT_MASK_ADJUST : Int32 = 240

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_MASK_STATE>
pub const WindowManager_LayoutParams_SOFT_INPUT_MASK_STATE : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_MODE_CHANGED>
pub const WindowManager_LayoutParams_SOFT_INPUT_MODE_CHANGED : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_STATE_ALWAYS_HIDDEN>
pub const WindowManager_LayoutParams_SOFT_INPUT_STATE_ALWAYS_HIDDEN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_STATE_ALWAYS_VISIBLE>
pub const WindowManager_LayoutParams_SOFT_INPUT_STATE_ALWAYS_VISIBLE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_STATE_HIDDEN>
pub const WindowManager_LayoutParams_SOFT_INPUT_STATE_HIDDEN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_STATE_UNCHANGED>
pub const WindowManager_LayoutParams_SOFT_INPUT_STATE_UNCHANGED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_STATE_UNSPECIFIED>
pub const WindowManager_LayoutParams_SOFT_INPUT_STATE_UNSPECIFIED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#SOFT_INPUT_STATE_VISIBLE>
pub const WindowManager_LayoutParams_SOFT_INPUT_STATE_VISIBLE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TITLE_CHANGED>
pub const WindowManager_LayoutParams_TITLE_CHANGED : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_ACCESSIBILITY_OVERLAY>
pub const WindowManager_LayoutParams_TYPE_ACCESSIBILITY_OVERLAY : Int32 = 2032

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION>
pub const WindowManager_LayoutParams_TYPE_APPLICATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION_ATTACHED_DIALOG>
pub const WindowManager_LayoutParams_TYPE_APPLICATION_ATTACHED_DIALOG : Int32 = 1003

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION_MEDIA>
pub const WindowManager_LayoutParams_TYPE_APPLICATION_MEDIA : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION_OVERLAY>
pub const WindowManager_LayoutParams_TYPE_APPLICATION_OVERLAY : Int32 = 2038

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION_PANEL>
pub const WindowManager_LayoutParams_TYPE_APPLICATION_PANEL : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION_STARTING>
pub const WindowManager_LayoutParams_TYPE_APPLICATION_STARTING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION_SUB_PANEL>
pub const WindowManager_LayoutParams_TYPE_APPLICATION_SUB_PANEL : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_BASE_APPLICATION>
pub const WindowManager_LayoutParams_TYPE_BASE_APPLICATION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_CHANGED>
pub const WindowManager_LayoutParams_TYPE_CHANGED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_DRAWN_APPLICATION>
pub const WindowManager_LayoutParams_TYPE_DRAWN_APPLICATION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_INPUT_METHOD>
pub const WindowManager_LayoutParams_TYPE_INPUT_METHOD : Int32 = 2011

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_INPUT_METHOD_DIALOG>
pub const WindowManager_LayoutParams_TYPE_INPUT_METHOD_DIALOG : Int32 = 2012

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_KEYGUARD_DIALOG>
pub const WindowManager_LayoutParams_TYPE_KEYGUARD_DIALOG : Int32 = 2009

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_PHONE>
pub const WindowManager_LayoutParams_TYPE_PHONE : Int32 = 2002

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_PRIORITY_PHONE>
pub const WindowManager_LayoutParams_TYPE_PRIORITY_PHONE : Int32 = 2007

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_PRIVATE_PRESENTATION>
pub const WindowManager_LayoutParams_TYPE_PRIVATE_PRESENTATION : Int32 = 2030

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_SEARCH_BAR>
pub const WindowManager_LayoutParams_TYPE_SEARCH_BAR : Int32 = 2001

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_STATUS_BAR>
pub const WindowManager_LayoutParams_TYPE_STATUS_BAR : Int32 = 2000

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_SYSTEM_ALERT>
pub const WindowManager_LayoutParams_TYPE_SYSTEM_ALERT : Int32 = 2003

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_SYSTEM_DIALOG>
pub const WindowManager_LayoutParams_TYPE_SYSTEM_DIALOG : Int32 = 2008

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_SYSTEM_ERROR>
pub const WindowManager_LayoutParams_TYPE_SYSTEM_ERROR : Int32 = 2010

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_SYSTEM_OVERLAY>
pub const WindowManager_LayoutParams_TYPE_SYSTEM_OVERLAY : Int32 = 2006

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_TOAST>
pub const WindowManager_LayoutParams_TYPE_TOAST : Int32 = 2005

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_WALLPAPER>
pub const WindowManager_LayoutParams_TYPE_WALLPAPER : Int32 = 2013

///|
let f_window_manager_layout_params__alpha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"alpha", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#alpha>
pub fn WindowManager_LayoutParams::get_alpha(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__alpha.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_alpha(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__alpha.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__button_brightness : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"buttonBrightness", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#buttonBrightness>
pub fn WindowManager_LayoutParams::get_button_brightness(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__button_brightness.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_button_brightness(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__button_brightness.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__dim_amount : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"dimAmount", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#dimAmount>
pub fn WindowManager_LayoutParams::get_dim_amount(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__dim_amount.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_dim_amount(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__dim_amount.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#flags>
pub fn WindowManager_LayoutParams::get_flags(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__flags.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_flags(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__flags.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__format : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"format", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#format>
pub fn WindowManager_LayoutParams::get_format(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__format.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_format(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__format.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__gravity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"gravity", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#gravity>
pub fn WindowManager_LayoutParams::get_gravity(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__gravity.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_gravity(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__gravity.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__horizontal_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"horizontalMargin", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#horizontalMargin>
pub fn WindowManager_LayoutParams::get_horizontal_margin(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__horizontal_margin.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_horizontal_margin(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__horizontal_margin.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__horizontal_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"horizontalWeight", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#horizontalWeight>
pub fn WindowManager_LayoutParams::get_horizontal_weight(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__horizontal_weight.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_horizontal_weight(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__horizontal_weight.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__layout_in_display_cutout_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"layoutInDisplayCutoutMode", b"I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#layoutInDisplayCutoutMode>
pub fn WindowManager_LayoutParams::get_layout_in_display_cutout_mode(
  self : WindowManager_LayoutParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_window_manager_layout_params__layout_in_display_cutout_mode.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::layout_in_display_cutout_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn WindowManager_LayoutParams::set_layout_in_display_cutout_mode(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_window_manager_layout_params__layout_in_display_cutout_mode.set_i32(
    self.0,
    value,
  )
}

///|
let f_window_manager_layout_params__memory_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"memoryType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#memoryType>
pub fn WindowManager_LayoutParams::get_memory_type(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__memory_type.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_memory_type(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__memory_type.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"packageName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#packageName>
pub fn WindowManager_LayoutParams::get_package_name(
  self : WindowManager_LayoutParams,
) -> String? {
  match f_window_manager_layout_params__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn WindowManager_LayoutParams::set_package_name(
  self : WindowManager_LayoutParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_window_manager_layout_params__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_window_manager_layout_params__prefer_minimal_post_processing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"preferMinimalPostProcessing", b"Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#preferMinimalPostProcessing>
pub fn WindowManager_LayoutParams::get_prefer_minimal_post_processing(
  self : WindowManager_LayoutParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  f_window_manager_layout_params__prefer_minimal_post_processing.get_bool(
    self.0,
  )
}

///|
pub fn WindowManager_LayoutParams::prefer_minimal_post_processing_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn WindowManager_LayoutParams::set_prefer_minimal_post_processing(
  self : WindowManager_LayoutParams,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  f_window_manager_layout_params__prefer_minimal_post_processing.set_bool(
    self.0,
    value,
  )
}

///|
let f_window_manager_layout_params__preferred_display_mode_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"preferredDisplayModeId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#preferredDisplayModeId>
pub fn WindowManager_LayoutParams::get_preferred_display_mode_id(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__preferred_display_mode_id.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_preferred_display_mode_id(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__preferred_display_mode_id.set_i32(
    self.0,
    value,
  )
}

///|
let f_window_manager_layout_params__preferred_refresh_rate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"preferredRefreshRate", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#preferredRefreshRate>
pub fn WindowManager_LayoutParams::get_preferred_refresh_rate(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__preferred_refresh_rate.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_preferred_refresh_rate(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__preferred_refresh_rate.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__rotation_animation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"rotationAnimation", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#rotationAnimation>
pub fn WindowManager_LayoutParams::get_rotation_animation(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__rotation_animation.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_rotation_animation(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__rotation_animation.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__screen_brightness : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"screenBrightness", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#screenBrightness>
pub fn WindowManager_LayoutParams::get_screen_brightness(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__screen_brightness.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_screen_brightness(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__screen_brightness.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__screen_orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"screenOrientation", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#screenOrientation>
pub fn WindowManager_LayoutParams::get_screen_orientation(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__screen_orientation.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_screen_orientation(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__screen_orientation.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__soft_input_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"softInputMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#softInputMode>
pub fn WindowManager_LayoutParams::get_soft_input_mode(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__soft_input_mode.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_soft_input_mode(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__soft_input_mode.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__system_ui_visibility : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"systemUiVisibility", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#systemUiVisibility>
pub fn WindowManager_LayoutParams::get_system_ui_visibility(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__system_ui_visibility.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_system_ui_visibility(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__system_ui_visibility.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__token : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"token", b"Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#token>
pub fn WindowManager_LayoutParams::get_token(
  self : WindowManager_LayoutParams,
) -> @AndroidOs.IBinder? {
  match f_window_manager_layout_params__token.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
pub fn WindowManager_LayoutParams::set_token(
  self : WindowManager_LayoutParams,
  value : @AndroidOs.IBinder,
) -> Unit {
  f_window_manager_layout_params__token.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_window_manager_layout_params__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"type", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#type>
pub fn WindowManager_LayoutParams::get_type(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__type.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_type(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__type.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__vertical_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"verticalMargin", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#verticalMargin>
pub fn WindowManager_LayoutParams::get_vertical_margin(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__vertical_margin.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_vertical_margin(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__vertical_margin.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__vertical_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"verticalWeight", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#verticalWeight>
pub fn WindowManager_LayoutParams::get_vertical_weight(
  self : WindowManager_LayoutParams,
) -> Float {
  f_window_manager_layout_params__vertical_weight.get_f32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_vertical_weight(
  self : WindowManager_LayoutParams,
  value : Float,
) -> Unit {
  f_window_manager_layout_params__vertical_weight.set_f32(self.0, value)
}

///|
let f_window_manager_layout_params__window_animations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"windowAnimations", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#windowAnimations>
pub fn WindowManager_LayoutParams::get_window_animations(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__window_animations.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_window_animations(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__window_animations.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"x", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#x>
pub fn WindowManager_LayoutParams::get_x(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__x.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_x(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__x.set_i32(self.0, value)
}

///|
let f_window_manager_layout_params__y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowManager$LayoutParams", b"y", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#y>
pub fn WindowManager_LayoutParams::get_y(
  self : WindowManager_LayoutParams,
) -> Int32 {
  f_window_manager_layout_params__y.get_i32(self.0)
}

///|
pub fn WindowManager_LayoutParams::set_y(
  self : WindowManager_LayoutParams,
  value : Int32,
) -> Unit {
  f_window_manager_layout_params__y.set_i32(self.0, value)
}

///|
let m_window_manager_layout_params__are_wallpaper_touch_events_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"areWallpaperTouchEventsEnabled",
  b"()Z", false,
)

///|
/// Returns whether sending touch events to the system wallpaper (which can be provided by a third-party application) is enabled for windows that show wallpaper in background.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#areWallpaperTouchEventsEnabled()>
pub fn WindowManager_LayoutParams::are_wallpaper_touch_events_enabled(
  self : WindowManager_LayoutParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_window_manager_layout_params__are_wallpaper_touch_events_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::are_wallpaper_touch_events_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager_layout_params__blur_behind_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"getBlurBehindRadius", b"()I", false,
)

///|
/// Returns the blur behind radius of the window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#getBlurBehindRadius()>
pub fn WindowManager_LayoutParams::blur_behind_radius(
  self : WindowManager_LayoutParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_window_manager_layout_params__blur_behind_radius.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::blur_behind_radius_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_manager_layout_params__can_play_move_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"canPlayMoveAnimation", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#canPlayMoveAnimation()>
pub fn WindowManager_LayoutParams::can_play_move_animation(
  self : WindowManager_LayoutParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_window_manager_layout_params__can_play_move_animation.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::can_play_move_animation_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager_layout_params__color_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"getColorMode", b"()I", false,
)

///|
/// Returns the color mode of the window, one of `ActivityInfo#COLOR_MODE_DEFAULT`, `ActivityInfo#COLOR_MODE_WIDE_COLOR_GAMUT` or `ActivityInfo#COLOR_MODE_HDR`.
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#getColorMode()>
pub fn WindowManager_LayoutParams::color_mode(
  self : WindowManager_LayoutParams,
) -> Int32 {
  let value = m_window_manager_layout_params__color_mode.invoke_i32_0(self.0)
  value
}

///|
let m_window_manager_layout_params__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"copyFrom", b"(Landroid/view/WindowManager$LayoutParams;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#copyFrom(android.view.WindowManager.LayoutParams)>
pub fn[T : IsWindowManager_LayoutParams] WindowManager_LayoutParams::copy_from(
  self : WindowManager_LayoutParams,
  o : T,
) -> Int32 {
  let value = m_window_manager_layout_params__copy_from.invoke_i32_obj(
    self.0,
    o.as_window_manager_layout_params().as_jobject(),
  )
  value
}

///|
let m_window_manager_layout_params__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"debug", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#debug(java.lang.String)>
pub fn WindowManager_LayoutParams::debug(
  self : WindowManager_LayoutParams,
  output_ : String,
) -> String? {
  let args = m_window_manager_layout_params__debug.borrow_args(1)
  args.set_string(0, output_)
  let value = m_window_manager_layout_params__debug.invoke_string(self.0, args)
  args.drop_locals()
  m_window_manager_layout_params__debug.release_args()
  value
}

///|
let m_window_manager_layout_params__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#describeContents()>
pub fn WindowManager_LayoutParams::describe_contents(
  self : WindowManager_LayoutParams,
) -> Int32 {
  let value = m_window_manager_layout_params__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_manager_layout_params__desired_hdr_headroom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"getDesiredHdrHeadroom", b"()F", false,
)

///|
/// Get the desired amount of HDR headroom as set by `#setDesiredHdrHeadroom(float)`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#getDesiredHdrHeadroom()>
pub fn WindowManager_LayoutParams::desired_hdr_headroom(
  self : WindowManager_LayoutParams,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window_manager_layout_params__desired_hdr_headroom.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::desired_hdr_headroom_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager_layout_params__fit_insets_sides : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"getFitInsetsSides", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#getFitInsetsSides()>
pub fn WindowManager_LayoutParams::fit_insets_sides(
  self : WindowManager_LayoutParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_manager_layout_params__fit_insets_sides.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::fit_insets_sides_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager_layout_params__fit_insets_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"getFitInsetsTypes", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#getFitInsetsTypes()>
pub fn WindowManager_LayoutParams::fit_insets_types(
  self : WindowManager_LayoutParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_manager_layout_params__fit_insets_types.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::fit_insets_types_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager_layout_params__frame_rate_boost_on_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"getFrameRateBoostOnTouchEnabled",
  b"()Z", false,
)

///|
/// Get the value whether we should enable touch boost as set by `#setFrameRateBoostOnTouchEnabled(boolean)`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#getFrameRateBoostOnTouchEnabled()>
pub fn WindowManager_LayoutParams::frame_rate_boost_on_touch_enabled(
  self : WindowManager_LayoutParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window_manager_layout_params__frame_rate_boost_on_touch_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::frame_rate_boost_on_touch_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager_layout_params__is_fit_insets_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"isFitInsetsIgnoringVisibility", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#isFitInsetsIgnoringVisibility()>
pub fn WindowManager_LayoutParams::is_fit_insets_ignoring_visibility(
  self : WindowManager_LayoutParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_manager_layout_params__is_fit_insets_ignoring_visibility.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::is_fit_insets_ignoring_visibility_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager_layout_params__is_frame_rate_power_savings_balanced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"isFrameRatePowerSavingsBalanced",
  b"()Z", false,
)

///|
/// Get the value whether frameratepowersavingsbalance is enabled for this Window.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#isFrameRatePowerSavingsBalanced()>
pub fn WindowManager_LayoutParams::is_frame_rate_power_savings_balanced(
  self : WindowManager_LayoutParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window_manager_layout_params__is_frame_rate_power_savings_balanced.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::is_frame_rate_power_savings_balanced_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager_layout_params__is_hdr_conversion_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"isHdrConversionEnabled", b"()Z",
  false,
)

///|
/// Returns whether the HDR conversion is enabled for the window
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#isHdrConversionEnabled()>
pub fn WindowManager_LayoutParams::is_hdr_conversion_enabled(
  self : WindowManager_LayoutParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_window_manager_layout_params__is_hdr_conversion_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager_LayoutParams::is_hdr_conversion_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager_layout_params__may_use_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"mayUseInputMethod", b"(I)Z", true,
)

///|
/// Given a particular set of window manager flags, determine whether such a window may be a target for an input method when it has focus.
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#mayUseInputMethod(int)>
pub fn WindowManager_LayoutParams::may_use_input_method(flags : Int32) -> Bool {
  let args = m_window_manager_layout_params__may_use_input_method.borrow_args(1)
  args.set_i32(0, flags)
  let value = m_window_manager_layout_params__may_use_input_method.invoke_static_bool(
    args,
  )
  m_window_manager_layout_params__may_use_input_method.release_args()
  value
}

///|
let m_window_manager_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LayoutParams()>
pub fn WindowManager_LayoutParams::new() -> WindowManager_LayoutParams {
  let made = m_window_manager_layout_params__new.invoke_new_0()
  match made {
    Some(obj) => WindowManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_manager_layout_params__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LayoutParams(int)>
pub fn WindowManager_LayoutParams::new_int(
  type_ : Int32,
) -> WindowManager_LayoutParams {
  let made = m_window_manager_layout_params__new_int.invoke_new_i32(type_)
  match made {
    Some(obj) => WindowManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_manager_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LayoutParams(int,%20int)>
pub fn WindowManager_LayoutParams::new_int_int(
  type_ : Int32,
  flags : Int32,
) -> WindowManager_LayoutParams {
  let args = m_window_manager_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, type_)
  args.set_i32(1, flags)
  let made = m_window_manager_layout_params__new_int_int.invoke_new(args)
  m_window_manager_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => WindowManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_manager_layout_params__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"<init>", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LayoutParams(int,%20int,%20int)>
pub fn WindowManager_LayoutParams::new_int_int_int(
  type_ : Int32,
  flags : Int32,
  format : Int32,
) -> WindowManager_LayoutParams {
  let args = m_window_manager_layout_params__new_int_int_int.borrow_args(3)
  args.set_i32(0, type_)
  args.set_i32(1, flags)
  args.set_i32(2, format)
  let made = m_window_manager_layout_params__new_int_int_int.invoke_new(args)
  m_window_manager_layout_params__new_int_int_int.release_args()
  match made {
    Some(obj) => WindowManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_manager_layout_params__new_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"<init>", b"(IIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LayoutParams(int,%20int,%20int,%20int,%20int)>
pub fn WindowManager_LayoutParams::new_int_int_int_int_int(
  w : Int32,
  h : Int32,
  type_ : Int32,
  flags : Int32,
  format : Int32,
) -> WindowManager_LayoutParams {
  let args = m_window_manager_layout_params__new_int_int_int_int_int.borrow_args(
    5,
  )
  args.set_i32(0, w)
  args.set_i32(1, h)
  args.set_i32(2, type_)
  args.set_i32(3, flags)
  args.set_i32(4, format)
  let made = m_window_manager_layout_params__new_int_int_int_int_int.invoke_new(
    args,
  )
  m_window_manager_layout_params__new_int_int_int_int_int.release_args()
  match made {
    Some(obj) => WindowManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_manager_layout_params__new_int_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"<init>", b"(IIIIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LayoutParams(int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn WindowManager_LayoutParams::new_int_int_int_int_int_int_int(
  w : Int32,
  h : Int32,
  xpos : Int32,
  ypos : Int32,
  type_ : Int32,
  flags : Int32,
  format : Int32,
) -> WindowManager_LayoutParams {
  let args = m_window_manager_layout_params__new_int_int_int_int_int_int_int.borrow_args(
    7,
  )
  args.set_i32(0, w)
  args.set_i32(1, h)
  args.set_i32(2, xpos)
  args.set_i32(3, ypos)
  args.set_i32(4, type_)
  args.set_i32(5, flags)
  args.set_i32(6, format)
  let made = m_window_manager_layout_params__new_int_int_int_int_int_int_int.invoke_new(
    args,
  )
  m_window_manager_layout_params__new_int_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => WindowManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_manager_layout_params__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#LayoutParams(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] WindowManager_LayoutParams::new_parcel(
  in_ : T,
) -> WindowManager_LayoutParams {
  let made = m_window_manager_layout_params__new_parcel.invoke_new_obj(
    in_.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => WindowManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_manager_layout_params__set_blur_behind_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setBlurBehindRadius", b"(I)V", false,
)

///|
/// Blurs the screen behind the window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setBlurBehindRadius(int)>
pub fn WindowManager_LayoutParams::set_blur_behind_radius(
  self : WindowManager_LayoutParams,
  blur_behind_radius : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window_manager_layout_params__set_blur_behind_radius.invoke_void_i32(
    self.0,
    blur_behind_radius,
  )
}

///|
pub fn WindowManager_LayoutParams::set_blur_behind_radius_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_manager_layout_params__set_can_play_move_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setCanPlayMoveAnimation", b"(Z)V",
  false,
)

///|
/// Set whether animations can be played for position changes on this window.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setCanPlayMoveAnimation(boolean)>
pub fn WindowManager_LayoutParams::set_can_play_move_animation(
  self : WindowManager_LayoutParams,
  enable : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_window_manager_layout_params__set_can_play_move_animation.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
pub fn WindowManager_LayoutParams::set_can_play_move_animation_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager_layout_params__set_color_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setColorMode", b"(I)V", false,
)

///|
/// Set the color mode of the window.
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setColorMode(int)>
pub fn WindowManager_LayoutParams::set_color_mode(
  self : WindowManager_LayoutParams,
  color_mode : Int32,
) -> Unit {
  m_window_manager_layout_params__set_color_mode.invoke_void_i32(
    self.0,
    color_mode,
  )
}

///|
let m_window_manager_layout_params__set_desired_hdr_headroom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setDesiredHdrHeadroom", b"(F)V",
  false,
)

///|
/// Sets the desired about of HDR headroom to be used when rendering as a ratio of targetHdrPeakBrightnessInNits / targetSdrWhitePointInNits.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setDesiredHdrHeadroom(float)>
pub fn WindowManager_LayoutParams::set_desired_hdr_headroom(
  self : WindowManager_LayoutParams,
  desired_headroom : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window_manager_layout_params__set_desired_hdr_headroom.invoke_void_f32(
    self.0,
    desired_headroom,
  )
}

///|
pub fn WindowManager_LayoutParams::set_desired_hdr_headroom_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager_layout_params__set_fit_insets_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setFitInsetsIgnoringVisibility",
  b"(Z)V", false,
)

///|
/// Specifies if this window should fit the window insets no matter they are visible or not.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setFitInsetsIgnoringVisibility(boolean)>
pub fn WindowManager_LayoutParams::set_fit_insets_ignoring_visibility(
  self : WindowManager_LayoutParams,
  ignore : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_manager_layout_params__set_fit_insets_ignoring_visibility.invoke_void_bool(
    self.0,
    ignore,
  )
}

///|
pub fn WindowManager_LayoutParams::set_fit_insets_ignoring_visibility_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager_layout_params__set_fit_insets_sides : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setFitInsetsSides", b"(I)V", false,
)

///|
/// Specifies sides of insets that this window should avoid overlapping during layout.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setFitInsetsSides(int)>
pub fn WindowManager_LayoutParams::set_fit_insets_sides(
  self : WindowManager_LayoutParams,
  sides : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_manager_layout_params__set_fit_insets_sides.invoke_void_i32(
    self.0,
    sides,
  )
}

///|
pub fn WindowManager_LayoutParams::set_fit_insets_sides_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager_layout_params__set_fit_insets_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setFitInsetsTypes", b"(I)V", false,
)

///|
/// Specifies types of insets that this window should avoid overlapping during layout.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setFitInsetsTypes(int)>
pub fn WindowManager_LayoutParams::set_fit_insets_types(
  self : WindowManager_LayoutParams,
  types : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_manager_layout_params__set_fit_insets_types.invoke_void_i32(
    self.0,
    types,
  )
}

///|
pub fn WindowManager_LayoutParams::set_fit_insets_types_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager_layout_params__set_frame_rate_boost_on_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setFrameRateBoostOnTouchEnabled",
  b"(Z)V", false,
)

///|
/// Set the value whether we should enable Touch Boost
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setFrameRateBoostOnTouchEnabled(boolean)>
pub fn WindowManager_LayoutParams::set_frame_rate_boost_on_touch_enabled(
  self : WindowManager_LayoutParams,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window_manager_layout_params__set_frame_rate_boost_on_touch_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn WindowManager_LayoutParams::set_frame_rate_boost_on_touch_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager_layout_params__set_frame_rate_power_savings_balanced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setFrameRatePowerSavingsBalanced",
  b"(Z)V", false,
)

///|
/// Set the value whether frameratepowersavingsbalance is enabled for this Window.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setFrameRatePowerSavingsBalanced(boolean)>
pub fn WindowManager_LayoutParams::set_frame_rate_power_savings_balanced(
  self : WindowManager_LayoutParams,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window_manager_layout_params__set_frame_rate_power_savings_balanced.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn WindowManager_LayoutParams::set_frame_rate_power_savings_balanced_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager_layout_params__set_hdr_conversion_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setHdrConversionEnabled", b"(Z)V",
  false,
)

///|
/// Enables/disables the HDR conversion for the window.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setHdrConversionEnabled(boolean)>
pub fn WindowManager_LayoutParams::set_hdr_conversion_enabled(
  self : WindowManager_LayoutParams,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_window_manager_layout_params__set_hdr_conversion_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn WindowManager_LayoutParams::set_hdr_conversion_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager_layout_params__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowManager_LayoutParams::set_title(
  self : WindowManager_LayoutParams,
  title : T,
) -> Unit {
  m_window_manager_layout_params__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_window_manager_layout_params__set_wallpaper_touch_events_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"setWallpaperTouchEventsEnabled",
  b"(Z)V", false,
)

///|
/// Set whether sending touch events to the system wallpaper (which can be provided by a third-party application) should be enabled for windows that show wallpaper in background.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setWallpaperTouchEventsEnabled(boolean)>
pub fn WindowManager_LayoutParams::set_wallpaper_touch_events_enabled(
  self : WindowManager_LayoutParams,
  enable : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_window_manager_layout_params__set_wallpaper_touch_events_enabled.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
pub fn WindowManager_LayoutParams::set_wallpaper_touch_events_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager_layout_params__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#getTitle()>
pub fn WindowManager_LayoutParams::title(
  self : WindowManager_LayoutParams,
) -> @JavaLang.CharSequence? {
  let value = m_window_manager_layout_params__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_window_manager_layout_params__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#toString()>
pub fn WindowManager_LayoutParams::to_string_(
  self : WindowManager_LayoutParams,
) -> String? {
  let value = m_window_manager_layout_params__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_window_manager_layout_params__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$LayoutParams", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.LayoutParams#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] WindowManager_LayoutParams::write_to_parcel(
  self : WindowManager_LayoutParams,
  out : T,
  parcelable_flags : Int32,
) -> Unit {
  m_window_manager_layout_params__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowManager_LayoutParams::cast(
  obj : T,
) -> WindowManager_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] WindowManager_LayoutParams::set_base_attributes(
  self : WindowManager_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}

///|
/// Resolve layout parameters depending on the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#resolveLayoutDirection(int)>
pub fn WindowManager_LayoutParams::resolve_layout_direction(
  self : WindowManager_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self.as_view_group_layout_params().resolve_layout_direction(layout_direction)
}
