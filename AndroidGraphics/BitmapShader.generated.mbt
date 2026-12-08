///|
/// Shader used to draw a bitmap as a texture.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader>
/// java: android.graphics.BitmapShader
pub struct BitmapShader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitmapShader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitmapShader with fn from_jobject(obj) {
  BitmapShader(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitmapShader with fn static_class_name() {
  Some(b"android/graphics/BitmapShader")
}

///|
pub impl Eq for BitmapShader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitmapShader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitmapShader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitmapShader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitmapShader with Eq::{equal, not_equal}

///|
pub extend BitmapShader with Hash::{hash_combine, hash}

///|
pub extend BitmapShader with Show::{output, to_string}

///|
pub impl @debug.Debug for BitmapShader with fn to_repr(self) {
  @debug.Repr::opaque_("BitmapShader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BitmapShader with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmapShader {
  fn as_bitmap_shader(Self) -> BitmapShader
}

///|
pub impl IsBitmapShader for BitmapShader with fn as_bitmap_shader(self) {
  self
}

///|
pub extend BitmapShader with IsBitmapShader::{as_bitmap_shader}

///|
pub impl IsShader for BitmapShader with fn as_shader(self) {
  Shader::from_jobject(self.0)
}

///|
pub extend BitmapShader with IsShader::{as_shader}

///|
pub impl @JavaLang.IsObject for BitmapShader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitmapShader with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#FILTER_MODE_DEFAULT>
pub const BitmapShader_FILTER_MODE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#FILTER_MODE_LINEAR>
pub const BitmapShader_FILTER_MODE_LINEAR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#FILTER_MODE_NEAREST>
pub const BitmapShader_FILTER_MODE_NEAREST : Int32 = 1

///|
let m_bitmap_shader__filter_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapShader", b"getFilterMode", b"()I", false,
)

///|
/// Returns the filter mode used when sampling from this shader
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#getFilterMode()>
pub fn BitmapShader::filter_mode(
  self : BitmapShader,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bitmap_shader__filter_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn BitmapShader::filter_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bitmap_shader__max_anisotropy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapShader", b"getMaxAnisotropy", b"()I", false,
)

///|
/// Returns the current max anisotropic filtering value configured by `#setFilterMode(int)`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#getMaxAnisotropy()>
pub fn BitmapShader::max_anisotropy(
  self : BitmapShader,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_bitmap_shader__max_anisotropy.invoke_i32_0(self.0)
  value
}

///|
pub fn BitmapShader::max_anisotropy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_bitmap_shader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapShader", b"<init>", b"(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V",
  false,
)

///|
/// Call this to create a new shader that will draw with a bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#BitmapShader(android.graphics.Bitmap,%20android.graphics.Shader.TileMode,%20android.graphics.Shader.TileMode)>
pub fn[T0 : IsBitmap, T1 : IsShader_TileMode, T2 : IsShader_TileMode] BitmapShader::new(
  bitmap : T0,
  tile_x : T1,
  tile_y : T2,
) -> BitmapShader {
  let args = m_bitmap_shader__new.borrow_args(3)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = tile_x.as_shader_tile_mode().as_jobject()
  args.set_obj(1, held1)
  let held2 = tile_y.as_shader_tile_mode().as_jobject()
  args.set_obj(2, held2)
  let made = m_bitmap_shader__new.invoke_new(args)
  m_bitmap_shader__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => BitmapShader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapShader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bitmap_shader__set_filter_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapShader", b"setFilterMode", b"(I)V", false,
)

///|
/// Set the filter mode to be used when sampling from this shader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#setFilterMode(int)>
pub fn BitmapShader::set_filter_mode(
  self : BitmapShader,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_bitmap_shader__set_filter_mode.invoke_void_i32(self.0, mode)
}

///|
pub fn BitmapShader::set_filter_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bitmap_shader__set_max_anisotropy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapShader", b"setMaxAnisotropy", b"(I)V", false,
)

///|
/// Enables and configures the max anisotropy sampling value.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#setMaxAnisotropy(int)>
pub fn BitmapShader::set_max_anisotropy(
  self : BitmapShader,
  max_anisotropy : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_bitmap_shader__set_max_anisotropy.invoke_void_i32(self.0, max_anisotropy)
}

///|
pub fn BitmapShader::set_max_anisotropy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_bitmap_shader__set_override_gainmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapShader", b"setOverrideGainmap", b"(Landroid/graphics/Gainmap;)V",
  false,
)

///|
/// Draws the BitmapShader with a copy of the given gainmap instead of the gainmap on the Bitmap the shader was constructed from
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapShader#setOverrideGainmap(android.graphics.Gainmap)>
pub fn[T : IsGainmap] BitmapShader::set_override_gainmap(
  self : BitmapShader,
  override_gainmap : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match override_gainmap {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_gainmap().as_jobject()
  }
  m_bitmap_shader__set_override_gainmap.invoke_void_obj(self.0, held0)
}

///|
pub fn BitmapShader::set_override_gainmap_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] BitmapShader::cast(obj : T) -> BitmapShader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return true if the shader has a non-identity local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#getLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] BitmapShader::get_local_matrix(
  self : BitmapShader,
  local_m : T,
) -> Bool {
  self.as_shader().get_local_matrix(local_m)
}

///|
/// Set the shader's local matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Shader#setLocalMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] BitmapShader::set_local_matrix(
  self : BitmapShader,
  local_m : T?,
) -> Unit {
  self.as_shader().set_local_matrix(local_m)
}
