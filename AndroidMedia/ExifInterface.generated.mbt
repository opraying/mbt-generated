///|
/// This is a class for reading and writing Exif tags in various image file formats.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface>
/// java: android.media.ExifInterface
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
  Some(b"android/media/ExifInterface")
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
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_FLIP_HORIZONTAL>
pub const ExifInterface_ORIENTATION_FLIP_HORIZONTAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_FLIP_VERTICAL>
pub const ExifInterface_ORIENTATION_FLIP_VERTICAL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_NORMAL>
pub const ExifInterface_ORIENTATION_NORMAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_ROTATE_180>
pub const ExifInterface_ORIENTATION_ROTATE_180 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_ROTATE_270>
pub const ExifInterface_ORIENTATION_ROTATE_270 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_ROTATE_90>
pub const ExifInterface_ORIENTATION_ROTATE_90 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_TRANSPOSE>
pub const ExifInterface_ORIENTATION_TRANSPOSE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_TRANSVERSE>
pub const ExifInterface_ORIENTATION_TRANSVERSE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ORIENTATION_UNDEFINED>
pub const ExifInterface_ORIENTATION_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#STREAM_TYPE_EXIF_DATA_ONLY>
pub const ExifInterface_STREAM_TYPE_EXIF_DATA_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#STREAM_TYPE_FULL_IMAGE_DATA>
pub const ExifInterface_STREAM_TYPE_FULL_IMAGE_DATA : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_APERTURE>
pub const ExifInterface_TAG_APERTURE : String = "FNumber"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_APERTURE_VALUE>
pub const ExifInterface_TAG_APERTURE_VALUE : String = "ApertureValue"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ARTIST>
pub const ExifInterface_TAG_ARTIST : String = "Artist"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_BITS_PER_SAMPLE>
pub const ExifInterface_TAG_BITS_PER_SAMPLE : String = "BitsPerSample"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_BRIGHTNESS_VALUE>
pub const ExifInterface_TAG_BRIGHTNESS_VALUE : String = "BrightnessValue"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_CFA_PATTERN>
pub const ExifInterface_TAG_CFA_PATTERN : String = "CFAPattern"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_COLOR_SPACE>
pub const ExifInterface_TAG_COLOR_SPACE : String = "ColorSpace"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_COMPONENTS_CONFIGURATION>
pub const ExifInterface_TAG_COMPONENTS_CONFIGURATION : String = "ComponentsConfiguration"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_COMPRESSED_BITS_PER_PIXEL>
pub const ExifInterface_TAG_COMPRESSED_BITS_PER_PIXEL : String = "CompressedBitsPerPixel"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_COMPRESSION>
pub const ExifInterface_TAG_COMPRESSION : String = "Compression"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_CONTRAST>
pub const ExifInterface_TAG_CONTRAST : String = "Contrast"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_COPYRIGHT>
pub const ExifInterface_TAG_COPYRIGHT : String = "Copyright"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_CUSTOM_RENDERED>
pub const ExifInterface_TAG_CUSTOM_RENDERED : String = "CustomRendered"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_DATETIME>
pub const ExifInterface_TAG_DATETIME : String = "DateTime"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_DATETIME_DIGITIZED>
pub const ExifInterface_TAG_DATETIME_DIGITIZED : String = "DateTimeDigitized"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_DATETIME_ORIGINAL>
pub const ExifInterface_TAG_DATETIME_ORIGINAL : String = "DateTimeOriginal"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_DEFAULT_CROP_SIZE>
pub const ExifInterface_TAG_DEFAULT_CROP_SIZE : String = "DefaultCropSize"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_DEVICE_SETTING_DESCRIPTION>
pub const ExifInterface_TAG_DEVICE_SETTING_DESCRIPTION : String = "DeviceSettingDescription"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_DIGITAL_ZOOM_RATIO>
pub const ExifInterface_TAG_DIGITAL_ZOOM_RATIO : String = "DigitalZoomRatio"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_DNG_VERSION>
pub const ExifInterface_TAG_DNG_VERSION : String = "DNGVersion"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_EXIF_VERSION>
pub const ExifInterface_TAG_EXIF_VERSION : String = "ExifVersion"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_EXPOSURE_BIAS_VALUE>
pub const ExifInterface_TAG_EXPOSURE_BIAS_VALUE : String = "ExposureBiasValue"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_EXPOSURE_INDEX>
pub const ExifInterface_TAG_EXPOSURE_INDEX : String = "ExposureIndex"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_EXPOSURE_MODE>
pub const ExifInterface_TAG_EXPOSURE_MODE : String = "ExposureMode"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_EXPOSURE_PROGRAM>
pub const ExifInterface_TAG_EXPOSURE_PROGRAM : String = "ExposureProgram"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_EXPOSURE_TIME>
pub const ExifInterface_TAG_EXPOSURE_TIME : String = "ExposureTime"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FILE_SOURCE>
pub const ExifInterface_TAG_FILE_SOURCE : String = "FileSource"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FLASH>
pub const ExifInterface_TAG_FLASH : String = "Flash"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FLASHPIX_VERSION>
pub const ExifInterface_TAG_FLASHPIX_VERSION : String = "FlashpixVersion"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FLASH_ENERGY>
pub const ExifInterface_TAG_FLASH_ENERGY : String = "FlashEnergy"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FOCAL_LENGTH>
pub const ExifInterface_TAG_FOCAL_LENGTH : String = "FocalLength"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FOCAL_LENGTH_IN_35MM_FILM>
pub const ExifInterface_TAG_FOCAL_LENGTH_IN_35MM_FILM : String = "FocalLengthIn35mmFilm"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FOCAL_PLANE_RESOLUTION_UNIT>
pub const ExifInterface_TAG_FOCAL_PLANE_RESOLUTION_UNIT : String = "FocalPlaneResolutionUnit"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FOCAL_PLANE_X_RESOLUTION>
pub const ExifInterface_TAG_FOCAL_PLANE_X_RESOLUTION : String = "FocalPlaneXResolution"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_FOCAL_PLANE_Y_RESOLUTION>
pub const ExifInterface_TAG_FOCAL_PLANE_Y_RESOLUTION : String = "FocalPlaneYResolution"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_F_NUMBER>
pub const ExifInterface_TAG_F_NUMBER : String = "FNumber"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GAIN_CONTROL>
pub const ExifInterface_TAG_GAIN_CONTROL : String = "GainControl"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_ALTITUDE>
pub const ExifInterface_TAG_GPS_ALTITUDE : String = "GPSAltitude"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_ALTITUDE_REF>
pub const ExifInterface_TAG_GPS_ALTITUDE_REF : String = "GPSAltitudeRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_AREA_INFORMATION>
pub const ExifInterface_TAG_GPS_AREA_INFORMATION : String = "GPSAreaInformation"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DATESTAMP>
pub const ExifInterface_TAG_GPS_DATESTAMP : String = "GPSDateStamp"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_BEARING>
pub const ExifInterface_TAG_GPS_DEST_BEARING : String = "GPSDestBearing"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_BEARING_REF>
pub const ExifInterface_TAG_GPS_DEST_BEARING_REF : String = "GPSDestBearingRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_DISTANCE>
pub const ExifInterface_TAG_GPS_DEST_DISTANCE : String = "GPSDestDistance"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_DISTANCE_REF>
pub const ExifInterface_TAG_GPS_DEST_DISTANCE_REF : String = "GPSDestDistanceRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_LATITUDE>
pub const ExifInterface_TAG_GPS_DEST_LATITUDE : String = "GPSDestLatitude"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_LATITUDE_REF>
pub const ExifInterface_TAG_GPS_DEST_LATITUDE_REF : String = "GPSDestLatitudeRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_LONGITUDE>
pub const ExifInterface_TAG_GPS_DEST_LONGITUDE : String = "GPSDestLongitude"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DEST_LONGITUDE_REF>
pub const ExifInterface_TAG_GPS_DEST_LONGITUDE_REF : String = "GPSDestLongitudeRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DIFFERENTIAL>
pub const ExifInterface_TAG_GPS_DIFFERENTIAL : String = "GPSDifferential"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_DOP>
pub const ExifInterface_TAG_GPS_DOP : String = "GPSDOP"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_IMG_DIRECTION>
pub const ExifInterface_TAG_GPS_IMG_DIRECTION : String = "GPSImgDirection"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_IMG_DIRECTION_REF>
pub const ExifInterface_TAG_GPS_IMG_DIRECTION_REF : String = "GPSImgDirectionRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_LATITUDE>
pub const ExifInterface_TAG_GPS_LATITUDE : String = "GPSLatitude"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_LATITUDE_REF>
pub const ExifInterface_TAG_GPS_LATITUDE_REF : String = "GPSLatitudeRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_LONGITUDE>
pub const ExifInterface_TAG_GPS_LONGITUDE : String = "GPSLongitude"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_LONGITUDE_REF>
pub const ExifInterface_TAG_GPS_LONGITUDE_REF : String = "GPSLongitudeRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_MAP_DATUM>
pub const ExifInterface_TAG_GPS_MAP_DATUM : String = "GPSMapDatum"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_MEASURE_MODE>
pub const ExifInterface_TAG_GPS_MEASURE_MODE : String = "GPSMeasureMode"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_PROCESSING_METHOD>
pub const ExifInterface_TAG_GPS_PROCESSING_METHOD : String = "GPSProcessingMethod"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_SATELLITES>
pub const ExifInterface_TAG_GPS_SATELLITES : String = "GPSSatellites"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_SPEED>
pub const ExifInterface_TAG_GPS_SPEED : String = "GPSSpeed"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_SPEED_REF>
pub const ExifInterface_TAG_GPS_SPEED_REF : String = "GPSSpeedRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_STATUS>
pub const ExifInterface_TAG_GPS_STATUS : String = "GPSStatus"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_TIMESTAMP>
pub const ExifInterface_TAG_GPS_TIMESTAMP : String = "GPSTimeStamp"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_TRACK>
pub const ExifInterface_TAG_GPS_TRACK : String = "GPSTrack"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_TRACK_REF>
pub const ExifInterface_TAG_GPS_TRACK_REF : String = "GPSTrackRef"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_GPS_VERSION_ID>
pub const ExifInterface_TAG_GPS_VERSION_ID : String = "GPSVersionID"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_IMAGE_DESCRIPTION>
pub const ExifInterface_TAG_IMAGE_DESCRIPTION : String = "ImageDescription"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_IMAGE_LENGTH>
pub const ExifInterface_TAG_IMAGE_LENGTH : String = "ImageLength"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_IMAGE_UNIQUE_ID>
pub const ExifInterface_TAG_IMAGE_UNIQUE_ID : String = "ImageUniqueID"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_IMAGE_WIDTH>
pub const ExifInterface_TAG_IMAGE_WIDTH : String = "ImageWidth"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_INTEROPERABILITY_INDEX>
pub const ExifInterface_TAG_INTEROPERABILITY_INDEX : String = "InteroperabilityIndex"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ISO>
pub const ExifInterface_TAG_ISO : String = "ISOSpeedRatings"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ISO_SPEED_RATINGS>
pub const ExifInterface_TAG_ISO_SPEED_RATINGS : String = "ISOSpeedRatings"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_JPEG_INTERCHANGE_FORMAT>
pub const ExifInterface_TAG_JPEG_INTERCHANGE_FORMAT : String = "JPEGInterchangeFormat"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_JPEG_INTERCHANGE_FORMAT_LENGTH>
pub const ExifInterface_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH : String = "JPEGInterchangeFormatLength"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_LIGHT_SOURCE>
pub const ExifInterface_TAG_LIGHT_SOURCE : String = "LightSource"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_MAKE>
pub const ExifInterface_TAG_MAKE : String = "Make"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_MAKER_NOTE>
pub const ExifInterface_TAG_MAKER_NOTE : String = "MakerNote"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_MAX_APERTURE_VALUE>
pub const ExifInterface_TAG_MAX_APERTURE_VALUE : String = "MaxApertureValue"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_METERING_MODE>
pub const ExifInterface_TAG_METERING_MODE : String = "MeteringMode"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_MODEL>
pub const ExifInterface_TAG_MODEL : String = "Model"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_NEW_SUBFILE_TYPE>
pub const ExifInterface_TAG_NEW_SUBFILE_TYPE : String = "NewSubfileType"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_OECF>
pub const ExifInterface_TAG_OECF : String = "OECF"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_OFFSET_TIME>
pub const ExifInterface_TAG_OFFSET_TIME : String = "OffsetTime"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_OFFSET_TIME_DIGITIZED>
pub const ExifInterface_TAG_OFFSET_TIME_DIGITIZED : String = "OffsetTimeDigitized"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_OFFSET_TIME_ORIGINAL>
pub const ExifInterface_TAG_OFFSET_TIME_ORIGINAL : String = "OffsetTimeOriginal"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ORF_ASPECT_FRAME>
pub const ExifInterface_TAG_ORF_ASPECT_FRAME : String = "AspectFrame"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ORF_PREVIEW_IMAGE_LENGTH>
pub const ExifInterface_TAG_ORF_PREVIEW_IMAGE_LENGTH : String = "PreviewImageLength"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ORF_PREVIEW_IMAGE_START>
pub const ExifInterface_TAG_ORF_PREVIEW_IMAGE_START : String = "PreviewImageStart"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ORF_THUMBNAIL_IMAGE>
pub const ExifInterface_TAG_ORF_THUMBNAIL_IMAGE : String = "ThumbnailImage"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ORIENTATION>
pub const ExifInterface_TAG_ORIENTATION : String = "Orientation"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_PHOTOMETRIC_INTERPRETATION>
pub const ExifInterface_TAG_PHOTOMETRIC_INTERPRETATION : String = "PhotometricInterpretation"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_PIXEL_X_DIMENSION>
pub const ExifInterface_TAG_PIXEL_X_DIMENSION : String = "PixelXDimension"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_PIXEL_Y_DIMENSION>
pub const ExifInterface_TAG_PIXEL_Y_DIMENSION : String = "PixelYDimension"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_PLANAR_CONFIGURATION>
pub const ExifInterface_TAG_PLANAR_CONFIGURATION : String = "PlanarConfiguration"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_PRIMARY_CHROMATICITIES>
pub const ExifInterface_TAG_PRIMARY_CHROMATICITIES : String = "PrimaryChromaticities"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_REFERENCE_BLACK_WHITE>
pub const ExifInterface_TAG_REFERENCE_BLACK_WHITE : String = "ReferenceBlackWhite"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RELATED_SOUND_FILE>
pub const ExifInterface_TAG_RELATED_SOUND_FILE : String = "RelatedSoundFile"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RESOLUTION_UNIT>
pub const ExifInterface_TAG_RESOLUTION_UNIT : String = "ResolutionUnit"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_ROWS_PER_STRIP>
pub const ExifInterface_TAG_ROWS_PER_STRIP : String = "RowsPerStrip"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RW2_ISO>
pub const ExifInterface_TAG_RW2_ISO : String = "ISO"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RW2_JPG_FROM_RAW>
pub const ExifInterface_TAG_RW2_JPG_FROM_RAW : String = "JpgFromRaw"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RW2_SENSOR_BOTTOM_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_BOTTOM_BORDER : String = "SensorBottomBorder"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RW2_SENSOR_LEFT_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_LEFT_BORDER : String = "SensorLeftBorder"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RW2_SENSOR_RIGHT_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_RIGHT_BORDER : String = "SensorRightBorder"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_RW2_SENSOR_TOP_BORDER>
pub const ExifInterface_TAG_RW2_SENSOR_TOP_BORDER : String = "SensorTopBorder"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SAMPLES_PER_PIXEL>
pub const ExifInterface_TAG_SAMPLES_PER_PIXEL : String = "SamplesPerPixel"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SATURATION>
pub const ExifInterface_TAG_SATURATION : String = "Saturation"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SCENE_CAPTURE_TYPE>
pub const ExifInterface_TAG_SCENE_CAPTURE_TYPE : String = "SceneCaptureType"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SCENE_TYPE>
pub const ExifInterface_TAG_SCENE_TYPE : String = "SceneType"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SENSING_METHOD>
pub const ExifInterface_TAG_SENSING_METHOD : String = "SensingMethod"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SHARPNESS>
pub const ExifInterface_TAG_SHARPNESS : String = "Sharpness"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SHUTTER_SPEED_VALUE>
pub const ExifInterface_TAG_SHUTTER_SPEED_VALUE : String = "ShutterSpeedValue"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SOFTWARE>
pub const ExifInterface_TAG_SOFTWARE : String = "Software"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SPATIAL_FREQUENCY_RESPONSE>
pub const ExifInterface_TAG_SPATIAL_FREQUENCY_RESPONSE : String = "SpatialFrequencyResponse"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SPECTRAL_SENSITIVITY>
pub const ExifInterface_TAG_SPECTRAL_SENSITIVITY : String = "SpectralSensitivity"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_STRIP_BYTE_COUNTS>
pub const ExifInterface_TAG_STRIP_BYTE_COUNTS : String = "StripByteCounts"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_STRIP_OFFSETS>
pub const ExifInterface_TAG_STRIP_OFFSETS : String = "StripOffsets"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBFILE_TYPE>
pub const ExifInterface_TAG_SUBFILE_TYPE : String = "SubfileType"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBJECT_AREA>
pub const ExifInterface_TAG_SUBJECT_AREA : String = "SubjectArea"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBJECT_DISTANCE>
pub const ExifInterface_TAG_SUBJECT_DISTANCE : String = "SubjectDistance"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBJECT_DISTANCE_RANGE>
pub const ExifInterface_TAG_SUBJECT_DISTANCE_RANGE : String = "SubjectDistanceRange"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBJECT_LOCATION>
pub const ExifInterface_TAG_SUBJECT_LOCATION : String = "SubjectLocation"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBSEC_TIME>
pub const ExifInterface_TAG_SUBSEC_TIME : String = "SubSecTime"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBSEC_TIME_DIG>
pub const ExifInterface_TAG_SUBSEC_TIME_DIG : String = "SubSecTimeDigitized"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBSEC_TIME_DIGITIZED>
pub const ExifInterface_TAG_SUBSEC_TIME_DIGITIZED : String = "SubSecTimeDigitized"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBSEC_TIME_ORIG>
pub const ExifInterface_TAG_SUBSEC_TIME_ORIG : String = "SubSecTimeOriginal"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_SUBSEC_TIME_ORIGINAL>
pub const ExifInterface_TAG_SUBSEC_TIME_ORIGINAL : String = "SubSecTimeOriginal"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_THUMBNAIL_IMAGE_LENGTH>
pub const ExifInterface_TAG_THUMBNAIL_IMAGE_LENGTH : String = "ThumbnailImageLength"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_THUMBNAIL_IMAGE_WIDTH>
pub const ExifInterface_TAG_THUMBNAIL_IMAGE_WIDTH : String = "ThumbnailImageWidth"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_THUMBNAIL_ORIENTATION>
pub const ExifInterface_TAG_THUMBNAIL_ORIENTATION : String = "ThumbnailOrientation"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_TRANSFER_FUNCTION>
pub const ExifInterface_TAG_TRANSFER_FUNCTION : String = "TransferFunction"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_USER_COMMENT>
pub const ExifInterface_TAG_USER_COMMENT : String = "UserComment"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_WHITE_BALANCE>
pub const ExifInterface_TAG_WHITE_BALANCE : String = "WhiteBalance"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_WHITE_POINT>
pub const ExifInterface_TAG_WHITE_POINT : String = "WhitePoint"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_XMP>
pub const ExifInterface_TAG_XMP : String = "Xmp"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_X_RESOLUTION>
pub const ExifInterface_TAG_X_RESOLUTION : String = "XResolution"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_Y_CB_CR_COEFFICIENTS>
pub const ExifInterface_TAG_Y_CB_CR_COEFFICIENTS : String = "YCbCrCoefficients"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_Y_CB_CR_POSITIONING>
pub const ExifInterface_TAG_Y_CB_CR_POSITIONING : String = "YCbCrPositioning"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_Y_CB_CR_SUB_SAMPLING>
pub const ExifInterface_TAG_Y_CB_CR_SUB_SAMPLING : String = "YCbCrSubSampling"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#TAG_Y_RESOLUTION>
pub const ExifInterface_TAG_Y_RESOLUTION : String = "YResolution"

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#WHITEBALANCE_AUTO>
pub const ExifInterface_WHITEBALANCE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#WHITEBALANCE_MANUAL>
pub const ExifInterface_WHITEBALANCE_MANUAL : Int32 = 1

///|
let m_exif_interface__date_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"getDateTime", b"()J", false,
)

///|
/// Returns parsed `#TAG_DATETIME` value, or -1 if unavailable or invalid.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getDateTime()>
pub fn ExifInterface::date_time(
  self : ExifInterface,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_exif_interface__date_time.invoke_i64_0(self.0)
  value
}

///|
pub fn ExifInterface::date_time_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_exif_interface__date_time_digitized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"getDateTimeDigitized", b"()J", false,
)

///|
/// Returns parsed `#TAG_DATETIME_DIGITIZED` value, or -1 if unavailable or invalid.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getDateTimeDigitized()>
pub fn ExifInterface::date_time_digitized(
  self : ExifInterface,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_exif_interface__date_time_digitized.invoke_i64_0(self.0)
  value
}

///|
pub fn ExifInterface::date_time_digitized_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_exif_interface__date_time_original : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"getDateTimeOriginal", b"()J", false,
)

///|
/// Returns parsed `#TAG_DATETIME_ORIGINAL` value, or -1 if unavailable or invalid.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getDateTimeOriginal()>
pub fn ExifInterface::date_time_original(
  self : ExifInterface,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_exif_interface__date_time_original.invoke_i64_0(self.0)
  value
}

///|
pub fn ExifInterface::date_time_original_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_exif_interface__get_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"getAltitude", b"(D)D", false,
)

///|
/// Return the altitude in meters.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getAltitude(double)>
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
  b"android/media/ExifInterface", b"getAttribute", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value of the specified tag or `null` if there is no such tag in the image file.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getAttribute(java.lang.String)>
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
  b"android/media/ExifInterface", b"getAttributeBytes", b"(Ljava/lang/String;)[B",
  false,
)

///|
/// Returns the raw bytes for the value of the requested tag inside the image file, or `null` if the tag is not contained.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getAttributeBytes(java.lang.String)>
pub fn ExifInterface::get_attribute_bytes(
  self : ExifInterface,
  tag : String,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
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
pub fn ExifInterface::get_attribute_bytes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_exif_interface__get_attribute_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"getAttributeDouble", b"(Ljava/lang/String;D)D",
  false,
)

///|
/// Returns the double value of the tag that is specified as rational or contains a double-formatted value.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getAttributeDouble(java.lang.String,%20double)>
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
  b"android/media/ExifInterface", b"getAttributeInt", b"(Ljava/lang/String;I)I",
  false,
)

///|
/// Returns the integer value of the specified tag.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getAttributeInt(java.lang.String,%20int)>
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
  b"android/media/ExifInterface", b"getAttributeRange", b"(Ljava/lang/String;)[J",
  false,
)

///|
/// Returns the offset and length of the requested tag inside the image file, or `null` if the tag is not contained.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getAttributeRange(java.lang.String)>
pub fn ExifInterface::get_attribute_range(
  self : ExifInterface,
  tag : String,
) -> @JniRuntime.JLongArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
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
pub fn ExifInterface::get_attribute_range_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_exif_interface__get_lat_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"getLatLong", b"([F)Z", false,
)

///|
/// Stores the latitude and longitude value in a float array.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getLatLong(float[])>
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
  b"android/media/ExifInterface", b"getGpsDateTime", b"()J", false,
)

///|
/// Returns number of milliseconds since Jan.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getGpsDateTime()>
pub fn ExifInterface::gps_date_time(
  self : ExifInterface,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_exif_interface__gps_date_time.invoke_i64_0(self.0)
  value
}

///|
pub fn ExifInterface::gps_date_time_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_exif_interface__has_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"hasAttribute", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true if the image file has the given attribute defined.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#hasAttribute(java.lang.String)>
pub fn ExifInterface::has_attribute(
  self : ExifInterface,
  tag : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_exif_interface__has_attribute.borrow_args(1)
  args.set_string(0, tag)
  let value = m_exif_interface__has_attribute.invoke_bool(self.0, args)
  args.drop_locals()
  m_exif_interface__has_attribute.release_args()
  value
}

///|
pub fn ExifInterface::has_attribute_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_exif_interface__has_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"hasThumbnail", b"()Z", false,
)

///|
/// Returns true if the image file has a thumbnail.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#hasThumbnail()>
pub fn ExifInterface::has_thumbnail(self : ExifInterface) -> Bool {
  let value = m_exif_interface__has_thumbnail.invoke_bool_0(self.0)
  value
}

///|
let m_exif_interface__is_supported_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"isSupportedMimeType", b"(Ljava/lang/String;)Z",
  true,
)

///|
/// Returns whether ExifInterface currently supports reading data from the specified mime type or not.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#isSupportedMimeType(java.lang.String)>
pub fn ExifInterface::is_supported_mime_type(
  mime_type : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_exif_interface__is_supported_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_exif_interface__is_supported_mime_type.invoke_static_bool(args)
  args.drop_locals()
  m_exif_interface__is_supported_mime_type.release_args()
  value
}

///|
pub fn ExifInterface::is_supported_mime_type_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_exif_interface__is_thumbnail_compressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"isThumbnailCompressed", b"()Z", false,
)

///|
/// Returns true if thumbnail image is JPEG Compressed, or false if either thumbnail image does not exist or thumbnail image is uncompressed.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#isThumbnailCompressed()>
pub fn ExifInterface::is_thumbnail_compressed(self : ExifInterface) -> Bool {
  let value = m_exif_interface__is_thumbnail_compressed.invoke_bool_0(self.0)
  value
}

///|
let m_exif_interface__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Reads Exif tags from the specified image file.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ExifInterface(java.lang.String)>
pub fn ExifInterface::new(
  filename : String,
) -> ExifInterface raise @JniRuntime.JniError {
  let args = m_exif_interface__new.borrow_args(1)
  args.set_string(0, filename)
  let made = m_exif_interface__new.invoke_new(args)
  args.drop_locals()
  m_exif_interface__new.release_args()
  match made {
    Some(obj) => ExifInterface::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_exif_interface__new_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Reads Exif tags from the specified image file.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ExifInterface(java.io.File)>
pub fn[T : @JavaIo.IsFile] ExifInterface::new_file(
  file : T,
) -> ExifInterface raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_exif_interface__new_file.invoke_new_obj(
    file.as_file().as_jobject(),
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
pub fn ExifInterface::new_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_exif_interface__new_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"<init>", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Reads Exif tags from the specified image file descriptor.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ExifInterface(java.io.FileDescriptor)>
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
  b"android/media/ExifInterface", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Reads Exif tags from the specified image input stream.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ExifInterface(java.io.InputStream)>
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
  b"android/media/ExifInterface", b"<init>", b"(Ljava/io/InputStream;I)V", false,
)

///|
/// Reads Exif tags from the specified image input stream based on the stream type.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#ExifInterface(java.io.InputStream,%20int)>
pub fn[T : @JavaIo.IsInputStream] ExifInterface::new_input_stream_int(
  input_stream : T,
  stream_type : Int32,
) -> ExifInterface raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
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
pub fn ExifInterface::new_input_stream_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_exif_interface__save_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"saveAttributes", b"()V", false,
)

///|
/// Save the tag data into the original image file.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#saveAttributes()>
pub fn ExifInterface::save_attributes(
  self : ExifInterface,
) -> Unit raise @JniRuntime.JniError {
  m_exif_interface__save_attributes.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_exif_interface__set_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"setAttribute", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Set the value of the specified tag.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#setAttribute(java.lang.String,%20java.lang.String)>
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
let m_exif_interface__thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ExifInterface", b"getThumbnail", b"()[B", false,
)

///|
/// Returns the JPEG compressed thumbnail inside the image file, or `null` if there is no JPEG compressed thumbnail.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getThumbnail()>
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
  b"android/media/ExifInterface", b"getThumbnailBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Creates and returns a Bitmap object of the thumbnail image based on the byte array and the thumbnail compression value, or `null` if the compression type is unsupported.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getThumbnailBitmap()>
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
  b"android/media/ExifInterface", b"getThumbnailBytes", b"()[B", false,
)

///|
/// Returns the thumbnail bytes inside the image file, regardless of the compression type of the thumbnail image.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getThumbnailBytes()>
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
  b"android/media/ExifInterface", b"getThumbnailRange", b"()[J", false,
)

///|
/// Returns the offset and length of thumbnail inside the image file, or `null` if either there is no thumbnail or the thumbnail bytes are stored non-consecutively.
/// Docs: <https://developer.android.com/reference/android/media/ExifInterface#getThumbnailRange()>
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
