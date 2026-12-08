///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap>
/// java: android.hardware.camera2.params.LensShadingMap
pub struct LensShadingMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LensShadingMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LensShadingMap with fn from_jobject(obj) {
  LensShadingMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for LensShadingMap with fn static_class_name() {
  Some(b"android/hardware/camera2/params/LensShadingMap")
}

///|
pub impl Eq for LensShadingMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LensShadingMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LensShadingMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LensShadingMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LensShadingMap with Eq::{equal, not_equal}

///|
pub extend LensShadingMap with Hash::{hash_combine, hash}

///|
pub extend LensShadingMap with Show::{output, to_string}

///|
pub impl @debug.Debug for LensShadingMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LensShadingMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LensShadingMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsLensShadingMap {
  fn as_lens_shading_map(Self) -> LensShadingMap
}

///|
pub impl IsLensShadingMap for LensShadingMap with fn as_lens_shading_map(self) {
  self
}

///|
pub extend LensShadingMap with IsLensShadingMap::{as_lens_shading_map}

///|
pub impl @JavaLang.IsObject for LensShadingMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LensShadingMap with @JavaLang.IsObject::{as_object}

///|
let f_lens_shading_map__minimum_gain_factor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"MINIMUM_GAIN_FACTOR", b"F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#MINIMUM_GAIN_FACTOR>
pub fn LensShadingMap::get_minimum_gain_factor() -> Float {
  f_lens_shading_map__minimum_gain_factor.get_static_f32()
}

///|
let m_lens_shading_map__column_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"getColumnCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#getColumnCount()>
pub fn LensShadingMap::column_count(self : LensShadingMap) -> Int32 {
  let value = m_lens_shading_map__column_count.invoke_i32_0(self.0)
  value
}

///|
let m_lens_shading_map__copy_gain_factors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"copyGainFactors", b"([FI)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#copyGainFactors(float[],%20int)>
pub fn LensShadingMap::copy_gain_factors(
  self : LensShadingMap,
  destination : @JniRuntime.JFloatArray,
  offset : Int32,
) -> Unit {
  m_lens_shading_map__copy_gain_factors.invoke_void_obj_i32(
    self.0,
    destination.as_jobject(),
    offset,
  )
}

///|
let m_lens_shading_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LensShadingMap::equals(
  self : LensShadingMap,
  obj : T,
) -> Bool {
  let value = m_lens_shading_map__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_lens_shading_map__gain_factor_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"getGainFactorCount", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#getGainFactorCount()>
pub fn LensShadingMap::gain_factor_count(self : LensShadingMap) -> Int32 {
  let value = m_lens_shading_map__gain_factor_count.invoke_i32_0(self.0)
  value
}

///|
let m_lens_shading_map__get_gain_factor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"getGainFactor", b"(III)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#getGainFactor(int,%20int,%20int)>
pub fn LensShadingMap::get_gain_factor(
  self : LensShadingMap,
  color_channel : Int32,
  column : Int32,
  row : Int32,
) -> Float {
  let args = m_lens_shading_map__get_gain_factor.borrow_args(3)
  args.set_i32(0, color_channel)
  args.set_i32(1, column)
  args.set_i32(2, row)
  let value = m_lens_shading_map__get_gain_factor.invoke_f32(self.0, args)
  m_lens_shading_map__get_gain_factor.release_args()
  value
}

///|
let m_lens_shading_map__get_gain_factor_vector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"getGainFactorVector", b"(II)Landroid/hardware/camera2/params/RggbChannelVector;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#getGainFactorVector(int,%20int)>
pub fn LensShadingMap::get_gain_factor_vector(
  self : LensShadingMap,
  column : Int32,
  row : Int32,
) -> RggbChannelVector? {
  let value = m_lens_shading_map__get_gain_factor_vector.invoke_obj_i32_i32(
    self.0,
    column,
    row,
  )
  match value {
    None => None
    Some(obj) => Some(RggbChannelVector::from_jobject(obj))
  }
}

///|
let m_lens_shading_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#hashCode()>
pub fn LensShadingMap::hash_code(self : LensShadingMap) -> Int32 {
  let value = m_lens_shading_map__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_lens_shading_map__row_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"getRowCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#getRowCount()>
pub fn LensShadingMap::row_count(self : LensShadingMap) -> Int32 {
  let value = m_lens_shading_map__row_count.invoke_i32_0(self.0)
  value
}

///|
let m_lens_shading_map__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensShadingMap", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensShadingMap#toString()>
pub fn LensShadingMap::to_string_(self : LensShadingMap) -> String? {
  let value = m_lens_shading_map__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LensShadingMap::cast(
  obj : T,
) -> LensShadingMap? {
  @JniRuntime.cast(obj.as_jobject())
}
