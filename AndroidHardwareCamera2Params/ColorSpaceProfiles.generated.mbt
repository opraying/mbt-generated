///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceProfiles>
/// java: android.hardware.camera2.params.ColorSpaceProfiles
pub struct ColorSpaceProfiles(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpaceProfiles with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpaceProfiles with fn from_jobject(obj) {
  ColorSpaceProfiles(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpaceProfiles with fn static_class_name() {
  Some(b"android/hardware/camera2/params/ColorSpaceProfiles")
}

///|
pub impl Eq for ColorSpaceProfiles with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpaceProfiles with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpaceProfiles with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpaceProfiles with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpaceProfiles with Eq::{equal, not_equal}

///|
pub extend ColorSpaceProfiles with Hash::{hash_combine, hash}

///|
pub extend ColorSpaceProfiles with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpaceProfiles with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpaceProfiles",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpaceProfiles with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpaceProfiles {
  fn as_color_space_profiles(Self) -> ColorSpaceProfiles
}

///|
pub impl IsColorSpaceProfiles for ColorSpaceProfiles with fn as_color_space_profiles(
  self,
) {
  self
}

///|
pub extend ColorSpaceProfiles with IsColorSpaceProfiles::{
  as_color_space_profiles,
}

///|
pub impl @JavaLang.IsObject for ColorSpaceProfiles with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpaceProfiles with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceProfiles#UNSPECIFIED>
pub const ColorSpaceProfiles_UNSPECIFIED : Int32 = -1

///|
let m_color_space_profiles__get_supported_color_spaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceProfiles", b"getSupportedColorSpaces",
  b"(I)Ljava/util/Set;", false,
)

///|
/// signature: (I)Ljava/util/Set<Landroid/graphics/ColorSpace$Named;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceProfiles#getSupportedColorSpaces(int)>
pub fn ColorSpaceProfiles::get_supported_color_spaces(
  self : ColorSpaceProfiles,
  image_format : Int32,
) -> @JavaUtil.Set[@AndroidGraphics.ColorSpace_Named] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_color_space_profiles__get_supported_color_spaces.invoke_obj_i32(
    self.0,
    image_format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn ColorSpaceProfiles::get_supported_color_spaces_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_color_space_profiles__get_supported_color_spaces_for_dynamic_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceProfiles", b"getSupportedColorSpacesForDynamicRange",
  b"(IJ)Ljava/util/Set;", false,
)

///|
/// signature: (IJ)Ljava/util/Set<Landroid/graphics/ColorSpace$Named;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceProfiles#getSupportedColorSpacesForDynamicRange(int,%20long)>
pub fn ColorSpaceProfiles::get_supported_color_spaces_for_dynamic_range(
  self : ColorSpaceProfiles,
  image_format : Int32,
  dynamic_range_profile : Int64,
) -> @JavaUtil.Set[@AndroidGraphics.ColorSpace_Named] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_color_space_profiles__get_supported_color_spaces_for_dynamic_range.borrow_args(
    2,
  )
  args.set_i32(0, image_format)
  args.set_i64(1, dynamic_range_profile)
  let value = m_color_space_profiles__get_supported_color_spaces_for_dynamic_range.invoke_obj(
    self.0,
    args,
  )
  m_color_space_profiles__get_supported_color_spaces_for_dynamic_range.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn ColorSpaceProfiles::get_supported_color_spaces_for_dynamic_range_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_color_space_profiles__get_supported_dynamic_range_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceProfiles", b"getSupportedDynamicRangeProfiles",
  b"(Landroid/graphics/ColorSpace$Named;I)Ljava/util/Set;", false,
)

///|
/// signature: (Landroid/graphics/ColorSpace$Named;I)Ljava/util/Set<Ljava/lang/Long;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceProfiles#getSupportedDynamicRangeProfiles(android.graphics.ColorSpace.Named,%20int)>
pub fn[T : @AndroidGraphics.IsColorSpace_Named] ColorSpaceProfiles::get_supported_dynamic_range_profiles(
  self : ColorSpaceProfiles,
  color_space : T,
  image_format : Int32,
) -> @JavaUtil.Set[@JavaLang.Long] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_color_space_profiles__get_supported_dynamic_range_profiles.borrow_args(
    2,
  )
  let held0 = color_space.as_color_space_named().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, image_format)
  let value = m_color_space_profiles__get_supported_dynamic_range_profiles.invoke_obj(
    self.0,
    args,
  )
  m_color_space_profiles__get_supported_dynamic_range_profiles.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn ColorSpaceProfiles::get_supported_dynamic_range_profiles_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_color_space_profiles__get_supported_image_formats_for_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceProfiles", b"getSupportedImageFormatsForColorSpace",
  b"(Landroid/graphics/ColorSpace$Named;)Ljava/util/Set;", false,
)

///|
/// signature: (Landroid/graphics/ColorSpace$Named;)Ljava/util/Set<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceProfiles#getSupportedImageFormatsForColorSpace(android.graphics.ColorSpace.Named)>
pub fn[T : @AndroidGraphics.IsColorSpace_Named] ColorSpaceProfiles::get_supported_image_formats_for_color_space(
  self : ColorSpaceProfiles,
  color_space : T,
) -> @JavaUtil.Set[@JavaLang.Integer] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_color_space_profiles__get_supported_image_formats_for_color_space.invoke_obj_obj(
    self.0,
    color_space.as_color_space_named().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn ColorSpaceProfiles::get_supported_image_formats_for_color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_color_space_profiles__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ColorSpaceProfiles", b"<init>", b"([J)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ColorSpaceProfiles#ColorSpaceProfiles(long[])>
pub fn ColorSpaceProfiles::new(
  elements : @JniRuntime.JLongArray,
) -> ColorSpaceProfiles raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_color_space_profiles__new.invoke_new_obj(elements.as_jobject())
  match made {
    Some(obj) => ColorSpaceProfiles::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpaceProfiles::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ColorSpaceProfiles::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpaceProfiles::cast(
  obj : T,
) -> ColorSpaceProfiles? {
  @JniRuntime.cast(obj.as_jobject())
}
