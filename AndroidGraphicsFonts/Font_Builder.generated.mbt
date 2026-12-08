///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder>
/// java: android.graphics.fonts.Font$Builder
pub struct Font_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Font_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Font_Builder with fn from_jobject(obj) {
  Font_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Font_Builder with fn static_class_name() {
  Some(b"android/graphics/fonts/Font$Builder")
}

///|
pub impl Eq for Font_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Font_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Font_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Font_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Font_Builder with Eq::{equal, not_equal}

///|
pub extend Font_Builder with Hash::{hash_combine, hash}

///|
pub extend Font_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Font_Builder with fn to_repr(self) {
  @debug.Repr::opaque_("Font_Builder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Font_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFont_Builder {
  fn as_font_builder(Self) -> Font_Builder
}

///|
pub impl IsFont_Builder for Font_Builder with fn as_font_builder(self) {
  self
}

///|
pub extend Font_Builder with IsFont_Builder::{as_font_builder}

///|
pub impl @JavaLang.IsObject for Font_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Font_Builder with @JavaLang.IsObject::{as_object}

///|
let m_font_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"build", b"()Landroid/graphics/fonts/Font;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#build()>
pub fn Font_Builder::build(
  self : Font_Builder,
) -> Font raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_builder__build.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Font::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Font::from_jobject(obj)
  }
}

///|
pub fn Font_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"<init>", b"(Landroid/os/ParcelFileDescriptor;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#Builder(android.os.ParcelFileDescriptor)>
pub fn[T : @AndroidOs.IsParcelFileDescriptor] Font_Builder::new(
  fd : T,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_font_builder__new.invoke_new_obj(
    fd.as_parcel_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => Font_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Font_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__new_asset_manager_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"<init>", b"(Landroid/content/res/AssetManager;Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#Builder(android.content.res.AssetManager,%20java.lang.String)>
pub fn[T : @AndroidContentRes.IsAssetManager] Font_Builder::new_asset_manager_string(
  am : T,
  path : String,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_font_builder__new_asset_manager_string.borrow_args(2)
  let held0 = am.as_asset_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, path)
  let made = m_font_builder__new_asset_manager_string.invoke_new(args)
  args.drop_locals()
  m_font_builder__new_asset_manager_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Font_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Font_Builder::new_asset_manager_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__new_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"<init>", b"(Ljava/nio/ByteBuffer;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#Builder(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] Font_Builder::new_byte_buffer(
  buffer : T,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_font_builder__new_byte_buffer.invoke_new_obj(
    buffer.as_byte_buffer().as_jobject(),
  )
  match made {
    Some(obj) => Font_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Font_Builder::new_byte_buffer_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__new_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#Builder(java.io.File)>
pub fn[T : @JavaIo.IsFile] Font_Builder::new_file(
  path : T,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_font_builder__new_file.invoke_new_obj(
    path.as_file().as_jobject(),
  )
  match made {
    Some(obj) => Font_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Font_Builder::new_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__new_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"<init>", b"(Landroid/graphics/fonts/Font;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#Builder(android.graphics.fonts.Font)>
pub fn[T : IsFont] Font_Builder::new_font(
  font : T,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_font_builder__new_font.invoke_new_obj(
    font.as_font().as_jobject(),
  )
  match made {
    Some(obj) => Font_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Font_Builder::new_font_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_font_builder__new_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"<init>", b"(Landroid/os/ParcelFileDescriptor;JJ)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#Builder(android.os.ParcelFileDescriptor,%20long,%20long)>
pub fn[T : @AndroidOs.IsParcelFileDescriptor] Font_Builder::new_long_long(
  fd : T,
  offset : Int64,
  size : Int64,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_font_builder__new_long_long.borrow_args(3)
  let held0 = fd.as_parcel_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, offset)
  args.set_i64(2, size)
  let made = m_font_builder__new_long_long.invoke_new(args)
  m_font_builder__new_long_long.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Font_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Font_Builder::new_long_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__new_resources_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"<init>", b"(Landroid/content/res/Resources;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#Builder(android.content.res.Resources,%20int)>
pub fn[T : @AndroidContentRes.IsResources] Font_Builder::new_resources_int(
  res : T,
  res_id : Int32,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_font_builder__new_resources_int.borrow_args(2)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let made = m_font_builder__new_resources_int.invoke_new(args)
  m_font_builder__new_resources_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Font_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Font_Builder::new_resources_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__set_font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"setFontVariationSettings", b"(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#setFontVariationSettings(java.lang.String)>
pub fn Font_Builder::set_font_variation_settings(
  self : Font_Builder,
  variation_settings : String?,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_font_builder__set_font_variation_settings.borrow_args(1)
  args.set_string_opt(0, variation_settings)
  let value = m_font_builder__set_font_variation_settings.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_font_builder__set_font_variation_settings.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Font_Builder::from_jobject(obj)
  }
}

///|
pub fn Font_Builder::set_font_variation_settings_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__set_font_variation_settings_array_font_variation_axis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"setFontVariationSettings", b"([Landroid/graphics/fonts/FontVariationAxis;)Landroid/graphics/fonts/Font$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#setFontVariationSettings(android.graphics.fonts.FontVariationAxis[])>
pub fn Font_Builder::set_font_variation_settings_array_font_variation_axis(
  self : Font_Builder,
  axes : @JniRuntime.JObjectArray[FontVariationAxis]?,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match axes {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_font_builder__set_font_variation_settings_array_font_variation_axis.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Font_Builder::from_jobject(obj)
  }
}

///|
pub fn Font_Builder::set_font_variation_settings_array_font_variation_axis_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__set_slant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"setSlant", b"(I)Landroid/graphics/fonts/Font$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#setSlant(int)>
pub fn Font_Builder::set_slant(
  self : Font_Builder,
  slant : Int32,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_builder__set_slant.invoke_obj_i32(self.0, slant)
  match value {
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Font_Builder::from_jobject(obj)
  }
}

///|
pub fn Font_Builder::set_slant_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__set_ttc_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"setTtcIndex", b"(I)Landroid/graphics/fonts/Font$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#setTtcIndex(int)>
pub fn Font_Builder::set_ttc_index(
  self : Font_Builder,
  ttc_index : Int32,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_builder__set_ttc_index.invoke_obj_i32(self.0, ttc_index)
  match value {
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Font_Builder::from_jobject(obj)
  }
}

///|
pub fn Font_Builder::set_ttc_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_builder__set_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font$Builder", b"setWeight", b"(I)Landroid/graphics/fonts/Font$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font.Builder#setWeight(int)>
pub fn Font_Builder::set_weight(
  self : Font_Builder,
  weight : Int32,
) -> Font_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_builder__set_weight.invoke_obj_i32(self.0, weight)
  match value {
    None => {
      @JniRuntime.abort_null()
      Font_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Font_Builder::from_jobject(obj)
  }
}

///|
pub fn Font_Builder::set_weight_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Font_Builder::cast(obj : T) -> Font_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
