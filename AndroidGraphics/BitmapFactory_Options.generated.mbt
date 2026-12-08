///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options>
/// java: android.graphics.BitmapFactory$Options
pub struct BitmapFactory_Options(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitmapFactory_Options with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitmapFactory_Options with fn from_jobject(
  obj,
) {
  BitmapFactory_Options(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitmapFactory_Options with fn static_class_name() {
  Some(b"android/graphics/BitmapFactory$Options")
}

///|
pub impl Eq for BitmapFactory_Options with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitmapFactory_Options with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitmapFactory_Options with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitmapFactory_Options with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitmapFactory_Options with Eq::{equal, not_equal}

///|
pub extend BitmapFactory_Options with Hash::{hash_combine, hash}

///|
pub extend BitmapFactory_Options with Show::{output, to_string}

///|
pub impl @debug.Debug for BitmapFactory_Options with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BitmapFactory_Options",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BitmapFactory_Options with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmapFactory_Options {
  fn as_bitmap_factory_options(Self) -> BitmapFactory_Options
}

///|
pub impl IsBitmapFactory_Options for BitmapFactory_Options with fn as_bitmap_factory_options(
  self,
) {
  self
}

///|
pub extend BitmapFactory_Options with IsBitmapFactory_Options::{
  as_bitmap_factory_options,
}

///|
pub impl @JavaLang.IsObject for BitmapFactory_Options with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitmapFactory_Options with @JavaLang.IsObject::{as_object}

///|
let f_bitmap_factory_options__in_bitmap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inBitmap", b"Landroid/graphics/Bitmap;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inBitmap>
pub fn BitmapFactory_Options::get_in_bitmap(
  self : BitmapFactory_Options,
) -> Bitmap? {
  match f_bitmap_factory_options__in_bitmap.get_obj(self.0) {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
pub fn BitmapFactory_Options::set_in_bitmap(
  self : BitmapFactory_Options,
  value : Bitmap,
) -> Unit {
  f_bitmap_factory_options__in_bitmap.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_bitmap_factory_options__in_density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inDensity", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inDensity>
pub fn BitmapFactory_Options::get_in_density(
  self : BitmapFactory_Options,
) -> Int32 {
  f_bitmap_factory_options__in_density.get_i32(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_density(
  self : BitmapFactory_Options,
  value : Int32,
) -> Unit {
  f_bitmap_factory_options__in_density.set_i32(self.0, value)
}

///|
let f_bitmap_factory_options__in_dither : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inDither", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inDither>
pub fn BitmapFactory_Options::get_in_dither(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_dither.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_dither(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_dither.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_input_shareable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inInputShareable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inInputShareable>
pub fn BitmapFactory_Options::get_in_input_shareable(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_input_shareable.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_input_shareable(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_input_shareable.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_just_decode_bounds : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inJustDecodeBounds", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inJustDecodeBounds>
pub fn BitmapFactory_Options::get_in_just_decode_bounds(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_just_decode_bounds.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_just_decode_bounds(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_just_decode_bounds.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_mutable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inMutable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inMutable>
pub fn BitmapFactory_Options::get_in_mutable(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_mutable.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_mutable(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_mutable.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_prefer_quality_over_speed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inPreferQualityOverSpeed", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inPreferQualityOverSpeed>
pub fn BitmapFactory_Options::get_in_prefer_quality_over_speed(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_prefer_quality_over_speed.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_prefer_quality_over_speed(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_prefer_quality_over_speed.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_preferred_color_space : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inPreferredColorSpace", b"Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inPreferredColorSpace>
pub fn BitmapFactory_Options::get_in_preferred_color_space(
  self : BitmapFactory_Options,
) -> ColorSpace? {
  match f_bitmap_factory_options__in_preferred_color_space.get_obj(self.0) {
    None => None
    Some(obj) => Some(ColorSpace::from_jobject(obj))
  }
}

///|
pub fn BitmapFactory_Options::set_in_preferred_color_space(
  self : BitmapFactory_Options,
  value : ColorSpace,
) -> Unit {
  f_bitmap_factory_options__in_preferred_color_space.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_bitmap_factory_options__in_preferred_config : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inPreferredConfig", b"Landroid/graphics/Bitmap$Config;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inPreferredConfig>
pub fn BitmapFactory_Options::get_in_preferred_config(
  self : BitmapFactory_Options,
) -> Bitmap_Config? {
  match f_bitmap_factory_options__in_preferred_config.get_obj(self.0) {
    None => None
    Some(obj) => Some(Bitmap_Config::from_jobject(obj))
  }
}

///|
pub fn BitmapFactory_Options::set_in_preferred_config(
  self : BitmapFactory_Options,
  value : Bitmap_Config,
) -> Unit {
  f_bitmap_factory_options__in_preferred_config.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_bitmap_factory_options__in_premultiplied : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inPremultiplied", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inPremultiplied>
pub fn BitmapFactory_Options::get_in_premultiplied(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_premultiplied.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_premultiplied(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_premultiplied.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_purgeable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inPurgeable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inPurgeable>
pub fn BitmapFactory_Options::get_in_purgeable(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_purgeable.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_purgeable(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_purgeable.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_sample_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inSampleSize", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inSampleSize>
pub fn BitmapFactory_Options::get_in_sample_size(
  self : BitmapFactory_Options,
) -> Int32 {
  f_bitmap_factory_options__in_sample_size.get_i32(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_sample_size(
  self : BitmapFactory_Options,
  value : Int32,
) -> Unit {
  f_bitmap_factory_options__in_sample_size.set_i32(self.0, value)
}

///|
let f_bitmap_factory_options__in_scaled : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inScaled", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inScaled>
pub fn BitmapFactory_Options::get_in_scaled(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__in_scaled.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_scaled(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__in_scaled.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__in_screen_density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inScreenDensity", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inScreenDensity>
pub fn BitmapFactory_Options::get_in_screen_density(
  self : BitmapFactory_Options,
) -> Int32 {
  f_bitmap_factory_options__in_screen_density.get_i32(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_screen_density(
  self : BitmapFactory_Options,
  value : Int32,
) -> Unit {
  f_bitmap_factory_options__in_screen_density.set_i32(self.0, value)
}

///|
let f_bitmap_factory_options__in_target_density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inTargetDensity", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inTargetDensity>
pub fn BitmapFactory_Options::get_in_target_density(
  self : BitmapFactory_Options,
) -> Int32 {
  f_bitmap_factory_options__in_target_density.get_i32(self.0)
}

///|
pub fn BitmapFactory_Options::set_in_target_density(
  self : BitmapFactory_Options,
  value : Int32,
) -> Unit {
  f_bitmap_factory_options__in_target_density.set_i32(self.0, value)
}

///|
let f_bitmap_factory_options__in_temp_storage : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"inTempStorage", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#inTempStorage>
pub fn BitmapFactory_Options::get_in_temp_storage(
  self : BitmapFactory_Options,
) -> @JniRuntime.JByteArray? {
  match f_bitmap_factory_options__in_temp_storage.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn BitmapFactory_Options::set_in_temp_storage(
  self : BitmapFactory_Options,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_bitmap_factory_options__in_temp_storage.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_bitmap_factory_options__m_cancel : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"mCancel", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#mCancel>
pub fn BitmapFactory_Options::get_m_cancel(
  self : BitmapFactory_Options,
) -> Bool {
  f_bitmap_factory_options__m_cancel.get_bool(self.0)
}

///|
pub fn BitmapFactory_Options::set_m_cancel(
  self : BitmapFactory_Options,
  value : Bool,
) -> Unit {
  f_bitmap_factory_options__m_cancel.set_bool(self.0, value)
}

///|
let f_bitmap_factory_options__out_color_space : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"outColorSpace", b"Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#outColorSpace>
pub fn BitmapFactory_Options::get_out_color_space(
  self : BitmapFactory_Options,
) -> ColorSpace? {
  match f_bitmap_factory_options__out_color_space.get_obj(self.0) {
    None => None
    Some(obj) => Some(ColorSpace::from_jobject(obj))
  }
}

///|
pub fn BitmapFactory_Options::set_out_color_space(
  self : BitmapFactory_Options,
  value : ColorSpace,
) -> Unit {
  f_bitmap_factory_options__out_color_space.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_bitmap_factory_options__out_config : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"outConfig", b"Landroid/graphics/Bitmap$Config;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#outConfig>
pub fn BitmapFactory_Options::get_out_config(
  self : BitmapFactory_Options,
) -> Bitmap_Config? {
  match f_bitmap_factory_options__out_config.get_obj(self.0) {
    None => None
    Some(obj) => Some(Bitmap_Config::from_jobject(obj))
  }
}

///|
pub fn BitmapFactory_Options::set_out_config(
  self : BitmapFactory_Options,
  value : Bitmap_Config,
) -> Unit {
  f_bitmap_factory_options__out_config.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_bitmap_factory_options__out_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"outHeight", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#outHeight>
pub fn BitmapFactory_Options::get_out_height(
  self : BitmapFactory_Options,
) -> Int32 {
  f_bitmap_factory_options__out_height.get_i32(self.0)
}

///|
pub fn BitmapFactory_Options::set_out_height(
  self : BitmapFactory_Options,
  value : Int32,
) -> Unit {
  f_bitmap_factory_options__out_height.set_i32(self.0, value)
}

///|
let f_bitmap_factory_options__out_mime_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"outMimeType", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#outMimeType>
pub fn BitmapFactory_Options::get_out_mime_type(
  self : BitmapFactory_Options,
) -> String? {
  match f_bitmap_factory_options__out_mime_type.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn BitmapFactory_Options::set_out_mime_type(
  self : BitmapFactory_Options,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_bitmap_factory_options__out_mime_type.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_bitmap_factory_options__out_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BitmapFactory$Options", b"outWidth", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#outWidth>
pub fn BitmapFactory_Options::get_out_width(
  self : BitmapFactory_Options,
) -> Int32 {
  f_bitmap_factory_options__out_width.get_i32(self.0)
}

///|
pub fn BitmapFactory_Options::set_out_width(
  self : BitmapFactory_Options,
  value : Int32,
) -> Unit {
  f_bitmap_factory_options__out_width.set_i32(self.0, value)
}

///|
let m_bitmap_factory_options__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory$Options", b"<init>", b"()V", false,
)

///|
/// Create a default Options object, which if left unchanged will give the same result from the decoder as if null were passed.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#Options()>
pub fn BitmapFactory_Options::new() -> BitmapFactory_Options {
  let made = m_bitmap_factory_options__new.invoke_new_0()
  match made {
    Some(obj) => BitmapFactory_Options::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapFactory_Options::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_factory_options__request_cancel_decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory$Options", b"requestCancelDecode", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory.Options#requestCancelDecode()>
pub fn BitmapFactory_Options::request_cancel_decode(
  self : BitmapFactory_Options,
) -> Unit {
  m_bitmap_factory_options__request_cancel_decode.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BitmapFactory_Options::cast(
  obj : T,
) -> BitmapFactory_Options? {
  @JniRuntime.cast(obj.as_jobject())
}
