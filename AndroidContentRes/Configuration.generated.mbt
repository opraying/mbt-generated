///|
/// This class describes all device configuration information that can impact the resources the application retrieves.
/// signature: Ljava/lang/Object;Landroid/os/Parcelable;Ljava/lang/Comparable<Landroid/content/res/Configuration;>;
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration>
/// java: android.content.res.Configuration
pub struct Configuration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Configuration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Configuration with fn from_jobject(obj) {
  Configuration(obj)
}

///|
pub impl @JniRuntime.JavaObject for Configuration with fn static_class_name() {
  Some(b"android/content/res/Configuration")
}

///|
pub impl Eq for Configuration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Configuration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Configuration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Configuration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Configuration with Eq::{equal, not_equal}

///|
pub extend Configuration with Hash::{hash_combine, hash}

///|
pub extend Configuration with Show::{output, to_string}

///|
pub impl @debug.Debug for Configuration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Configuration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Configuration with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfiguration {
  fn as_configuration(Self) -> Configuration
}

///|
pub impl IsConfiguration for Configuration with fn as_configuration(self) {
  self
}

///|
pub extend Configuration with IsConfiguration::{as_configuration}

///|
pub impl @AndroidOs.IsParcelable for Configuration with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Configuration with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsComparable for Configuration with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Configuration with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for Configuration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Configuration with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_HDR_MASK>
pub const Configuration_COLOR_MODE_HDR_MASK : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_HDR_NO>
pub const Configuration_COLOR_MODE_HDR_NO : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_HDR_SHIFT>
pub const Configuration_COLOR_MODE_HDR_SHIFT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_HDR_UNDEFINED>
pub const Configuration_COLOR_MODE_HDR_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_HDR_YES>
pub const Configuration_COLOR_MODE_HDR_YES : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_UNDEFINED>
pub const Configuration_COLOR_MODE_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_WIDE_COLOR_GAMUT_MASK>
pub const Configuration_COLOR_MODE_WIDE_COLOR_GAMUT_MASK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_WIDE_COLOR_GAMUT_NO>
pub const Configuration_COLOR_MODE_WIDE_COLOR_GAMUT_NO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_WIDE_COLOR_GAMUT_UNDEFINED>
pub const Configuration_COLOR_MODE_WIDE_COLOR_GAMUT_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#COLOR_MODE_WIDE_COLOR_GAMUT_YES>
pub const Configuration_COLOR_MODE_WIDE_COLOR_GAMUT_YES : Int32 = 2

///|
let f_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/res/Configuration;>;
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#CREATOR>
pub fn Configuration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#DENSITY_DPI_UNDEFINED>
pub const Configuration_DENSITY_DPI_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#FONT_WEIGHT_ADJUSTMENT_UNDEFINED>
pub const Configuration_FONT_WEIGHT_ADJUSTMENT_UNDEFINED : Int32 = 2147483647

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#GRAMMATICAL_GENDER_FEMININE>
pub const Configuration_GRAMMATICAL_GENDER_FEMININE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#GRAMMATICAL_GENDER_MASCULINE>
pub const Configuration_GRAMMATICAL_GENDER_MASCULINE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#GRAMMATICAL_GENDER_NEUTRAL>
pub const Configuration_GRAMMATICAL_GENDER_NEUTRAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#GRAMMATICAL_GENDER_NOT_SPECIFIED>
pub const Configuration_GRAMMATICAL_GENDER_NOT_SPECIFIED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#HARDKEYBOARDHIDDEN_NO>
pub const Configuration_HARDKEYBOARDHIDDEN_NO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#HARDKEYBOARDHIDDEN_UNDEFINED>
pub const Configuration_HARDKEYBOARDHIDDEN_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#HARDKEYBOARDHIDDEN_YES>
pub const Configuration_HARDKEYBOARDHIDDEN_YES : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#KEYBOARDHIDDEN_NO>
pub const Configuration_KEYBOARDHIDDEN_NO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#KEYBOARDHIDDEN_UNDEFINED>
pub const Configuration_KEYBOARDHIDDEN_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#KEYBOARDHIDDEN_YES>
pub const Configuration_KEYBOARDHIDDEN_YES : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#KEYBOARD_12KEY>
pub const Configuration_KEYBOARD_12KEY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#KEYBOARD_NOKEYS>
pub const Configuration_KEYBOARD_NOKEYS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#KEYBOARD_QWERTY>
pub const Configuration_KEYBOARD_QWERTY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#KEYBOARD_UNDEFINED>
pub const Configuration_KEYBOARD_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#MNC_ZERO>
pub const Configuration_MNC_ZERO : Int32 = 65535

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATIONHIDDEN_NO>
pub const Configuration_NAVIGATIONHIDDEN_NO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATIONHIDDEN_UNDEFINED>
pub const Configuration_NAVIGATIONHIDDEN_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATIONHIDDEN_YES>
pub const Configuration_NAVIGATIONHIDDEN_YES : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATION_DPAD>
pub const Configuration_NAVIGATION_DPAD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATION_NONAV>
pub const Configuration_NAVIGATION_NONAV : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATION_TRACKBALL>
pub const Configuration_NAVIGATION_TRACKBALL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATION_UNDEFINED>
pub const Configuration_NAVIGATION_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#NAVIGATION_WHEEL>
pub const Configuration_NAVIGATION_WHEEL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#ORIENTATION_LANDSCAPE>
pub const Configuration_ORIENTATION_LANDSCAPE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#ORIENTATION_PORTRAIT>
pub const Configuration_ORIENTATION_PORTRAIT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#ORIENTATION_SQUARE>
pub const Configuration_ORIENTATION_SQUARE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#ORIENTATION_UNDEFINED>
pub const Configuration_ORIENTATION_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LAYOUTDIR_LTR>
pub const Configuration_SCREENLAYOUT_LAYOUTDIR_LTR : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LAYOUTDIR_MASK>
pub const Configuration_SCREENLAYOUT_LAYOUTDIR_MASK : Int32 = 192

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LAYOUTDIR_RTL>
pub const Configuration_SCREENLAYOUT_LAYOUTDIR_RTL : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LAYOUTDIR_SHIFT>
pub const Configuration_SCREENLAYOUT_LAYOUTDIR_SHIFT : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LAYOUTDIR_UNDEFINED>
pub const Configuration_SCREENLAYOUT_LAYOUTDIR_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LONG_MASK>
pub const Configuration_SCREENLAYOUT_LONG_MASK : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LONG_NO>
pub const Configuration_SCREENLAYOUT_LONG_NO : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LONG_UNDEFINED>
pub const Configuration_SCREENLAYOUT_LONG_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_LONG_YES>
pub const Configuration_SCREENLAYOUT_LONG_YES : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_ROUND_MASK>
pub const Configuration_SCREENLAYOUT_ROUND_MASK : Int32 = 768

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_ROUND_NO>
pub const Configuration_SCREENLAYOUT_ROUND_NO : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_ROUND_UNDEFINED>
pub const Configuration_SCREENLAYOUT_ROUND_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_ROUND_YES>
pub const Configuration_SCREENLAYOUT_ROUND_YES : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_SIZE_LARGE>
pub const Configuration_SCREENLAYOUT_SIZE_LARGE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_SIZE_MASK>
pub const Configuration_SCREENLAYOUT_SIZE_MASK : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_SIZE_NORMAL>
pub const Configuration_SCREENLAYOUT_SIZE_NORMAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_SIZE_SMALL>
pub const Configuration_SCREENLAYOUT_SIZE_SMALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_SIZE_UNDEFINED>
pub const Configuration_SCREENLAYOUT_SIZE_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_SIZE_XLARGE>
pub const Configuration_SCREENLAYOUT_SIZE_XLARGE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREENLAYOUT_UNDEFINED>
pub const Configuration_SCREENLAYOUT_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREEN_HEIGHT_DP_UNDEFINED>
pub const Configuration_SCREEN_HEIGHT_DP_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SCREEN_WIDTH_DP_UNDEFINED>
pub const Configuration_SCREEN_WIDTH_DP_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#SMALLEST_SCREEN_WIDTH_DP_UNDEFINED>
pub const Configuration_SMALLEST_SCREEN_WIDTH_DP_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#TOUCHSCREEN_FINGER>
pub const Configuration_TOUCHSCREEN_FINGER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#TOUCHSCREEN_NOTOUCH>
pub const Configuration_TOUCHSCREEN_NOTOUCH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#TOUCHSCREEN_STYLUS>
pub const Configuration_TOUCHSCREEN_STYLUS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#TOUCHSCREEN_UNDEFINED>
pub const Configuration_TOUCHSCREEN_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_NIGHT_MASK>
pub const Configuration_UI_MODE_NIGHT_MASK : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_NIGHT_NO>
pub const Configuration_UI_MODE_NIGHT_NO : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_NIGHT_UNDEFINED>
pub const Configuration_UI_MODE_NIGHT_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_NIGHT_YES>
pub const Configuration_UI_MODE_NIGHT_YES : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_APPLIANCE>
pub const Configuration_UI_MODE_TYPE_APPLIANCE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_CAR>
pub const Configuration_UI_MODE_TYPE_CAR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_DESK>
pub const Configuration_UI_MODE_TYPE_DESK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_MASK>
pub const Configuration_UI_MODE_TYPE_MASK : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_NORMAL>
pub const Configuration_UI_MODE_TYPE_NORMAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_TELEVISION>
pub const Configuration_UI_MODE_TYPE_TELEVISION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_UNDEFINED>
pub const Configuration_UI_MODE_TYPE_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_VR_HEADSET>
pub const Configuration_UI_MODE_TYPE_VR_HEADSET : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#UI_MODE_TYPE_WATCH>
pub const Configuration_UI_MODE_TYPE_WATCH : Int32 = 6

///|
let f_configuration__color_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"colorMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#colorMode>
pub fn Configuration::get_color_mode(self : Configuration) -> Int32 {
  f_configuration__color_mode.get_i32(self.0)
}

///|
pub fn Configuration::set_color_mode(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__color_mode.set_i32(self.0, value)
}

///|
let f_configuration__density_dpi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"densityDpi", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#densityDpi>
pub fn Configuration::get_density_dpi(self : Configuration) -> Int32 {
  f_configuration__density_dpi.get_i32(self.0)
}

///|
pub fn Configuration::set_density_dpi(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__density_dpi.set_i32(self.0, value)
}

///|
let f_configuration__font_scale : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"fontScale", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#fontScale>
pub fn Configuration::get_font_scale(self : Configuration) -> Float {
  f_configuration__font_scale.get_f32(self.0)
}

///|
pub fn Configuration::set_font_scale(
  self : Configuration,
  value : Float,
) -> Unit {
  f_configuration__font_scale.set_f32(self.0, value)
}

///|
let f_configuration__font_weight_adjustment : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"fontWeightAdjustment", b"I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#fontWeightAdjustment>
pub fn Configuration::get_font_weight_adjustment(
  self : Configuration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  f_configuration__font_weight_adjustment.get_i32(self.0)
}

///|
pub fn Configuration::font_weight_adjustment_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Configuration::set_font_weight_adjustment(
  self : Configuration,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  f_configuration__font_weight_adjustment.set_i32(self.0, value)
}

///|
let f_configuration__hard_keyboard_hidden : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"hardKeyboardHidden", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#hardKeyboardHidden>
pub fn Configuration::get_hard_keyboard_hidden(self : Configuration) -> Int32 {
  f_configuration__hard_keyboard_hidden.get_i32(self.0)
}

///|
pub fn Configuration::set_hard_keyboard_hidden(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__hard_keyboard_hidden.set_i32(self.0, value)
}

///|
let f_configuration__keyboard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"keyboard", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#keyboard>
pub fn Configuration::get_keyboard(self : Configuration) -> Int32 {
  f_configuration__keyboard.get_i32(self.0)
}

///|
pub fn Configuration::set_keyboard(self : Configuration, value : Int32) -> Unit {
  f_configuration__keyboard.set_i32(self.0, value)
}

///|
let f_configuration__keyboard_hidden : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"keyboardHidden", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#keyboardHidden>
pub fn Configuration::get_keyboard_hidden(self : Configuration) -> Int32 {
  f_configuration__keyboard_hidden.get_i32(self.0)
}

///|
pub fn Configuration::set_keyboard_hidden(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__keyboard_hidden.set_i32(self.0, value)
}

///|
let f_configuration__locale : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"locale", b"Ljava/util/Locale;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#locale>
pub fn Configuration::get_locale(self : Configuration) -> @JavaUtil.Locale? {
  match f_configuration__locale.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
pub fn Configuration::set_locale_field(
  self : Configuration,
  value : @JavaUtil.Locale,
) -> Unit {
  f_configuration__locale.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_configuration__mcc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"mcc", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#mcc>
pub fn Configuration::get_mcc(self : Configuration) -> Int32 {
  f_configuration__mcc.get_i32(self.0)
}

///|
pub fn Configuration::set_mcc(self : Configuration, value : Int32) -> Unit {
  f_configuration__mcc.set_i32(self.0, value)
}

///|
let f_configuration__mnc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"mnc", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#mnc>
pub fn Configuration::get_mnc(self : Configuration) -> Int32 {
  f_configuration__mnc.get_i32(self.0)
}

///|
pub fn Configuration::set_mnc(self : Configuration, value : Int32) -> Unit {
  f_configuration__mnc.set_i32(self.0, value)
}

///|
let f_configuration__navigation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"navigation", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#navigation>
pub fn Configuration::get_navigation(self : Configuration) -> Int32 {
  f_configuration__navigation.get_i32(self.0)
}

///|
pub fn Configuration::set_navigation(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__navigation.set_i32(self.0, value)
}

///|
let f_configuration__navigation_hidden : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"navigationHidden", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#navigationHidden>
pub fn Configuration::get_navigation_hidden(self : Configuration) -> Int32 {
  f_configuration__navigation_hidden.get_i32(self.0)
}

///|
pub fn Configuration::set_navigation_hidden(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__navigation_hidden.set_i32(self.0, value)
}

///|
let f_configuration__orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"orientation", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#orientation>
pub fn Configuration::get_orientation(self : Configuration) -> Int32 {
  f_configuration__orientation.get_i32(self.0)
}

///|
pub fn Configuration::set_orientation(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__orientation.set_i32(self.0, value)
}

///|
let f_configuration__screen_height_dp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"screenHeightDp", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#screenHeightDp>
pub fn Configuration::get_screen_height_dp(self : Configuration) -> Int32 {
  f_configuration__screen_height_dp.get_i32(self.0)
}

///|
pub fn Configuration::set_screen_height_dp(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__screen_height_dp.set_i32(self.0, value)
}

///|
let f_configuration__screen_layout : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"screenLayout", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#screenLayout>
pub fn Configuration::get_screen_layout(self : Configuration) -> Int32 {
  f_configuration__screen_layout.get_i32(self.0)
}

///|
pub fn Configuration::set_screen_layout(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__screen_layout.set_i32(self.0, value)
}

///|
let f_configuration__screen_width_dp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"screenWidthDp", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#screenWidthDp>
pub fn Configuration::get_screen_width_dp(self : Configuration) -> Int32 {
  f_configuration__screen_width_dp.get_i32(self.0)
}

///|
pub fn Configuration::set_screen_width_dp(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__screen_width_dp.set_i32(self.0, value)
}

///|
let f_configuration__smallest_screen_width_dp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"smallestScreenWidthDp", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#smallestScreenWidthDp>
pub fn Configuration::get_smallest_screen_width_dp(
  self : Configuration,
) -> Int32 {
  f_configuration__smallest_screen_width_dp.get_i32(self.0)
}

///|
pub fn Configuration::set_smallest_screen_width_dp(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__smallest_screen_width_dp.set_i32(self.0, value)
}

///|
let f_configuration__touchscreen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"touchscreen", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#touchscreen>
pub fn Configuration::get_touchscreen(self : Configuration) -> Int32 {
  f_configuration__touchscreen.get_i32(self.0)
}

///|
pub fn Configuration::set_touchscreen(
  self : Configuration,
  value : Int32,
) -> Unit {
  f_configuration__touchscreen.set_i32(self.0, value)
}

///|
let f_configuration__ui_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/Configuration", b"uiMode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#uiMode>
pub fn Configuration::get_ui_mode(self : Configuration) -> Int32 {
  f_configuration__ui_mode.get_i32(self.0)
}

///|
pub fn Configuration::set_ui_mode(self : Configuration, value : Int32) -> Unit {
  f_configuration__ui_mode.set_i32(self.0, value)
}

///|
let m_configuration__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"compareTo", b"(Landroid/content/res/Configuration;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#compareTo(android.content.res.Configuration)>
pub fn[T : IsConfiguration] Configuration::compare_to(
  self : Configuration,
  that : T,
) -> Int32 {
  let value = m_configuration__compare_to.invoke_i32_obj(
    self.0,
    that.as_configuration().as_jobject(),
  )
  value
}

///|
let m_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"describeContents", b"()I", false,
)

///|
/// Parcelable methods
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#describeContents()>
pub fn Configuration::describe_contents(self : Configuration) -> Int32 {
  let value = m_configuration__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_configuration__diff : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"diff", b"(Landroid/content/res/Configuration;)I",
  false,
)

///|
/// Return a bit mask of the differences between this Configuration object and the given one.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#diff(android.content.res.Configuration)>
pub fn[T : IsConfiguration] Configuration::diff(
  self : Configuration,
  delta : T,
) -> Int32 {
  let value = m_configuration__diff.invoke_i32_obj(
    self.0,
    delta.as_configuration().as_jobject(),
  )
  value
}

///|
let m_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"equals", b"(Landroid/content/res/Configuration;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#equals(android.content.res.Configuration)>
pub fn[T : IsConfiguration] Configuration::equals(
  self : Configuration,
  that : T,
) -> Bool {
  let value = m_configuration__equals.invoke_bool_obj(
    self.0,
    that.as_configuration().as_jobject(),
  )
  value
}

///|
let m_configuration__equals_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Configuration::equals_object(
  self : Configuration,
  that : T?,
) -> Bool {
  let held0 = match that {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_configuration__equals_object.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_configuration__generate_delta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"generateDelta", b"(Landroid/content/res/Configuration;Landroid/content/res/Configuration;)Landroid/content/res/Configuration;",
  true,
)

///|
/// Generate a delta Configuration between base and change.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#generateDelta(android.content.res.Configuration,%20android.content.res.Configuration)>
pub fn[T0 : IsConfiguration, T1 : IsConfiguration] Configuration::generate_delta(
  base : T0,
  change : T1,
) -> Configuration raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_configuration__generate_delta.borrow_args(2)
  let held0 = base.as_configuration().as_jobject()
  args.set_obj(0, held0)
  let held1 = change.as_configuration().as_jobject()
  args.set_obj(1, held1)
  let value = m_configuration__generate_delta.invoke_static_obj(args)
  m_configuration__generate_delta.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration::from_jobject(obj)
  }
}

///|
pub fn Configuration::generate_delta_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_configuration__grammatical_gender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"getGrammaticalGender", b"()I", false,
)

///|
/// Returns the user preference for the grammatical gender.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#getGrammaticalGender()>
pub fn Configuration::grammatical_gender(
  self : Configuration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_configuration__grammatical_gender.invoke_i32_0(self.0)
  value
}

///|
pub fn Configuration::grammatical_gender_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#hashCode()>
pub fn Configuration::hash_code(self : Configuration) -> Int32 {
  let value = m_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_configuration__is_layout_size_at_least : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"isLayoutSizeAtLeast", b"(I)Z", false,
)

///|
/// Check if the Configuration's current `#screenLayout` is at least the given size.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#isLayoutSizeAtLeast(int)>
pub fn Configuration::is_layout_size_at_least(
  self : Configuration,
  size : Int32,
) -> Bool {
  let value = m_configuration__is_layout_size_at_least.invoke_bool_i32(
    self.0,
    size,
  )
  value
}

///|
let m_configuration__is_night_mode_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"isNightModeActive", b"()Z", false,
)

///|
/// Retuns whether the configuration is in night mode
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#isNightModeActive()>
pub fn Configuration::is_night_mode_active(
  self : Configuration,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_configuration__is_night_mode_active.invoke_bool_0(self.0)
  value
}

///|
pub fn Configuration::is_night_mode_active_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_configuration__is_screen_hdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"isScreenHdr", b"()Z", false,
)

///|
/// Return whether the screen has a high dynamic range.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#isScreenHdr()>
pub fn Configuration::is_screen_hdr(self : Configuration) -> Bool {
  let value = m_configuration__is_screen_hdr.invoke_bool_0(self.0)
  value
}

///|
let m_configuration__is_screen_round : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"isScreenRound", b"()Z", false,
)

///|
/// Return whether the screen has a round shape.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#isScreenRound()>
pub fn Configuration::is_screen_round(self : Configuration) -> Bool {
  let value = m_configuration__is_screen_round.invoke_bool_0(self.0)
  value
}

///|
let m_configuration__is_screen_wide_color_gamut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"isScreenWideColorGamut", b"()Z", false,
)

///|
/// Return whether the screen has a wide color gamut and wide color gamut rendering is supported by this device.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#isScreenWideColorGamut()>
pub fn Configuration::is_screen_wide_color_gamut(self : Configuration) -> Bool {
  let value = m_configuration__is_screen_wide_color_gamut.invoke_bool_0(self.0)
  value
}

///|
let m_configuration__layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"getLayoutDirection", b"()I", false,
)

///|
/// Return the layout direction.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#getLayoutDirection()>
pub fn Configuration::layout_direction(self : Configuration) -> Int32 {
  let value = m_configuration__layout_direction.invoke_i32_0(self.0)
  value
}

///|
let m_configuration__locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"getLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Get the locale list.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#getLocales()>
pub fn Configuration::locales(self : Configuration) -> @AndroidOs.LocaleList {
  let value = m_configuration__locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
let m_configuration__need_new_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"needNewResources", b"(II)Z", true,
)

///|
/// Determines if a new resource needs to be loaded from the bit set of configuration changes returned by `#updateFrom(Configuration)`.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#needNewResources(int,%20int)>
pub fn Configuration::need_new_resources(
  config_changes : Int32,
  interesting_changes : Int32,
) -> Bool {
  let args = m_configuration__need_new_resources.borrow_args(2)
  args.set_i32(0, config_changes)
  args.set_i32(1, interesting_changes)
  let value = m_configuration__need_new_resources.invoke_static_bool(args)
  m_configuration__need_new_resources.release_args()
  value
}

///|
let m_configuration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"<init>", b"()V", false,
)

///|
/// Construct an invalid Configuration.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#Configuration()>
pub fn Configuration::new() -> Configuration {
  let made = m_configuration__new.invoke_new_0()
  match made {
    Some(obj) => Configuration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Configuration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_configuration__new_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"<init>", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Makes a deep copy suitable for modification.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#Configuration(android.content.res.Configuration)>
pub fn[T : IsConfiguration] Configuration::new_configuration(
  o : T,
) -> Configuration {
  let made = m_configuration__new_configuration.invoke_new_obj(
    o.as_configuration().as_jobject(),
  )
  match made {
    Some(obj) => Configuration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Configuration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_configuration__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Configuration::read_from_parcel(
  self : Configuration,
  source : T,
) -> Unit {
  m_configuration__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_configuration__set_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"setLayoutDirection", b"(Ljava/util/Locale;)V",
  false,
)

///|
/// Set the layout direction from a Locale.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#setLayoutDirection(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] Configuration::set_layout_direction(
  self : Configuration,
  loc : T,
) -> Unit {
  m_configuration__set_layout_direction.invoke_void_obj(
    self.0,
    loc.as_locale().as_jobject(),
  )
}

///|
let m_configuration__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"setLocale", b"(Ljava/util/Locale;)V", false,
)

///|
/// Set the locale list to a list of just one locale.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#setLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] Configuration::set_locale(
  self : Configuration,
  loc : T?,
) -> Unit {
  let held0 = match loc {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  m_configuration__set_locale.invoke_void_obj(self.0, held0)
}

///|
let m_configuration__set_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"setLocales", b"(Landroid/os/LocaleList;)V",
  false,
)

///|
/// Set the locale list.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#setLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] Configuration::set_locales(
  self : Configuration,
  locales : T?,
) -> Unit {
  let held0 = match locales {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale_list().as_jobject()
  }
  m_configuration__set_locales.invoke_void_obj(self.0, held0)
}

///|
let m_configuration__set_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"setTo", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Sets the fields in this object to those in the given Configuration.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#setTo(android.content.res.Configuration)>
pub fn[T : IsConfiguration] Configuration::set_to(
  self : Configuration,
  o : T,
) -> Unit {
  m_configuration__set_to.invoke_void_obj(
    self.0,
    o.as_configuration().as_jobject(),
  )
}

///|
let m_configuration__set_to_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"setToDefaults", b"()V", false,
)

///|
/// Set this object to the system defaults.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#setToDefaults()>
pub fn Configuration::set_to_defaults(self : Configuration) -> Unit {
  m_configuration__set_to_defaults.invoke_void_0(self.0)
}

///|
let m_configuration__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#toString()>
pub fn Configuration::to_string_(self : Configuration) -> String? {
  let value = m_configuration__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_configuration__update_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"updateFrom", b"(Landroid/content/res/Configuration;)I",
  false,
)

///|
/// Copies the fields from delta into this Configuration object, keeping track of which ones have changed.
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#updateFrom(android.content.res.Configuration)>
pub fn[T : IsConfiguration] Configuration::update_from(
  self : Configuration,
  delta : T,
) -> Int32 {
  let value = m_configuration__update_from.invoke_i32_obj(
    self.0,
    delta.as_configuration().as_jobject(),
  )
  value
}

///|
let m_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Configuration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Configuration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Configuration::write_to_parcel(
  self : Configuration,
  dest : T,
  flags : Int32,
) -> Unit {
  m_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Configuration::cast(
  obj : T,
) -> Configuration? {
  @JniRuntime.cast(obj.as_jobject())
}
