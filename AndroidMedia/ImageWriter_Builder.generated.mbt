///|
/// Builder class for `ImageWriter` objects.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder>
/// java: android.media.ImageWriter$Builder
pub struct ImageWriter_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageWriter_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageWriter_Builder with fn from_jobject(
  obj,
) {
  ImageWriter_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageWriter_Builder with fn static_class_name() {
  Some(b"android/media/ImageWriter$Builder")
}

///|
pub impl Eq for ImageWriter_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageWriter_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageWriter_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageWriter_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageWriter_Builder with Eq::{equal, not_equal}

///|
pub extend ImageWriter_Builder with Hash::{hash_combine, hash}

///|
pub extend ImageWriter_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageWriter_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageWriter_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageWriter_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageWriter_Builder {
  fn as_image_writer_builder(Self) -> ImageWriter_Builder
}

///|
pub impl IsImageWriter_Builder for ImageWriter_Builder with fn as_image_writer_builder(
  self,
) {
  self
}

///|
pub extend ImageWriter_Builder with IsImageWriter_Builder::{
  as_image_writer_builder,
}

///|
pub impl @JavaLang.IsObject for ImageWriter_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageWriter_Builder with @JavaLang.IsObject::{as_object}

///|
let m_image_writer_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"build", b"()Landroid/media/ImageWriter;",
  false,
)

///|
/// Builds a new ImageWriter object.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#build()>
pub fn ImageWriter_Builder::build(
  self : ImageWriter_Builder,
) -> ImageWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter::from_jobject(obj)
  }
}

///|
pub fn ImageWriter_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"<init>", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Constructs a new builder for `ImageWriter`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#Builder(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] ImageWriter_Builder::new(
  surface : T,
) -> ImageWriter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_image_writer_builder__new.invoke_new_obj(
    surface.as_surface().as_jobject(),
  )
  match made {
    Some(obj) => ImageWriter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageWriter_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ImageWriter_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer_builder__set_data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"setDataSpace", b"(I)Landroid/media/ImageWriter$Builder;",
  false,
)

///|
/// Set the dataspace of this ImageWriter.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#setDataSpace(int)>
pub fn ImageWriter_Builder::set_data_space(
  self : ImageWriter_Builder,
  data_space : Int32,
) -> ImageWriter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer_builder__set_data_space.invoke_obj_i32(
    self.0,
    data_space,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageWriter_Builder::set_data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer_builder__set_hardware_buffer_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"setHardwareBufferFormat", b"(I)Landroid/media/ImageWriter$Builder;",
  false,
)

///|
/// Set the hardwareBuffer format of this ImageWriter.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#setHardwareBufferFormat(int)>
pub fn ImageWriter_Builder::set_hardware_buffer_format(
  self : ImageWriter_Builder,
  hardware_buffer_format : Int32,
) -> ImageWriter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer_builder__set_hardware_buffer_format.invoke_obj_i32(
    self.0,
    hardware_buffer_format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageWriter_Builder::set_hardware_buffer_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer_builder__set_image_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"setImageFormat", b"(I)Landroid/media/ImageWriter$Builder;",
  false,
)

///|
/// Set the image format of this ImageWriter.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#setImageFormat(int)>
pub fn ImageWriter_Builder::set_image_format(
  self : ImageWriter_Builder,
  image_format : Int32,
) -> ImageWriter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer_builder__set_image_format.invoke_obj_i32(
    self.0,
    image_format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageWriter_Builder::set_image_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer_builder__set_max_images : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"setMaxImages", b"(I)Landroid/media/ImageWriter$Builder;",
  false,
)

///|
/// Set the maximum number of images.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#setMaxImages(int)>
pub fn ImageWriter_Builder::set_max_images(
  self : ImageWriter_Builder,
  max_images : Int32,
) -> ImageWriter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer_builder__set_max_images.invoke_obj_i32(
    self.0,
    max_images,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageWriter_Builder::set_max_images_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer_builder__set_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"setUsage", b"(J)Landroid/media/ImageWriter$Builder;",
  false,
)

///|
/// Set the usage flag of this ImageWriter.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#setUsage(long)>
pub fn ImageWriter_Builder::set_usage(
  self : ImageWriter_Builder,
  usage : Int64,
) -> ImageWriter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer_builder__set_usage.invoke_obj_i64(self.0, usage)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageWriter_Builder::set_usage_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer_builder__set_width_and_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$Builder", b"setWidthAndHeight", b"(II)Landroid/media/ImageWriter$Builder;",
  false,
)

///|
/// Set the width and height of images.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.Builder#setWidthAndHeight(int,%20int)>
pub fn ImageWriter_Builder::set_width_and_height(
  self : ImageWriter_Builder,
  width : Int32,
  height : Int32,
) -> ImageWriter_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer_builder__set_width_and_height.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageWriter_Builder::set_width_and_height_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageWriter_Builder::cast(
  obj : T,
) -> ImageWriter_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
