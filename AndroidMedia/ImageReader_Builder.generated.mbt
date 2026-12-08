///|
/// Builder class for `ImageReader` objects.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder>
/// java: android.media.ImageReader$Builder
pub struct ImageReader_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageReader_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageReader_Builder with fn from_jobject(
  obj,
) {
  ImageReader_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageReader_Builder with fn static_class_name() {
  Some(b"android/media/ImageReader$Builder")
}

///|
pub impl Eq for ImageReader_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageReader_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageReader_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageReader_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageReader_Builder with Eq::{equal, not_equal}

///|
pub extend ImageReader_Builder with Hash::{hash_combine, hash}

///|
pub extend ImageReader_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageReader_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageReader_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageReader_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageReader_Builder {
  fn as_image_reader_builder(Self) -> ImageReader_Builder
}

///|
pub impl IsImageReader_Builder for ImageReader_Builder with fn as_image_reader_builder(
  self,
) {
  self
}

///|
pub extend ImageReader_Builder with IsImageReader_Builder::{
  as_image_reader_builder,
}

///|
pub impl @JavaLang.IsObject for ImageReader_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageReader_Builder with @JavaLang.IsObject::{as_object}

///|
let m_image_reader_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$Builder", b"build", b"()Landroid/media/ImageReader;",
  false,
)

///|
/// Builds a new ImageReader object.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder#build()>
pub fn ImageReader_Builder::build(
  self : ImageReader_Builder,
) -> ImageReader raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader::from_jobject(obj)
  }
}

///|
pub fn ImageReader_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$Builder", b"<init>", b"(II)V", false,
)

///|
/// Constructs a new builder for `ImageReader`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder#Builder(int,%20int)>
pub fn ImageReader_Builder::new(
  width : Int32,
  height : Int32,
) -> ImageReader_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_image_reader_builder__new.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_image_reader_builder__new.invoke_new(args)
  m_image_reader_builder__new.release_args()
  match made {
    Some(obj) => ImageReader_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageReader_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ImageReader_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader_builder__set_default_data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$Builder", b"setDefaultDataSpace", b"(I)Landroid/media/ImageReader$Builder;",
  false,
)

///|
/// Set the default dataspace passed by the producer.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder#setDefaultDataSpace(int)>
pub fn ImageReader_Builder::set_default_data_space(
  self : ImageReader_Builder,
  data_space : Int32,
) -> ImageReader_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader_builder__set_default_data_space.invoke_obj_i32(
    self.0,
    data_space,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageReader_Builder::set_default_data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader_builder__set_default_hardware_buffer_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$Builder", b"setDefaultHardwareBufferFormat", b"(I)Landroid/media/ImageReader$Builder;",
  false,
)

///|
/// Set the default hardwareBuffer format passed by the producer.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder#setDefaultHardwareBufferFormat(int)>
pub fn ImageReader_Builder::set_default_hardware_buffer_format(
  self : ImageReader_Builder,
  hardware_buffer_format : Int32,
) -> ImageReader_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader_builder__set_default_hardware_buffer_format.invoke_obj_i32(
    self.0,
    hardware_buffer_format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageReader_Builder::set_default_hardware_buffer_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader_builder__set_image_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$Builder", b"setImageFormat", b"(I)Landroid/media/ImageReader$Builder;",
  false,
)

///|
/// Set the default image format passed by the producer.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder#setImageFormat(int)>
pub fn ImageReader_Builder::set_image_format(
  self : ImageReader_Builder,
  image_format : Int32,
) -> ImageReader_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader_builder__set_image_format.invoke_obj_i32(
    self.0,
    image_format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageReader_Builder::set_image_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader_builder__set_max_images : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$Builder", b"setMaxImages", b"(I)Landroid/media/ImageReader$Builder;",
  false,
)

///|
/// Set the maximal number of images.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder#setMaxImages(int)>
pub fn ImageReader_Builder::set_max_images(
  self : ImageReader_Builder,
  max_images : Int32,
) -> ImageReader_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader_builder__set_max_images.invoke_obj_i32(
    self.0,
    max_images,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageReader_Builder::set_max_images_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader_builder__set_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$Builder", b"setUsage", b"(J)Landroid/media/ImageReader$Builder;",
  false,
)

///|
/// Set the consumer usage flag.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.Builder#setUsage(long)>
pub fn ImageReader_Builder::set_usage(
  self : ImageReader_Builder,
  usage : Int64,
) -> ImageReader_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader_builder__set_usage.invoke_obj_i64(self.0, usage)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader_Builder::from_jobject(obj)
  }
}

///|
pub fn ImageReader_Builder::set_usage_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageReader_Builder::cast(
  obj : T,
) -> ImageReader_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
