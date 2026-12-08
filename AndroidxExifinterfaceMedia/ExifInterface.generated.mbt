///|
/// This is a class for reading and writing Exif tags in various image file formats.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface>
/// java: androidx.exifinterface.media.ExifInterface
pub struct ExifInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExifInterface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExifInterface with fn from_jobject(obj) {
  ExifInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExifInterface with fn static_class_name() {
  Some(b"androidx/exifinterface/media/ExifInterface")
}

///|
pub impl Eq for ExifInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExifInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExifInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExifInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExifInterface with Eq::{equal, not_equal}

///|
pub extend ExifInterface with Hash::{hash_combine, hash}

///|
pub extend ExifInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for ExifInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExifInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExifInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsExifInterface {
  fn as_exif_interface(Self) -> ExifInterface
}

///|
pub impl IsExifInterface for ExifInterface with fn as_exif_interface(self) {
  self
}

///|
pub extend ExifInterface with IsExifInterface::{as_exif_interface}

///|
pub impl @JavaLang.IsObject for ExifInterface with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExifInterface with @JavaLang.IsObject::{as_object}

///|
let f_exif_interface__altitude_above_sea_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"ALTITUDE_ABOVE_SEA_LEVEL", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ALTITUDE_ABOVE_SEA_LEVEL>
pub fn ExifInterface::get_altitude_above_sea_level() -> Int16 {
  f_exif_interface__altitude_above_sea_level.get_static_i16()
}

///|
let f_exif_interface__altitude_below_sea_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"ALTITUDE_BELOW_SEA_LEVEL", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ALTITUDE_BELOW_SEA_LEVEL>
pub fn ExifInterface::get_altitude_below_sea_level() -> Int16 {
  f_exif_interface__altitude_below_sea_level.get_static_i16()
}

///|
let f_exif_interface__bits_per_sample_greyscale_1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"BITS_PER_SAMPLE_GREYSCALE_1",
  b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#BITS_PER_SAMPLE_GREYSCALE_1>
pub fn ExifInterface::get_bits_per_sample_greyscale_1() -> @JniRuntime.JIntArray? {
  match f_exif_interface__bits_per_sample_greyscale_1.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_exif_interface__bits_per_sample_greyscale_2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"BITS_PER_SAMPLE_GREYSCALE_2",
  b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#BITS_PER_SAMPLE_GREYSCALE_2>
pub fn ExifInterface::get_bits_per_sample_greyscale_2() -> @JniRuntime.JIntArray? {
  match f_exif_interface__bits_per_sample_greyscale_2.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_exif_interface__bits_per_sample_rgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"BITS_PER_SAMPLE_RGB", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#BITS_PER_SAMPLE_RGB>
pub fn ExifInterface::get_bits_per_sample_rgb() -> @JniRuntime.JIntArray? {
  match f_exif_interface__bits_per_sample_rgb.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#COLOR_SPACE_S_RGB>
pub const ExifInterface_COLOR_SPACE_S_RGB : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#COLOR_SPACE_UNCALIBRATED>
pub const ExifInterface_COLOR_SPACE_UNCALIBRATED : Int32 = 65535

///|
let f_exif_interface__contrast_hard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"CONTRAST_HARD", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#CONTRAST_HARD>
pub fn ExifInterface::get_contrast_hard() -> Int16 {
  f_exif_interface__contrast_hard.get_static_i16()
}

///|
let f_exif_interface__contrast_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"CONTRAST_NORMAL", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#CONTRAST_NORMAL>
pub fn ExifInterface::get_contrast_normal() -> Int16 {
  f_exif_interface__contrast_normal.get_static_i16()
}

///|
let f_exif_interface__contrast_soft : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"CONTRAST_SOFT", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#CONTRAST_SOFT>
pub fn ExifInterface::get_contrast_soft() -> Int16 {
  f_exif_interface__contrast_soft.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#DATA_DEFLATE_ZIP>
pub const ExifInterface_DATA_DEFLATE_ZIP : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#DATA_HUFFMAN_COMPRESSED>
pub const ExifInterface_DATA_HUFFMAN_COMPRESSED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#DATA_JPEG>
pub const ExifInterface_DATA_JPEG : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#DATA_JPEG_COMPRESSED>
pub const ExifInterface_DATA_JPEG_COMPRESSED : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#DATA_LOSSY_JPEG>
pub const ExifInterface_DATA_LOSSY_JPEG : Int32 = 34892

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#DATA_PACK_BITS_COMPRESSED>
pub const ExifInterface_DATA_PACK_BITS_COMPRESSED : Int32 = 32773

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#DATA_UNCOMPRESSED>
pub const ExifInterface_DATA_UNCOMPRESSED : Int32 = 1

///|
let f_exif_interface__exposure_mode_auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_MODE_AUTO", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_MODE_AUTO>
pub fn ExifInterface::get_exposure_mode_auto() -> Int16 {
  f_exif_interface__exposure_mode_auto.get_static_i16()
}

///|
let f_exif_interface__exposure_mode_auto_bracket : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_MODE_AUTO_BRACKET", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_MODE_AUTO_BRACKET>
pub fn ExifInterface::get_exposure_mode_auto_bracket() -> Int16 {
  f_exif_interface__exposure_mode_auto_bracket.get_static_i16()
}

///|
let f_exif_interface__exposure_mode_manual : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_MODE_MANUAL", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_MODE_MANUAL>
pub fn ExifInterface::get_exposure_mode_manual() -> Int16 {
  f_exif_interface__exposure_mode_manual.get_static_i16()
}

///|
let f_exif_interface__exposure_program_action : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_ACTION", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_ACTION>
pub fn ExifInterface::get_exposure_program_action() -> Int16 {
  f_exif_interface__exposure_program_action.get_static_i16()
}

///|
let f_exif_interface__exposure_program_aperture_priority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_APERTURE_PRIORITY",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_APERTURE_PRIORITY>
pub fn ExifInterface::get_exposure_program_aperture_priority() -> Int16 {
  f_exif_interface__exposure_program_aperture_priority.get_static_i16()
}

///|
let f_exif_interface__exposure_program_creative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_CREATIVE", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_CREATIVE>
pub fn ExifInterface::get_exposure_program_creative() -> Int16 {
  f_exif_interface__exposure_program_creative.get_static_i16()
}

///|
let f_exif_interface__exposure_program_landscape_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_LANDSCAPE_MODE",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_LANDSCAPE_MODE>
pub fn ExifInterface::get_exposure_program_landscape_mode() -> Int16 {
  f_exif_interface__exposure_program_landscape_mode.get_static_i16()
}

///|
let f_exif_interface__exposure_program_manual : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_MANUAL", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_MANUAL>
pub fn ExifInterface::get_exposure_program_manual() -> Int16 {
  f_exif_interface__exposure_program_manual.get_static_i16()
}

///|
let f_exif_interface__exposure_program_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_NORMAL", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_NORMAL>
pub fn ExifInterface::get_exposure_program_normal() -> Int16 {
  f_exif_interface__exposure_program_normal.get_static_i16()
}

///|
let f_exif_interface__exposure_program_not_defined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_NOT_DEFINED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_NOT_DEFINED>
pub fn ExifInterface::get_exposure_program_not_defined() -> Int16 {
  f_exif_interface__exposure_program_not_defined.get_static_i16()
}

///|
let f_exif_interface__exposure_program_portrait_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_PORTRAIT_MODE",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_PORTRAIT_MODE>
pub fn ExifInterface::get_exposure_program_portrait_mode() -> Int16 {
  f_exif_interface__exposure_program_portrait_mode.get_static_i16()
}

///|
let f_exif_interface__exposure_program_shutter_priority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"EXPOSURE_PROGRAM_SHUTTER_PRIORITY",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#EXPOSURE_PROGRAM_SHUTTER_PRIORITY>
pub fn ExifInterface::get_exposure_program_shutter_priority() -> Int16 {
  f_exif_interface__exposure_program_shutter_priority.get_static_i16()
}

///|
let f_exif_interface__file_source_dsc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FILE_SOURCE_DSC", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FILE_SOURCE_DSC>
pub fn ExifInterface::get_file_source_dsc() -> Int16 {
  f_exif_interface__file_source_dsc.get_static_i16()
}

///|
let f_exif_interface__file_source_other : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FILE_SOURCE_OTHER", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FILE_SOURCE_OTHER>
pub fn ExifInterface::get_file_source_other() -> Int16 {
  f_exif_interface__file_source_other.get_static_i16()
}

///|
let f_exif_interface__file_source_reflex_scanner : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FILE_SOURCE_REFLEX_SCANNER", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FILE_SOURCE_REFLEX_SCANNER>
pub fn ExifInterface::get_file_source_reflex_scanner() -> Int16 {
  f_exif_interface__file_source_reflex_scanner.get_static_i16()
}

///|
let f_exif_interface__file_source_transparent_scanner : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FILE_SOURCE_TRANSPARENT_SCANNER",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FILE_SOURCE_TRANSPARENT_SCANNER>
pub fn ExifInterface::get_file_source_transparent_scanner() -> Int16 {
  f_exif_interface__file_source_transparent_scanner.get_static_i16()
}

///|
let f_exif_interface__flag_flash_fired : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_FIRED", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_FIRED>
pub fn ExifInterface::get_flag_flash_fired() -> Int16 {
  f_exif_interface__flag_flash_fired.get_static_i16()
}

///|
let f_exif_interface__flag_flash_mode_auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_MODE_AUTO", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_MODE_AUTO>
pub fn ExifInterface::get_flag_flash_mode_auto() -> Int16 {
  f_exif_interface__flag_flash_mode_auto.get_static_i16()
}

///|
let f_exif_interface__flag_flash_mode_compulsory_firing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_MODE_COMPULSORY_FIRING",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_MODE_COMPULSORY_FIRING>
pub fn ExifInterface::get_flag_flash_mode_compulsory_firing() -> Int16 {
  f_exif_interface__flag_flash_mode_compulsory_firing.get_static_i16()
}

///|
let f_exif_interface__flag_flash_mode_compulsory_suppression : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_MODE_COMPULSORY_SUPPRESSION",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_MODE_COMPULSORY_SUPPRESSION>
pub fn ExifInterface::get_flag_flash_mode_compulsory_suppression() -> Int16 {
  f_exif_interface__flag_flash_mode_compulsory_suppression.get_static_i16()
}

///|
let f_exif_interface__flag_flash_no_flash_function : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_NO_FLASH_FUNCTION",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_NO_FLASH_FUNCTION>
pub fn ExifInterface::get_flag_flash_no_flash_function() -> Int16 {
  f_exif_interface__flag_flash_no_flash_function.get_static_i16()
}

///|
let f_exif_interface__flag_flash_red_eye_supported : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_RED_EYE_SUPPORTED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_RED_EYE_SUPPORTED>
pub fn ExifInterface::get_flag_flash_red_eye_supported() -> Int16 {
  f_exif_interface__flag_flash_red_eye_supported.get_static_i16()
}

///|
let f_exif_interface__flag_flash_return_light_detected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_RETURN_LIGHT_DETECTED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_RETURN_LIGHT_DETECTED>
pub fn ExifInterface::get_flag_flash_return_light_detected() -> Int16 {
  f_exif_interface__flag_flash_return_light_detected.get_static_i16()
}

///|
let f_exif_interface__flag_flash_return_light_not_detected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FLAG_FLASH_RETURN_LIGHT_NOT_DETECTED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FLAG_FLASH_RETURN_LIGHT_NOT_DETECTED>
pub fn ExifInterface::get_flag_flash_return_light_not_detected() -> Int16 {
  f_exif_interface__flag_flash_return_light_not_detected.get_static_i16()
}

///|
let f_exif_interface__format_chunky : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FORMAT_CHUNKY", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FORMAT_CHUNKY>
pub fn ExifInterface::get_format_chunky() -> Int16 {
  f_exif_interface__format_chunky.get_static_i16()
}

///|
let f_exif_interface__format_planar : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"FORMAT_PLANAR", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#FORMAT_PLANAR>
pub fn ExifInterface::get_format_planar() -> Int16 {
  f_exif_interface__format_planar.get_static_i16()
}

///|
let f_exif_interface__gain_control_high_gain_down : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"GAIN_CONTROL_HIGH_GAIN_DOWN",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GAIN_CONTROL_HIGH_GAIN_DOWN>
pub fn ExifInterface::get_gain_control_high_gain_down() -> Int16 {
  f_exif_interface__gain_control_high_gain_down.get_static_i16()
}

///|
let f_exif_interface__gain_control_high_gain_up : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"GAIN_CONTROL_HIGH_GAIN_UP", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GAIN_CONTROL_HIGH_GAIN_UP>
pub fn ExifInterface::get_gain_control_high_gain_up() -> Int16 {
  f_exif_interface__gain_control_high_gain_up.get_static_i16()
}

///|
let f_exif_interface__gain_control_low_gain_down : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"GAIN_CONTROL_LOW_GAIN_DOWN", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GAIN_CONTROL_LOW_GAIN_DOWN>
pub fn ExifInterface::get_gain_control_low_gain_down() -> Int16 {
  f_exif_interface__gain_control_low_gain_down.get_static_i16()
}

///|
let f_exif_interface__gain_control_low_gain_up : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"GAIN_CONTROL_LOW_GAIN_UP", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GAIN_CONTROL_LOW_GAIN_UP>
pub fn ExifInterface::get_gain_control_low_gain_up() -> Int16 {
  f_exif_interface__gain_control_low_gain_up.get_static_i16()
}

///|
let f_exif_interface__gain_control_none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"GAIN_CONTROL_NONE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GAIN_CONTROL_NONE>
pub fn ExifInterface::get_gain_control_none() -> Int16 {
  f_exif_interface__gain_control_none.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_DIRECTION_MAGNETIC>
pub const ExifInterface_GPS_DIRECTION_MAGNETIC : String = "M"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_DIRECTION_TRUE>
pub const ExifInterface_GPS_DIRECTION_TRUE : String = "T"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_DISTANCE_KILOMETERS>
pub const ExifInterface_GPS_DISTANCE_KILOMETERS : String = "K"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_DISTANCE_MILES>
pub const ExifInterface_GPS_DISTANCE_MILES : String = "M"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_DISTANCE_NAUTICAL_MILES>
pub const ExifInterface_GPS_DISTANCE_NAUTICAL_MILES : String = "N"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_MEASUREMENT_2D>
pub const ExifInterface_GPS_MEASUREMENT_2D : String = "2"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_MEASUREMENT_3D>
pub const ExifInterface_GPS_MEASUREMENT_3D : String = "3"

///|
let f_exif_interface__gps_measurement_differential_corrected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"GPS_MEASUREMENT_DIFFERENTIAL_CORRECTED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_MEASUREMENT_DIFFERENTIAL_CORRECTED>
pub fn ExifInterface::get_gps_measurement_differential_corrected() -> Int16 {
  f_exif_interface__gps_measurement_differential_corrected.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_MEASUREMENT_INTERRUPTED>
pub const ExifInterface_GPS_MEASUREMENT_INTERRUPTED : String = "V"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_MEASUREMENT_IN_PROGRESS>
pub const ExifInterface_GPS_MEASUREMENT_IN_PROGRESS : String = "A"

///|
let f_exif_interface__gps_measurement_no_differential : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"GPS_MEASUREMENT_NO_DIFFERENTIAL",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_MEASUREMENT_NO_DIFFERENTIAL>
pub fn ExifInterface::get_gps_measurement_no_differential() -> Int16 {
  f_exif_interface__gps_measurement_no_differential.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_SPEED_KILOMETERS_PER_HOUR>
pub const ExifInterface_GPS_SPEED_KILOMETERS_PER_HOUR : String = "K"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_SPEED_KNOTS>
pub const ExifInterface_GPS_SPEED_KNOTS : String = "N"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#GPS_SPEED_MILES_PER_HOUR>
pub const ExifInterface_GPS_SPEED_MILES_PER_HOUR : String = "M"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LATITUDE_NORTH>
pub const ExifInterface_LATITUDE_NORTH : String = "N"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LATITUDE_SOUTH>
pub const ExifInterface_LATITUDE_SOUTH : String = "S"

///|
let f_exif_interface__light_source_cloudy_weather : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_CLOUDY_WEATHER",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_CLOUDY_WEATHER>
pub fn ExifInterface::get_light_source_cloudy_weather() -> Int16 {
  f_exif_interface__light_source_cloudy_weather.get_static_i16()
}

///|
let f_exif_interface__light_source_cool_white_fluorescent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_COOL_WHITE_FLUORESCENT",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_COOL_WHITE_FLUORESCENT>
pub fn ExifInterface::get_light_source_cool_white_fluorescent() -> Int16 {
  f_exif_interface__light_source_cool_white_fluorescent.get_static_i16()
}

///|
let f_exif_interface__light_source_d50 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_D50", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_D50>
pub fn ExifInterface::get_light_source_d50() -> Int16 {
  f_exif_interface__light_source_d50.get_static_i16()
}

///|
let f_exif_interface__light_source_d55 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_D55", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_D55>
pub fn ExifInterface::get_light_source_d55() -> Int16 {
  f_exif_interface__light_source_d55.get_static_i16()
}

///|
let f_exif_interface__light_source_d65 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_D65", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_D65>
pub fn ExifInterface::get_light_source_d65() -> Int16 {
  f_exif_interface__light_source_d65.get_static_i16()
}

///|
let f_exif_interface__light_source_d75 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_D75", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_D75>
pub fn ExifInterface::get_light_source_d75() -> Int16 {
  f_exif_interface__light_source_d75.get_static_i16()
}

///|
let f_exif_interface__light_source_daylight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_DAYLIGHT", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_DAYLIGHT>
pub fn ExifInterface::get_light_source_daylight() -> Int16 {
  f_exif_interface__light_source_daylight.get_static_i16()
}

///|
let f_exif_interface__light_source_daylight_fluorescent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_DAYLIGHT_FLUORESCENT",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_DAYLIGHT_FLUORESCENT>
pub fn ExifInterface::get_light_source_daylight_fluorescent() -> Int16 {
  f_exif_interface__light_source_daylight_fluorescent.get_static_i16()
}

///|
let f_exif_interface__light_source_day_white_fluorescent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_DAY_WHITE_FLUORESCENT",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_DAY_WHITE_FLUORESCENT>
pub fn ExifInterface::get_light_source_day_white_fluorescent() -> Int16 {
  f_exif_interface__light_source_day_white_fluorescent.get_static_i16()
}

///|
let f_exif_interface__light_source_fine_weather : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_FINE_WEATHER", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_FINE_WEATHER>
pub fn ExifInterface::get_light_source_fine_weather() -> Int16 {
  f_exif_interface__light_source_fine_weather.get_static_i16()
}

///|
let f_exif_interface__light_source_flash : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_FLASH", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_FLASH>
pub fn ExifInterface::get_light_source_flash() -> Int16 {
  f_exif_interface__light_source_flash.get_static_i16()
}

///|
let f_exif_interface__light_source_fluorescent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_FLUORESCENT", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_FLUORESCENT>
pub fn ExifInterface::get_light_source_fluorescent() -> Int16 {
  f_exif_interface__light_source_fluorescent.get_static_i16()
}

///|
let f_exif_interface__light_source_iso_studio_tungsten : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_ISO_STUDIO_TUNGSTEN",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_ISO_STUDIO_TUNGSTEN>
pub fn ExifInterface::get_light_source_iso_studio_tungsten() -> Int16 {
  f_exif_interface__light_source_iso_studio_tungsten.get_static_i16()
}

///|
let f_exif_interface__light_source_other : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_OTHER", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_OTHER>
pub fn ExifInterface::get_light_source_other() -> Int16 {
  f_exif_interface__light_source_other.get_static_i16()
}

///|
let f_exif_interface__light_source_shade : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_SHADE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_SHADE>
pub fn ExifInterface::get_light_source_shade() -> Int16 {
  f_exif_interface__light_source_shade.get_static_i16()
}

///|
let f_exif_interface__light_source_standard_light_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_STANDARD_LIGHT_A",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_STANDARD_LIGHT_A>
pub fn ExifInterface::get_light_source_standard_light_a() -> Int16 {
  f_exif_interface__light_source_standard_light_a.get_static_i16()
}

///|
let f_exif_interface__light_source_standard_light_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_STANDARD_LIGHT_B",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_STANDARD_LIGHT_B>
pub fn ExifInterface::get_light_source_standard_light_b() -> Int16 {
  f_exif_interface__light_source_standard_light_b.get_static_i16()
}

///|
let f_exif_interface__light_source_standard_light_c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_STANDARD_LIGHT_C",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_STANDARD_LIGHT_C>
pub fn ExifInterface::get_light_source_standard_light_c() -> Int16 {
  f_exif_interface__light_source_standard_light_c.get_static_i16()
}

///|
let f_exif_interface__light_source_tungsten : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_TUNGSTEN", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_TUNGSTEN>
pub fn ExifInterface::get_light_source_tungsten() -> Int16 {
  f_exif_interface__light_source_tungsten.get_static_i16()
}

///|
let f_exif_interface__light_source_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_UNKNOWN", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_UNKNOWN>
pub fn ExifInterface::get_light_source_unknown() -> Int16 {
  f_exif_interface__light_source_unknown.get_static_i16()
}

///|
let f_exif_interface__light_source_warm_white_fluorescent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_WARM_WHITE_FLUORESCENT",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_WARM_WHITE_FLUORESCENT>
pub fn ExifInterface::get_light_source_warm_white_fluorescent() -> Int16 {
  f_exif_interface__light_source_warm_white_fluorescent.get_static_i16()
}

///|
let f_exif_interface__light_source_white_fluorescent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"LIGHT_SOURCE_WHITE_FLUORESCENT",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LIGHT_SOURCE_WHITE_FLUORESCENT>
pub fn ExifInterface::get_light_source_white_fluorescent() -> Int16 {
  f_exif_interface__light_source_white_fluorescent.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LONGITUDE_EAST>
pub const ExifInterface_LONGITUDE_EAST : String = "E"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#LONGITUDE_WEST>
pub const ExifInterface_LONGITUDE_WEST : String = "W"

///|
let f_exif_interface__metering_mode_average : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_AVERAGE", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_AVERAGE>
pub fn ExifInterface::get_metering_mode_average() -> Int16 {
  f_exif_interface__metering_mode_average.get_static_i16()
}

///|
let f_exif_interface__metering_mode_center_weight_average : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_CENTER_WEIGHT_AVERAGE",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_CENTER_WEIGHT_AVERAGE>
pub fn ExifInterface::get_metering_mode_center_weight_average() -> Int16 {
  f_exif_interface__metering_mode_center_weight_average.get_static_i16()
}

///|
let f_exif_interface__metering_mode_multi_spot : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_MULTI_SPOT", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_MULTI_SPOT>
pub fn ExifInterface::get_metering_mode_multi_spot() -> Int16 {
  f_exif_interface__metering_mode_multi_spot.get_static_i16()
}

///|
let f_exif_interface__metering_mode_other : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_OTHER", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_OTHER>
pub fn ExifInterface::get_metering_mode_other() -> Int16 {
  f_exif_interface__metering_mode_other.get_static_i16()
}

///|
let f_exif_interface__metering_mode_partial : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_PARTIAL", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_PARTIAL>
pub fn ExifInterface::get_metering_mode_partial() -> Int16 {
  f_exif_interface__metering_mode_partial.get_static_i16()
}

///|
let f_exif_interface__metering_mode_pattern : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_PATTERN", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_PATTERN>
pub fn ExifInterface::get_metering_mode_pattern() -> Int16 {
  f_exif_interface__metering_mode_pattern.get_static_i16()
}

///|
let f_exif_interface__metering_mode_spot : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_SPOT", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_SPOT>
pub fn ExifInterface::get_metering_mode_spot() -> Int16 {
  f_exif_interface__metering_mode_spot.get_static_i16()
}

///|
let f_exif_interface__metering_mode_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"METERING_MODE_UNKNOWN", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#METERING_MODE_UNKNOWN>
pub fn ExifInterface::get_metering_mode_unknown() -> Int16 {
  f_exif_interface__metering_mode_unknown.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_FLIP_HORIZONTAL>
pub const ExifInterface_ORIENTATION_FLIP_HORIZONTAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_FLIP_VERTICAL>
pub const ExifInterface_ORIENTATION_FLIP_VERTICAL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_NORMAL>
pub const ExifInterface_ORIENTATION_NORMAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_ROTATE_180>
pub const ExifInterface_ORIENTATION_ROTATE_180 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_ROTATE_270>
pub const ExifInterface_ORIENTATION_ROTATE_270 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_ROTATE_90>
pub const ExifInterface_ORIENTATION_ROTATE_90 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_TRANSPOSE>
pub const ExifInterface_ORIENTATION_TRANSPOSE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_TRANSVERSE>
pub const ExifInterface_ORIENTATION_TRANSVERSE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIENTATION_UNDEFINED>
pub const ExifInterface_ORIENTATION_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ORIGINAL_RESOLUTION_IMAGE>
pub const ExifInterface_ORIGINAL_RESOLUTION_IMAGE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#PHOTOMETRIC_INTERPRETATION_BLACK_IS_ZERO>
pub const ExifInterface_PHOTOMETRIC_INTERPRETATION_BLACK_IS_ZERO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#PHOTOMETRIC_INTERPRETATION_RGB>
pub const ExifInterface_PHOTOMETRIC_INTERPRETATION_RGB : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#PHOTOMETRIC_INTERPRETATION_WHITE_IS_ZERO>
pub const ExifInterface_PHOTOMETRIC_INTERPRETATION_WHITE_IS_ZERO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#PHOTOMETRIC_INTERPRETATION_YCBCR>
pub const ExifInterface_PHOTOMETRIC_INTERPRETATION_YCBCR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#REDUCED_RESOLUTION_IMAGE>
pub const ExifInterface_REDUCED_RESOLUTION_IMAGE : Int32 = 1

///|
let f_exif_interface__rendered_process_custom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"RENDERED_PROCESS_CUSTOM", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#RENDERED_PROCESS_CUSTOM>
pub fn ExifInterface::get_rendered_process_custom() -> Int16 {
  f_exif_interface__rendered_process_custom.get_static_i16()
}

///|
let f_exif_interface__rendered_process_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"RENDERED_PROCESS_NORMAL", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#RENDERED_PROCESS_NORMAL>
pub fn ExifInterface::get_rendered_process_normal() -> Int16 {
  f_exif_interface__rendered_process_normal.get_static_i16()
}

///|
let f_exif_interface__resolution_unit_centimeters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"RESOLUTION_UNIT_CENTIMETERS",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#RESOLUTION_UNIT_CENTIMETERS>
pub fn ExifInterface::get_resolution_unit_centimeters() -> Int16 {
  f_exif_interface__resolution_unit_centimeters.get_static_i16()
}

///|
let f_exif_interface__resolution_unit_inches : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"RESOLUTION_UNIT_INCHES", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#RESOLUTION_UNIT_INCHES>
pub fn ExifInterface::get_resolution_unit_inches() -> Int16 {
  f_exif_interface__resolution_unit_inches.get_static_i16()
}

///|
let f_exif_interface__saturation_high : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SATURATION_HIGH", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SATURATION_HIGH>
pub fn ExifInterface::get_saturation_high() -> Int16 {
  f_exif_interface__saturation_high.get_static_i16()
}

///|
let f_exif_interface__saturation_low : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SATURATION_LOW", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SATURATION_LOW>
pub fn ExifInterface::get_saturation_low() -> Int16 {
  f_exif_interface__saturation_low.get_static_i16()
}

///|
let f_exif_interface__saturation_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SATURATION_NORMAL", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SATURATION_NORMAL>
pub fn ExifInterface::get_saturation_normal() -> Int16 {
  f_exif_interface__saturation_normal.get_static_i16()
}

///|
let f_exif_interface__scene_capture_type_landscape : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SCENE_CAPTURE_TYPE_LANDSCAPE",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SCENE_CAPTURE_TYPE_LANDSCAPE>
pub fn ExifInterface::get_scene_capture_type_landscape() -> Int16 {
  f_exif_interface__scene_capture_type_landscape.get_static_i16()
}

///|
let f_exif_interface__scene_capture_type_night : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SCENE_CAPTURE_TYPE_NIGHT", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SCENE_CAPTURE_TYPE_NIGHT>
pub fn ExifInterface::get_scene_capture_type_night() -> Int16 {
  f_exif_interface__scene_capture_type_night.get_static_i16()
}

///|
let f_exif_interface__scene_capture_type_portrait : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SCENE_CAPTURE_TYPE_PORTRAIT",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SCENE_CAPTURE_TYPE_PORTRAIT>
pub fn ExifInterface::get_scene_capture_type_portrait() -> Int16 {
  f_exif_interface__scene_capture_type_portrait.get_static_i16()
}

///|
let f_exif_interface__scene_capture_type_standard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SCENE_CAPTURE_TYPE_STANDARD",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SCENE_CAPTURE_TYPE_STANDARD>
pub fn ExifInterface::get_scene_capture_type_standard() -> Int16 {
  f_exif_interface__scene_capture_type_standard.get_static_i16()
}

///|
let f_exif_interface__scene_type_directly_photographed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SCENE_TYPE_DIRECTLY_PHOTOGRAPHED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SCENE_TYPE_DIRECTLY_PHOTOGRAPHED>
pub fn ExifInterface::get_scene_type_directly_photographed() -> Int16 {
  f_exif_interface__scene_type_directly_photographed.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_iso_speed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_ISO_SPEED", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_ISO_SPEED>
pub fn ExifInterface::get_sensitivity_type_iso_speed() -> Int16 {
  f_exif_interface__sensitivity_type_iso_speed.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_rei : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_REI", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_REI>
pub fn ExifInterface::get_sensitivity_type_rei() -> Int16 {
  f_exif_interface__sensitivity_type_rei.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_rei_and_iso : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_REI_AND_ISO",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_REI_AND_ISO>
pub fn ExifInterface::get_sensitivity_type_rei_and_iso() -> Int16 {
  f_exif_interface__sensitivity_type_rei_and_iso.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_sos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_SOS", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_SOS>
pub fn ExifInterface::get_sensitivity_type_sos() -> Int16 {
  f_exif_interface__sensitivity_type_sos.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_sos_and_iso : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_SOS_AND_ISO",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_SOS_AND_ISO>
pub fn ExifInterface::get_sensitivity_type_sos_and_iso() -> Int16 {
  f_exif_interface__sensitivity_type_sos_and_iso.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_sos_and_rei : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_SOS_AND_REI",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_SOS_AND_REI>
pub fn ExifInterface::get_sensitivity_type_sos_and_rei() -> Int16 {
  f_exif_interface__sensitivity_type_sos_and_rei.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_sos_and_rei_and_iso : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_SOS_AND_REI_AND_ISO",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_SOS_AND_REI_AND_ISO>
pub fn ExifInterface::get_sensitivity_type_sos_and_rei_and_iso() -> Int16 {
  f_exif_interface__sensitivity_type_sos_and_rei_and_iso.get_static_i16()
}

///|
let f_exif_interface__sensitivity_type_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSITIVITY_TYPE_UNKNOWN", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSITIVITY_TYPE_UNKNOWN>
pub fn ExifInterface::get_sensitivity_type_unknown() -> Int16 {
  f_exif_interface__sensitivity_type_unknown.get_static_i16()
}

///|
let f_exif_interface__sensor_type_color_sequential : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSOR_TYPE_COLOR_SEQUENTIAL",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSOR_TYPE_COLOR_SEQUENTIAL>
pub fn ExifInterface::get_sensor_type_color_sequential() -> Int16 {
  f_exif_interface__sensor_type_color_sequential.get_static_i16()
}

///|
let f_exif_interface__sensor_type_color_sequential_linear : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSOR_TYPE_COLOR_SEQUENTIAL_LINEAR",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSOR_TYPE_COLOR_SEQUENTIAL_LINEAR>
pub fn ExifInterface::get_sensor_type_color_sequential_linear() -> Int16 {
  f_exif_interface__sensor_type_color_sequential_linear.get_static_i16()
}

///|
let f_exif_interface__sensor_type_not_defined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSOR_TYPE_NOT_DEFINED", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSOR_TYPE_NOT_DEFINED>
pub fn ExifInterface::get_sensor_type_not_defined() -> Int16 {
  f_exif_interface__sensor_type_not_defined.get_static_i16()
}

///|
let f_exif_interface__sensor_type_one_chip : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSOR_TYPE_ONE_CHIP", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSOR_TYPE_ONE_CHIP>
pub fn ExifInterface::get_sensor_type_one_chip() -> Int16 {
  f_exif_interface__sensor_type_one_chip.get_static_i16()
}

///|
let f_exif_interface__sensor_type_three_chip : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSOR_TYPE_THREE_CHIP", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSOR_TYPE_THREE_CHIP>
pub fn ExifInterface::get_sensor_type_three_chip() -> Int16 {
  f_exif_interface__sensor_type_three_chip.get_static_i16()
}

///|
let f_exif_interface__sensor_type_trilinear : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSOR_TYPE_TRILINEAR", b"S",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSOR_TYPE_TRILINEAR>
pub fn ExifInterface::get_sensor_type_trilinear() -> Int16 {
  f_exif_interface__sensor_type_trilinear.get_static_i16()
}

///|
let f_exif_interface__sensor_type_two_chip : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SENSOR_TYPE_TWO_CHIP", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SENSOR_TYPE_TWO_CHIP>
pub fn ExifInterface::get_sensor_type_two_chip() -> Int16 {
  f_exif_interface__sensor_type_two_chip.get_static_i16()
}

///|
let f_exif_interface__sharpness_hard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SHARPNESS_HARD", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SHARPNESS_HARD>
pub fn ExifInterface::get_sharpness_hard() -> Int16 {
  f_exif_interface__sharpness_hard.get_static_i16()
}

///|
let f_exif_interface__sharpness_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SHARPNESS_NORMAL", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SHARPNESS_NORMAL>
pub fn ExifInterface::get_sharpness_normal() -> Int16 {
  f_exif_interface__sharpness_normal.get_static_i16()
}

///|
let f_exif_interface__sharpness_soft : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SHARPNESS_SOFT", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SHARPNESS_SOFT>
pub fn ExifInterface::get_sharpness_soft() -> Int16 {
  f_exif_interface__sharpness_soft.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#STREAM_TYPE_EXIF_DATA_ONLY>
pub const ExifInterface_STREAM_TYPE_EXIF_DATA_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#STREAM_TYPE_FULL_IMAGE_DATA>
pub const ExifInterface_STREAM_TYPE_FULL_IMAGE_DATA : Int32 = 0

///|
let f_exif_interface__subject_distance_range_close_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SUBJECT_DISTANCE_RANGE_CLOSE_VIEW",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SUBJECT_DISTANCE_RANGE_CLOSE_VIEW>
pub fn ExifInterface::get_subject_distance_range_close_view() -> Int16 {
  f_exif_interface__subject_distance_range_close_view.get_static_i16()
}

///|
let f_exif_interface__subject_distance_range_distant_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SUBJECT_DISTANCE_RANGE_DISTANT_VIEW",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SUBJECT_DISTANCE_RANGE_DISTANT_VIEW>
pub fn ExifInterface::get_subject_distance_range_distant_view() -> Int16 {
  f_exif_interface__subject_distance_range_distant_view.get_static_i16()
}

///|
let f_exif_interface__subject_distance_range_macro : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SUBJECT_DISTANCE_RANGE_MACRO",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SUBJECT_DISTANCE_RANGE_MACRO>
pub fn ExifInterface::get_subject_distance_range_macro() -> Int16 {
  f_exif_interface__subject_distance_range_macro.get_static_i16()
}

///|
let f_exif_interface__subject_distance_range_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"SUBJECT_DISTANCE_RANGE_UNKNOWN",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#SUBJECT_DISTANCE_RANGE_UNKNOWN>
pub fn ExifInterface::get_subject_distance_range_unknown() -> Int16 {
  f_exif_interface__subject_distance_range_unknown.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_APERTURE_VALUE>
pub const ExifInterface_TAG_APERTURE_VALUE : String = "ApertureValue"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ARTIST>
pub const ExifInterface_TAG_ARTIST : String = "Artist"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_BITS_PER_SAMPLE>
pub const ExifInterface_TAG_BITS_PER_SAMPLE : String = "BitsPerSample"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_BODY_SERIAL_NUMBER>
pub const ExifInterface_TAG_BODY_SERIAL_NUMBER : String = "BodySerialNumber"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_BRIGHTNESS_VALUE>
pub const ExifInterface_TAG_BRIGHTNESS_VALUE : String = "BrightnessValue"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_CAMARA_OWNER_NAME>
pub const ExifInterface_TAG_CAMARA_OWNER_NAME : String = "CameraOwnerName"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_CAMERA_OWNER_NAME>
pub const ExifInterface_TAG_CAMERA_OWNER_NAME : String = "CameraOwnerName"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_CFA_PATTERN>
pub const ExifInterface_TAG_CFA_PATTERN : String = "CFAPattern"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_COLOR_SPACE>
pub const ExifInterface_TAG_COLOR_SPACE : String = "ColorSpace"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_COMPONENTS_CONFIGURATION>
pub const ExifInterface_TAG_COMPONENTS_CONFIGURATION : String = "ComponentsConfiguration"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_COMPRESSED_BITS_PER_PIXEL>
pub const ExifInterface_TAG_COMPRESSED_BITS_PER_PIXEL : String = "CompressedBitsPerPixel"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_COMPRESSION>
pub const ExifInterface_TAG_COMPRESSION : String = "Compression"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_CONTRAST>
pub const ExifInterface_TAG_CONTRAST : String = "Contrast"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_COPYRIGHT>
pub const ExifInterface_TAG_COPYRIGHT : String = "Copyright"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_CUSTOM_RENDERED>
pub const ExifInterface_TAG_CUSTOM_RENDERED : String = "CustomRendered"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_DATETIME>
pub const ExifInterface_TAG_DATETIME : String = "DateTime"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_DATETIME_DIGITIZED>
pub const ExifInterface_TAG_DATETIME_DIGITIZED : String = "DateTimeDigitized"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_DATETIME_ORIGINAL>
pub const ExifInterface_TAG_DATETIME_ORIGINAL : String = "DateTimeOriginal"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_DEFAULT_CROP_SIZE>
pub const ExifInterface_TAG_DEFAULT_CROP_SIZE : String = "DefaultCropSize"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_DEVICE_SETTING_DESCRIPTION>
pub const ExifInterface_TAG_DEVICE_SETTING_DESCRIPTION : String = "DeviceSettingDescription"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_DIGITAL_ZOOM_RATIO>
pub const ExifInterface_TAG_DIGITAL_ZOOM_RATIO : String = "DigitalZoomRatio"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_DNG_VERSION>
pub const ExifInterface_TAG_DNG_VERSION : String = "DNGVersion"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_EXIF_VERSION>
pub const ExifInterface_TAG_EXIF_VERSION : String = "ExifVersion"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_EXPOSURE_BIAS_VALUE>
pub const ExifInterface_TAG_EXPOSURE_BIAS_VALUE : String = "ExposureBiasValue"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_EXPOSURE_INDEX>
pub const ExifInterface_TAG_EXPOSURE_INDEX : String = "ExposureIndex"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_EXPOSURE_MODE>
pub const ExifInterface_TAG_EXPOSURE_MODE : String = "ExposureMode"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_EXPOSURE_PROGRAM>
pub const ExifInterface_TAG_EXPOSURE_PROGRAM : String = "ExposureProgram"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_EXPOSURE_TIME>
pub const ExifInterface_TAG_EXPOSURE_TIME : String = "ExposureTime"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FILE_SOURCE>
pub const ExifInterface_TAG_FILE_SOURCE : String = "FileSource"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FLASH>
pub const ExifInterface_TAG_FLASH : String = "Flash"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FLASHPIX_VERSION>
pub const ExifInterface_TAG_FLASHPIX_VERSION : String = "FlashpixVersion"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FLASH_ENERGY>
pub const ExifInterface_TAG_FLASH_ENERGY : String = "FlashEnergy"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FOCAL_LENGTH>
pub const ExifInterface_TAG_FOCAL_LENGTH : String = "FocalLength"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FOCAL_LENGTH_IN_35MM_FILM>
pub const ExifInterface_TAG_FOCAL_LENGTH_IN_35MM_FILM : String = "FocalLengthIn35mmFilm"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FOCAL_PLANE_RESOLUTION_UNIT>
pub const ExifInterface_TAG_FOCAL_PLANE_RESOLUTION_UNIT : String = "FocalPlaneResolutionUnit"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FOCAL_PLANE_X_RESOLUTION>
pub const ExifInterface_TAG_FOCAL_PLANE_X_RESOLUTION : String = "FocalPlaneXResolution"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_FOCAL_PLANE_Y_RESOLUTION>
pub const ExifInterface_TAG_FOCAL_PLANE_Y_RESOLUTION : String = "FocalPlaneYResolution"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_F_NUMBER>
pub const ExifInterface_TAG_F_NUMBER : String = "FNumber"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GAIN_CONTROL>
pub const ExifInterface_TAG_GAIN_CONTROL : String = "GainControl"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GAMMA>
pub const ExifInterface_TAG_GAMMA : String = "Gamma"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_ALTITUDE>
pub const ExifInterface_TAG_GPS_ALTITUDE : String = "GPSAltitude"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_ALTITUDE_REF>
pub const ExifInterface_TAG_GPS_ALTITUDE_REF : String = "GPSAltitudeRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_AREA_INFORMATION>
pub const ExifInterface_TAG_GPS_AREA_INFORMATION : String = "GPSAreaInformation"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DATESTAMP>
pub const ExifInterface_TAG_GPS_DATESTAMP : String = "GPSDateStamp"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_BEARING>
pub const ExifInterface_TAG_GPS_DEST_BEARING : String = "GPSDestBearing"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_BEARING_REF>
pub const ExifInterface_TAG_GPS_DEST_BEARING_REF : String = "GPSDestBearingRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_DISTANCE>
pub const ExifInterface_TAG_GPS_DEST_DISTANCE : String = "GPSDestDistance"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_DISTANCE_REF>
pub const ExifInterface_TAG_GPS_DEST_DISTANCE_REF : String = "GPSDestDistanceRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_LATITUDE>
pub const ExifInterface_TAG_GPS_DEST_LATITUDE : String = "GPSDestLatitude"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_LATITUDE_REF>
pub const ExifInterface_TAG_GPS_DEST_LATITUDE_REF : String = "GPSDestLatitudeRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_LONGITUDE>
pub const ExifInterface_TAG_GPS_DEST_LONGITUDE : String = "GPSDestLongitude"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DEST_LONGITUDE_REF>
pub const ExifInterface_TAG_GPS_DEST_LONGITUDE_REF : String = "GPSDestLongitudeRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DIFFERENTIAL>
pub const ExifInterface_TAG_GPS_DIFFERENTIAL : String = "GPSDifferential"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_DOP>
pub const ExifInterface_TAG_GPS_DOP : String = "GPSDOP"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_H_POSITIONING_ERROR>
pub const ExifInterface_TAG_GPS_H_POSITIONING_ERROR : String = "GPSHPositioningError"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_IMG_DIRECTION>
pub const ExifInterface_TAG_GPS_IMG_DIRECTION : String = "GPSImgDirection"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_IMG_DIRECTION_REF>
pub const ExifInterface_TAG_GPS_IMG_DIRECTION_REF : String = "GPSImgDirectionRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_LATITUDE>
pub const ExifInterface_TAG_GPS_LATITUDE : String = "GPSLatitude"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_LATITUDE_REF>
pub const ExifInterface_TAG_GPS_LATITUDE_REF : String = "GPSLatitudeRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_LONGITUDE>
pub const ExifInterface_TAG_GPS_LONGITUDE : String = "GPSLongitude"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_LONGITUDE_REF>
pub const ExifInterface_TAG_GPS_LONGITUDE_REF : String = "GPSLongitudeRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_MAP_DATUM>
pub const ExifInterface_TAG_GPS_MAP_DATUM : String = "GPSMapDatum"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_MEASURE_MODE>
pub const ExifInterface_TAG_GPS_MEASURE_MODE : String = "GPSMeasureMode"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_PROCESSING_METHOD>
pub const ExifInterface_TAG_GPS_PROCESSING_METHOD : String = "GPSProcessingMethod"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_SATELLITES>
pub const ExifInterface_TAG_GPS_SATELLITES : String = "GPSSatellites"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_SPEED>
pub const ExifInterface_TAG_GPS_SPEED : String = "GPSSpeed"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_SPEED_REF>
pub const ExifInterface_TAG_GPS_SPEED_REF : String = "GPSSpeedRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_STATUS>
pub const ExifInterface_TAG_GPS_STATUS : String = "GPSStatus"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_TIMESTAMP>
pub const ExifInterface_TAG_GPS_TIMESTAMP : String = "GPSTimeStamp"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_TRACK>
pub const ExifInterface_TAG_GPS_TRACK : String = "GPSTrack"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_TRACK_REF>
pub const ExifInterface_TAG_GPS_TRACK_REF : String = "GPSTrackRef"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_GPS_VERSION_ID>
pub const ExifInterface_TAG_GPS_VERSION_ID : String = "GPSVersionID"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_IMAGE_DESCRIPTION>
pub const ExifInterface_TAG_IMAGE_DESCRIPTION : String = "ImageDescription"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_IMAGE_LENGTH>
pub const ExifInterface_TAG_IMAGE_LENGTH : String = "ImageLength"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_IMAGE_UNIQUE_ID>
pub const ExifInterface_TAG_IMAGE_UNIQUE_ID : String = "ImageUniqueID"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_IMAGE_WIDTH>
pub const ExifInterface_TAG_IMAGE_WIDTH : String = "ImageWidth"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_INTEROPERABILITY_INDEX>
pub const ExifInterface_TAG_INTEROPERABILITY_INDEX : String = "InteroperabilityIndex"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ISO_SPEED>
pub const ExifInterface_TAG_ISO_SPEED : String = "ISOSpeed"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ISO_SPEED_LATITUDE_YYY>
pub const ExifInterface_TAG_ISO_SPEED_LATITUDE_YYY : String = "ISOSpeedLatitudeyyy"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ISO_SPEED_LATITUDE_ZZZ>
pub const ExifInterface_TAG_ISO_SPEED_LATITUDE_ZZZ : String = "ISOSpeedLatitudezzz"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ISO_SPEED_RATINGS>
pub const ExifInterface_TAG_ISO_SPEED_RATINGS : String = "ISOSpeedRatings"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_JPEG_INTERCHANGE_FORMAT>
pub const ExifInterface_TAG_JPEG_INTERCHANGE_FORMAT : String = "JPEGInterchangeFormat"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_JPEG_INTERCHANGE_FORMAT_LENGTH>
pub const ExifInterface_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH : String = "JPEGInterchangeFormatLength"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_LENS_MAKE>
pub const ExifInterface_TAG_LENS_MAKE : String = "LensMake"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_LENS_MODEL>
pub const ExifInterface_TAG_LENS_MODEL : String = "LensModel"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_LENS_SERIAL_NUMBER>
pub const ExifInterface_TAG_LENS_SERIAL_NUMBER : String = "LensSerialNumber"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_LENS_SPECIFICATION>
pub const ExifInterface_TAG_LENS_SPECIFICATION : String = "LensSpecification"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_LIGHT_SOURCE>
pub const ExifInterface_TAG_LIGHT_SOURCE : String = "LightSource"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_MAKE>
pub const ExifInterface_TAG_MAKE : String = "Make"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_MAKER_NOTE>
pub const ExifInterface_TAG_MAKER_NOTE : String = "MakerNote"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_MAX_APERTURE_VALUE>
pub const ExifInterface_TAG_MAX_APERTURE_VALUE : String = "MaxApertureValue"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_METERING_MODE>
pub const ExifInterface_TAG_METERING_MODE : String = "MeteringMode"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_MODEL>
pub const ExifInterface_TAG_MODEL : String = "Model"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_NEW_SUBFILE_TYPE>
pub const ExifInterface_TAG_NEW_SUBFILE_TYPE : String = "NewSubfileType"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_OECF>
pub const ExifInterface_TAG_OECF : String = "OECF"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_OFFSET_TIME>
pub const ExifInterface_TAG_OFFSET_TIME : String = "OffsetTime"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_OFFSET_TIME_DIGITIZED>
pub const ExifInterface_TAG_OFFSET_TIME_DIGITIZED : String = "OffsetTimeDigitized"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_OFFSET_TIME_ORIGINAL>
pub const ExifInterface_TAG_OFFSET_TIME_ORIGINAL : String = "OffsetTimeOriginal"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ORF_ASPECT_FRAME>
pub const ExifInterface_TAG_ORF_ASPECT_FRAME : String = "AspectFrame"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ORF_PREVIEW_IMAGE_LENGTH>
pub const ExifInterface_TAG_ORF_PREVIEW_IMAGE_LENGTH : String = "PreviewImageLength"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ORF_PREVIEW_IMAGE_START>
pub const ExifInterface_TAG_ORF_PREVIEW_IMAGE_START : String = "PreviewImageStart"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ORF_THUMBNAIL_IMAGE>
pub const ExifInterface_TAG_ORF_THUMBNAIL_IMAGE : String = "ThumbnailImage"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ORIENTATION>
pub const ExifInterface_TAG_ORIENTATION : String = "Orientation"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_PHOTOGRAPHIC_SENSITIVITY>
pub const ExifInterface_TAG_PHOTOGRAPHIC_SENSITIVITY : String = "PhotographicSensitivity"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_PHOTOMETRIC_INTERPRETATION>
pub const ExifInterface_TAG_PHOTOMETRIC_INTERPRETATION : String = "PhotometricInterpretation"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_PIXEL_X_DIMENSION>
pub const ExifInterface_TAG_PIXEL_X_DIMENSION : String = "PixelXDimension"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_PIXEL_Y_DIMENSION>
pub const ExifInterface_TAG_PIXEL_Y_DIMENSION : String = "PixelYDimension"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_PLANAR_CONFIGURATION>
pub const ExifInterface_TAG_PLANAR_CONFIGURATION : String = "PlanarConfiguration"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_PRIMARY_CHROMATICITIES>
pub const ExifInterface_TAG_PRIMARY_CHROMATICITIES : String = "PrimaryChromaticities"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RECOMMENDED_EXPOSURE_INDEX>
pub const ExifInterface_TAG_RECOMMENDED_EXPOSURE_INDEX : String = "RecommendedExposureIndex"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_REFERENCE_BLACK_WHITE>
pub const ExifInterface_TAG_REFERENCE_BLACK_WHITE : String = "ReferenceBlackWhite"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RELATED_SOUND_FILE>
pub const ExifInterface_TAG_RELATED_SOUND_FILE : String = "RelatedSoundFile"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RESOLUTION_UNIT>
pub const ExifInterface_TAG_RESOLUTION_UNIT : String = "ResolutionUnit"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_ROWS_PER_STRIP>
pub const ExifInterface_TAG_ROWS_PER_STRIP : String = "RowsPerStrip"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RW2_ISO>
pub const ExifInterface_TAG_RW2_ISO : String = "ISO"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RW2_JPG_FROM_RAW>
pub const ExifInterface_TAG_RW2_JPG_FROM_RAW : String = "JpgFromRaw"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RW2_SENSOR_BOTTOM_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_BOTTOM_BORDER : String = "SensorBottomBorder"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RW2_SENSOR_LEFT_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_LEFT_BORDER : String = "SensorLeftBorder"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RW2_SENSOR_RIGHT_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_RIGHT_BORDER : String = "SensorRightBorder"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_RW2_SENSOR_TOP_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_TOP_BORDER : String = "SensorTopBorder"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SAMPLES_PER_PIXEL>
pub const ExifInterface_TAG_SAMPLES_PER_PIXEL : String = "SamplesPerPixel"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SATURATION>
pub const ExifInterface_TAG_SATURATION : String = "Saturation"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SCENE_CAPTURE_TYPE>
pub const ExifInterface_TAG_SCENE_CAPTURE_TYPE : String = "SceneCaptureType"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SCENE_TYPE>
pub const ExifInterface_TAG_SCENE_TYPE : String = "SceneType"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SENSING_METHOD>
pub const ExifInterface_TAG_SENSING_METHOD : String = "SensingMethod"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SENSITIVITY_TYPE>
pub const ExifInterface_TAG_SENSITIVITY_TYPE : String = "SensitivityType"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SHARPNESS>
pub const ExifInterface_TAG_SHARPNESS : String = "Sharpness"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SHUTTER_SPEED_VALUE>
pub const ExifInterface_TAG_SHUTTER_SPEED_VALUE : String = "ShutterSpeedValue"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SOFTWARE>
pub const ExifInterface_TAG_SOFTWARE : String = "Software"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SPATIAL_FREQUENCY_RESPONSE>
pub const ExifInterface_TAG_SPATIAL_FREQUENCY_RESPONSE : String = "SpatialFrequencyResponse"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SPECTRAL_SENSITIVITY>
pub const ExifInterface_TAG_SPECTRAL_SENSITIVITY : String = "SpectralSensitivity"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_STANDARD_OUTPUT_SENSITIVITY>
pub const ExifInterface_TAG_STANDARD_OUTPUT_SENSITIVITY : String = "StandardOutputSensitivity"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_STRIP_BYTE_COUNTS>
pub const ExifInterface_TAG_STRIP_BYTE_COUNTS : String = "StripByteCounts"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_STRIP_OFFSETS>
pub const ExifInterface_TAG_STRIP_OFFSETS : String = "StripOffsets"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBFILE_TYPE>
pub const ExifInterface_TAG_SUBFILE_TYPE : String = "SubfileType"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBJECT_AREA>
pub const ExifInterface_TAG_SUBJECT_AREA : String = "SubjectArea"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBJECT_DISTANCE>
pub const ExifInterface_TAG_SUBJECT_DISTANCE : String = "SubjectDistance"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBJECT_DISTANCE_RANGE>
pub const ExifInterface_TAG_SUBJECT_DISTANCE_RANGE : String = "SubjectDistanceRange"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBJECT_LOCATION>
pub const ExifInterface_TAG_SUBJECT_LOCATION : String = "SubjectLocation"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBSEC_TIME>
pub const ExifInterface_TAG_SUBSEC_TIME : String = "SubSecTime"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBSEC_TIME_DIGITIZED>
pub const ExifInterface_TAG_SUBSEC_TIME_DIGITIZED : String = "SubSecTimeDigitized"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_SUBSEC_TIME_ORIGINAL>
pub const ExifInterface_TAG_SUBSEC_TIME_ORIGINAL : String = "SubSecTimeOriginal"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_THUMBNAIL_IMAGE_LENGTH>
pub const ExifInterface_TAG_THUMBNAIL_IMAGE_LENGTH : String = "ThumbnailImageLength"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_THUMBNAIL_IMAGE_WIDTH>
pub const ExifInterface_TAG_THUMBNAIL_IMAGE_WIDTH : String = "ThumbnailImageWidth"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_THUMBNAIL_ORIENTATION>
pub const ExifInterface_TAG_THUMBNAIL_ORIENTATION : String = "ThumbnailOrientation"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_TRANSFER_FUNCTION>
pub const ExifInterface_TAG_TRANSFER_FUNCTION : String = "TransferFunction"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_USER_COMMENT>
pub const ExifInterface_TAG_USER_COMMENT : String = "UserComment"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_WHITE_BALANCE>
pub const ExifInterface_TAG_WHITE_BALANCE : String = "WhiteBalance"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_WHITE_POINT>
pub const ExifInterface_TAG_WHITE_POINT : String = "WhitePoint"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_XMP>
pub const ExifInterface_TAG_XMP : String = "Xmp"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_X_RESOLUTION>
pub const ExifInterface_TAG_X_RESOLUTION : String = "XResolution"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_Y_CB_CR_COEFFICIENTS>
pub const ExifInterface_TAG_Y_CB_CR_COEFFICIENTS : String = "YCbCrCoefficients"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_Y_CB_CR_POSITIONING>
pub const ExifInterface_TAG_Y_CB_CR_POSITIONING : String = "YCbCrPositioning"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_Y_CB_CR_SUB_SAMPLING>
pub const ExifInterface_TAG_Y_CB_CR_SUB_SAMPLING : String = "YCbCrSubSampling"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#TAG_Y_RESOLUTION>
pub const ExifInterface_TAG_Y_RESOLUTION : String = "YResolution"

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#WHITEBALANCE_AUTO>
pub const ExifInterface_WHITEBALANCE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#WHITEBALANCE_MANUAL>
pub const ExifInterface_WHITEBALANCE_MANUAL : Int32 = 1

///|
let f_exif_interface__white_balance_auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"WHITE_BALANCE_AUTO", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#WHITE_BALANCE_AUTO>
pub fn ExifInterface::get_white_balance_auto() -> Int16 {
  f_exif_interface__white_balance_auto.get_static_i16()
}

///|
let f_exif_interface__white_balance_manual : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"WHITE_BALANCE_MANUAL", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#WHITE_BALANCE_MANUAL>
pub fn ExifInterface::get_white_balance_manual() -> Int16 {
  f_exif_interface__white_balance_manual.get_static_i16()
}

///|
let f_exif_interface__y_cb_cr_positioning_centered : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"Y_CB_CR_POSITIONING_CENTERED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#Y_CB_CR_POSITIONING_CENTERED>
pub fn ExifInterface::get_y_cb_cr_positioning_centered() -> Int16 {
  f_exif_interface__y_cb_cr_positioning_centered.get_static_i16()
}

///|
let f_exif_interface__y_cb_cr_positioning_co_sited : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"Y_CB_CR_POSITIONING_CO_SITED",
  b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#Y_CB_CR_POSITIONING_CO_SITED>
pub fn ExifInterface::get_y_cb_cr_positioning_co_sited() -> Int16 {
  f_exif_interface__y_cb_cr_positioning_co_sited.get_static_i16()
}

///|
let m_exif_interface__date_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getDateTime", b"()Ljava/lang/Long;",
  false,
)

///|
/// Returns parsed `ExifInterface#TAG_DATETIME` value as number of milliseconds since Jan.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getDateTime()>
pub fn ExifInterface::date_time(self : ExifInterface) -> @JavaLang.Long? {
  let value = m_exif_interface__date_time.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_exif_interface__date_time_digitized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getDateTimeDigitized", b"()Ljava/lang/Long;",
  false,
)

///|
/// Returns parsed `ExifInterface#TAG_DATETIME_DIGITIZED` value as number of milliseconds since Jan.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getDateTimeDigitized()>
pub fn ExifInterface::date_time_digitized(
  self : ExifInterface,
) -> @JavaLang.Long? {
  let value = m_exif_interface__date_time_digitized.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_exif_interface__date_time_original : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getDateTimeOriginal", b"()Ljava/lang/Long;",
  false,
)

///|
/// Returns parsed `ExifInterface#TAG_DATETIME_ORIGINAL` value as number of milliseconds since Jan.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getDateTimeOriginal()>
pub fn ExifInterface::date_time_original(
  self : ExifInterface,
) -> @JavaLang.Long? {
  let value = m_exif_interface__date_time_original.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_exif_interface__flip_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"flipHorizontally", b"()V", false,
)

///|
/// Flips the image horizontally.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#flipHorizontally()>
pub fn ExifInterface::flip_horizontally(self : ExifInterface) -> Unit {
  m_exif_interface__flip_horizontally.invoke_void_0(self.0)
}

///|
let m_exif_interface__flip_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"flipVertically", b"()V", false,
)

///|
/// Flips the image vertically.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#flipVertically()>
pub fn ExifInterface::flip_vertically(self : ExifInterface) -> Unit {
  m_exif_interface__flip_vertically.invoke_void_0(self.0)
}

///|
let m_exif_interface__get_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getAltitude", b"(D)D", false,
)

///|
/// Return the altitude in meters.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getAltitude(double)>
pub fn ExifInterface::get_altitude(
  self : ExifInterface,
  default_value : Double,
) -> Double {
  let args = m_exif_interface__get_altitude.borrow_args(1)
  args.set_f64(0, default_value)
  let value = m_exif_interface__get_altitude.invoke_f64(self.0, args)
  m_exif_interface__get_altitude.release_args()
  value
}

///|
let m_exif_interface__get_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getAttribute", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value of the specified tag or `null` if there is no such tag in the image file.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getAttribute(java.lang.String)>
pub fn ExifInterface::get_attribute(
  self : ExifInterface,
  tag : String,
) -> String? {
  let args = m_exif_interface__get_attribute.borrow_args(1)
  args.set_string(0, tag)
  let value = m_exif_interface__get_attribute.invoke_string(self.0, args)
  args.drop_locals()
  m_exif_interface__get_attribute.release_args()
  value
}

///|
let m_exif_interface__get_attribute_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getAttributeBytes", b"(Ljava/lang/String;)[B",
  false,
)

///|
/// Returns the raw bytes for the value of the requested tag inside the image file, or `null` if the tag is not contained.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getAttributeBytes(java.lang.String)>
pub fn ExifInterface::get_attribute_bytes(
  self : ExifInterface,
  tag : String,
) -> @JniRuntime.JByteArray? {
  let args = m_exif_interface__get_attribute_bytes.borrow_args(1)
  args.set_string(0, tag)
  let value = m_exif_interface__get_attribute_bytes.invoke_obj(self.0, args)
  args.drop_locals()
  m_exif_interface__get_attribute_bytes.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_exif_interface__get_attribute_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getAttributeDouble", b"(Ljava/lang/String;D)D",
  false,
)

///|
/// Returns the double value of the tag that is specified as rational or contains a double-formatted value.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getAttributeDouble(java.lang.String,%20double)>
pub fn ExifInterface::get_attribute_double(
  self : ExifInterface,
  tag : String,
  default_value : Double,
) -> Double {
  let args = m_exif_interface__get_attribute_double.borrow_args(2)
  args.set_string(0, tag)
  args.set_f64(1, default_value)
  let value = m_exif_interface__get_attribute_double.invoke_f64(self.0, args)
  args.drop_locals()
  m_exif_interface__get_attribute_double.release_args()
  value
}

///|
let m_exif_interface__get_attribute_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getAttributeInt", b"(Ljava/lang/String;I)I",
  false,
)

///|
/// Returns the integer value of the specified tag.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getAttributeInt(java.lang.String,%20int)>
pub fn ExifInterface::get_attribute_int(
  self : ExifInterface,
  tag : String,
  default_value : Int32,
) -> Int32 {
  let args = m_exif_interface__get_attribute_int.borrow_args(2)
  args.set_string(0, tag)
  args.set_i32(1, default_value)
  let value = m_exif_interface__get_attribute_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_exif_interface__get_attribute_int.release_args()
  value
}

///|
let m_exif_interface__get_attribute_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getAttributeRange", b"(Ljava/lang/String;)[J",
  false,
)

///|
/// Returns the offset and length of the requested tag inside the image file, or `null` if the tag is not contained.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getAttributeRange(java.lang.String)>
pub fn ExifInterface::get_attribute_range(
  self : ExifInterface,
  tag : String,
) -> @JniRuntime.JLongArray? {
  let args = m_exif_interface__get_attribute_range.borrow_args(1)
  args.set_string(0, tag)
  let value = m_exif_interface__get_attribute_range.invoke_obj(self.0, args)
  args.drop_locals()
  m_exif_interface__get_attribute_range.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
let m_exif_interface__get_lat_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getLatLong", b"([F)Z", false,
)

///|
/// Stores the latitude and longitude value in a float array.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getLatLong(float[])>
pub fn ExifInterface::get_lat_long(
  self : ExifInterface,
  output_ : @JniRuntime.JFloatArray,
) -> Bool {
  let value = m_exif_interface__get_lat_long.invoke_bool_obj(
    self.0,
    output_.as_jobject(),
  )
  value
}

///|
let m_exif_interface__gps_date_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getGpsDateTime", b"()Ljava/lang/Long;",
  false,
)

///|
/// Returns number of milliseconds since 1970-01-01 00:00:00 UTC.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getGpsDateTime()>
pub fn ExifInterface::gps_date_time(self : ExifInterface) -> @JavaLang.Long? {
  let value = m_exif_interface__gps_date_time.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_exif_interface__has_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"hasAttribute", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Returns true if the image file has the given attribute defined.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#hasAttribute(java.lang.String)>
pub fn ExifInterface::has_attribute(self : ExifInterface, tag : String) -> Bool {
  let args = m_exif_interface__has_attribute.borrow_args(1)
  args.set_string(0, tag)
  let value = m_exif_interface__has_attribute.invoke_bool(self.0, args)
  args.drop_locals()
  m_exif_interface__has_attribute.release_args()
  value
}

///|
let m_exif_interface__has_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"hasThumbnail", b"()Z", false,
)

///|
/// Returns true if the image file has a thumbnail.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#hasThumbnail()>
pub fn ExifInterface::has_thumbnail(self : ExifInterface) -> Bool {
  let value = m_exif_interface__has_thumbnail.invoke_bool_0(self.0)
  value
}

///|
let m_exif_interface__is_flipped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"isFlipped", b"()Z", false,
)

///|
/// Returns if the current image orientation is flipped.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#isFlipped()>
pub fn ExifInterface::is_flipped(self : ExifInterface) -> Bool {
  let value = m_exif_interface__is_flipped.invoke_bool_0(self.0)
  value
}

///|
let m_exif_interface__is_supported_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"isSupportedMimeType", b"(Ljava/lang/String;)Z",
  true,
)

///|
/// Returns whether ExifInterface currently supports reading data from the specified mime type or not.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#isSupportedMimeType(java.lang.String)>
pub fn ExifInterface::is_supported_mime_type(mime_type : String) -> Bool {
  let args = m_exif_interface__is_supported_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_exif_interface__is_supported_mime_type.invoke_static_bool(args)
  args.drop_locals()
  m_exif_interface__is_supported_mime_type.release_args()
  value
}

///|
let m_exif_interface__is_thumbnail_compressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"isThumbnailCompressed", b"()Z",
  false,
)

///|
/// Returns true if thumbnail image is JPEG Compressed, or false if either thumbnail image does not exist or thumbnail image is uncompressed.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#isThumbnailCompressed()>
pub fn ExifInterface::is_thumbnail_compressed(self : ExifInterface) -> Bool {
  let value = m_exif_interface__is_thumbnail_compressed.invoke_bool_0(self.0)
  value
}

///|
let m_exif_interface__lat_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getLatLong", b"()[D", false,
)

///|
/// Gets the latitude and longitude values.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getLatLong()>
pub fn ExifInterface::lat_long(
  self : ExifInterface,
) -> @JniRuntime.JDoubleArray? {
  let value = m_exif_interface__lat_long.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JDoubleArray::from_jobject(obj))
  }
}

///|
let m_exif_interface__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"<init>", b"(Ljava/io/File;)V",
  false,
)

///|
/// Reads Exif tags from the specified image file.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ExifInterface(java.io.File)>
pub fn[T : @JavaIo.IsFile] ExifInterface::new(
  file : T,
) -> ExifInterface raise @JniRuntime.JniError {
  let made = m_exif_interface__new.invoke_new_obj(file.as_file().as_jobject())
  match made {
    Some(obj) => ExifInterface::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_exif_interface__new_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"<init>", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Reads Exif tags from the specified image file descriptor.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ExifInterface(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] ExifInterface::new_file_descriptor(
  file_descriptor : T,
) -> ExifInterface raise @JniRuntime.JniError {
  let made = m_exif_interface__new_file_descriptor.invoke_new_obj(
    file_descriptor.as_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => ExifInterface::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_exif_interface__new_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"<init>", b"(Ljava/io/InputStream;)V",
  false,
)

///|
/// Reads Exif tags from the specified image input stream.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ExifInterface(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] ExifInterface::new_input_stream(
  input_stream : T,
) -> ExifInterface raise @JniRuntime.JniError {
  let made = m_exif_interface__new_input_stream.invoke_new_obj(
    input_stream.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => ExifInterface::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_exif_interface__new_input_stream_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"<init>", b"(Ljava/io/InputStream;I)V",
  false,
)

///|
/// Reads Exif tags from the specified image input stream based on the stream type.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ExifInterface(java.io.InputStream,%20int)>
pub fn[T : @JavaIo.IsInputStream] ExifInterface::new_input_stream_int(
  input_stream : T,
  stream_type : Int32,
) -> ExifInterface raise @JniRuntime.JniError {
  let args = m_exif_interface__new_input_stream_int.borrow_args(2)
  let held0 = input_stream.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, stream_type)
  let made = m_exif_interface__new_input_stream_int.invoke_new(args)
  m_exif_interface__new_input_stream_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ExifInterface::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_exif_interface__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Reads Exif tags from the specified image file.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#ExifInterface(java.lang.String)>
pub fn ExifInterface::new_string(
  filename : String,
) -> ExifInterface raise @JniRuntime.JniError {
  let args = m_exif_interface__new_string.borrow_args(1)
  args.set_string(0, filename)
  let made = m_exif_interface__new_string.invoke_new(args)
  args.drop_locals()
  m_exif_interface__new_string.release_args()
  match made {
    Some(obj) => ExifInterface::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_exif_interface__reset_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"resetOrientation", b"()V", false,
)

///|
/// Resets the `#TAG_ORIENTATION` of the image to be `#ORIENTATION_NORMAL`.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#resetOrientation()>
pub fn ExifInterface::reset_orientation(self : ExifInterface) -> Unit {
  m_exif_interface__reset_orientation.invoke_void_0(self.0)
}

///|
let m_exif_interface__rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"rotate", b"(I)V", false,
)

///|
/// Rotates the image by the given degree clockwise.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#rotate(int)>
pub fn ExifInterface::rotate(self : ExifInterface, degree : Int32) -> Unit {
  m_exif_interface__rotate.invoke_void_i32(self.0, degree)
}

///|
let m_exif_interface__rotation_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getRotationDegrees", b"()I", false,
)

///|
/// Returns the rotation degrees for the current image orientation.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getRotationDegrees()>
pub fn ExifInterface::rotation_degrees(self : ExifInterface) -> Int32 {
  let value = m_exif_interface__rotation_degrees.invoke_i32_0(self.0)
  value
}

///|
let m_exif_interface__save_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"saveAttributes", b"()V", false,
)

///|
/// Save the tag data into the original image file.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#saveAttributes()>
pub fn ExifInterface::save_attributes(
  self : ExifInterface,
) -> Unit raise @JniRuntime.JniError {
  m_exif_interface__save_attributes.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_exif_interface__set_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"setAltitude", b"(D)V", false,
)

///|
/// Sets the altitude in meters.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#setAltitude(double)>
pub fn ExifInterface::set_altitude(
  self : ExifInterface,
  altitude : Double,
) -> Unit {
  m_exif_interface__set_altitude.invoke_void_f64(self.0, altitude)
}

///|
let m_exif_interface__set_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"setAttribute", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Sets the value of the specified tag.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#setAttribute(java.lang.String,%20java.lang.String)>
pub fn ExifInterface::set_attribute(
  self : ExifInterface,
  tag : String,
  value : String?,
) -> Unit {
  let args = m_exif_interface__set_attribute.borrow_args(2)
  args.set_string(0, tag)
  args.set_string_opt(1, value)
  m_exif_interface__set_attribute.invoke_void(self.0, args)
  args.drop_locals()
  m_exif_interface__set_attribute.release_args()
}

///|
let m_exif_interface__set_date_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"setDateTime", b"(Ljava/lang/Long;)V",
  false,
)

///|
/// Set the date time value.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#setDateTime(java.lang.Long)>
pub fn[T : @JavaLang.IsLong] ExifInterface::set_date_time(
  self : ExifInterface,
  time_stamp : T,
) -> Unit {
  m_exif_interface__set_date_time.invoke_void_obj(
    self.0,
    time_stamp.as_long().as_jobject(),
  )
}

///|
let m_exif_interface__set_gps_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"setGpsInfo", b"(Landroid/location/Location;)V",
  false,
)

///|
/// Sets the GPS-related information.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#setGpsInfo(android.location.Location)>
pub fn[T : @AndroidLocation.IsLocation] ExifInterface::set_gps_info(
  self : ExifInterface,
  location : T?,
) -> Unit {
  let held0 = match location {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_location().as_jobject()
  }
  m_exif_interface__set_gps_info.invoke_void_obj(self.0, held0)
}

///|
let m_exif_interface__set_lat_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"setLatLong", b"(DD)V", false,
)

///|
/// Sets the latitude and longitude values.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#setLatLong(double,%20double)>
pub fn ExifInterface::set_lat_long(
  self : ExifInterface,
  latitude : Double,
  longitude : Double,
) -> Unit {
  let args = m_exif_interface__set_lat_long.borrow_args(2)
  args.set_f64(0, latitude)
  args.set_f64(1, longitude)
  m_exif_interface__set_lat_long.invoke_void(self.0, args)
  m_exif_interface__set_lat_long.release_args()
}

///|
let m_exif_interface__thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getThumbnail", b"()[B", false,
)

///|
/// Returns the JPEG compressed thumbnail inside the image file, or `null` if there is no JPEG compressed thumbnail.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getThumbnail()>
pub fn ExifInterface::thumbnail(
  self : ExifInterface,
) -> @JniRuntime.JByteArray? {
  let value = m_exif_interface__thumbnail.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_exif_interface__thumbnail_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getThumbnailBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Creates and returns a Bitmap object of the thumbnail image based on the byte array and the thumbnail compression value, or `null` if the compression type is unsupported.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getThumbnailBitmap()>
pub fn ExifInterface::thumbnail_bitmap(
  self : ExifInterface,
) -> @AndroidGraphics.Bitmap? {
  let value = m_exif_interface__thumbnail_bitmap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_exif_interface__thumbnail_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getThumbnailBytes", b"()[B", false,
)

///|
/// Returns the thumbnail bytes inside the image file, regardless of the compression type of the thumbnail image.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getThumbnailBytes()>
pub fn ExifInterface::thumbnail_bytes(
  self : ExifInterface,
) -> @JniRuntime.JByteArray? {
  let value = m_exif_interface__thumbnail_bytes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_exif_interface__thumbnail_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/exifinterface/media/ExifInterface", b"getThumbnailRange", b"()[J", false,
)

///|
/// Returns the offset and length of thumbnail inside the image file, or `null` if either there is no thumbnail or the thumbnail bytes are stored non-consecutively.
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface#getThumbnailRange()>
pub fn ExifInterface::thumbnail_range(
  self : ExifInterface,
) -> @JniRuntime.JLongArray? {
  let value = m_exif_interface__thumbnail_range.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ExifInterface::cast(
  obj : T,
) -> ExifInterface? {
  @JniRuntime.cast(obj.as_jobject())
}
