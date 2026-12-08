///|
/// A composition of haptic elements that are combined to be playable as a single `VibrationEffect`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition>
/// java: android.os.VibrationEffect$Composition
pub struct VibrationEffect_Composition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VibrationEffect_Composition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VibrationEffect_Composition with fn from_jobject(
  obj,
) {
  VibrationEffect_Composition(obj)
}

///|
pub impl @JniRuntime.JavaObject for VibrationEffect_Composition with fn static_class_name() {
  Some(b"android/os/VibrationEffect$Composition")
}

///|
pub impl Eq for VibrationEffect_Composition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VibrationEffect_Composition with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VibrationEffect_Composition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VibrationEffect_Composition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VibrationEffect_Composition with Eq::{equal, not_equal}

///|
pub extend VibrationEffect_Composition with Hash::{hash_combine, hash}

///|
pub extend VibrationEffect_Composition with Show::{output, to_string}

///|
pub impl @debug.Debug for VibrationEffect_Composition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VibrationEffect_Composition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VibrationEffect_Composition with @debug.Debug::{to_repr}

///|
pub(open) trait IsVibrationEffect_Composition {
  fn as_vibration_effect_composition(Self) -> VibrationEffect_Composition
}

///|
pub impl IsVibrationEffect_Composition for VibrationEffect_Composition with fn as_vibration_effect_composition(
  self,
) {
  self
}

///|
pub extend VibrationEffect_Composition with IsVibrationEffect_Composition::{
  as_vibration_effect_composition,
}

///|
pub impl @JavaLang.IsObject for VibrationEffect_Composition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VibrationEffect_Composition with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_CLICK>
pub const VibrationEffect_Composition_PRIMITIVE_CLICK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_LOW_TICK>
pub const VibrationEffect_Composition_PRIMITIVE_LOW_TICK : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_QUICK_FALL>
pub const VibrationEffect_Composition_PRIMITIVE_QUICK_FALL : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_QUICK_RISE>
pub const VibrationEffect_Composition_PRIMITIVE_QUICK_RISE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_SLOW_RISE>
pub const VibrationEffect_Composition_PRIMITIVE_SLOW_RISE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_SPIN>
pub const VibrationEffect_Composition_PRIMITIVE_SPIN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_THUD>
pub const VibrationEffect_Composition_PRIMITIVE_THUD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#PRIMITIVE_TICK>
pub const VibrationEffect_Composition_PRIMITIVE_TICK : Int32 = 7

///|
let m_vibration_effect_composition__add_primitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect$Composition", b"addPrimitive", b"(I)Landroid/os/VibrationEffect$Composition;",
  false,
)

///|
/// Add a haptic primitive to the end of the current composition.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#addPrimitive(int)>
pub fn VibrationEffect_Composition::add_primitive(
  self : VibrationEffect_Composition,
  primitive_id : Int32,
) -> VibrationEffect_Composition raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_effect_composition__add_primitive.invoke_obj_i32(
    self.0,
    primitive_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationEffect_Composition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationEffect_Composition::from_jobject(obj)
  }
}

///|
pub fn VibrationEffect_Composition::add_primitive_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_effect_composition__add_primitive_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect$Composition", b"addPrimitive", b"(IF)Landroid/os/VibrationEffect$Composition;",
  false,
)

///|
/// Add a haptic primitive to the end of the current composition.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#addPrimitive(int,%20float)>
pub fn VibrationEffect_Composition::add_primitive_float(
  self : VibrationEffect_Composition,
  primitive_id : Int32,
  scale : Float,
) -> VibrationEffect_Composition raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_vibration_effect_composition__add_primitive_float.borrow_args(2)
  args.set_i32(0, primitive_id)
  args.set_f32(1, scale)
  let value = m_vibration_effect_composition__add_primitive_float.invoke_obj(
    self.0,
    args,
  )
  m_vibration_effect_composition__add_primitive_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationEffect_Composition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationEffect_Composition::from_jobject(obj)
  }
}

///|
pub fn VibrationEffect_Composition::add_primitive_float_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_effect_composition__add_primitive_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect$Composition", b"addPrimitive", b"(IFI)Landroid/os/VibrationEffect$Composition;",
  false,
)

///|
/// Add a haptic primitive to the end of the current composition.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#addPrimitive(int,%20float,%20int)>
pub fn VibrationEffect_Composition::add_primitive_float_int(
  self : VibrationEffect_Composition,
  primitive_id : Int32,
  scale : Float,
  delay : Int32,
) -> VibrationEffect_Composition raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_vibration_effect_composition__add_primitive_float_int.borrow_args(
    3,
  )
  args.set_i32(0, primitive_id)
  args.set_f32(1, scale)
  args.set_i32(2, delay)
  let value = m_vibration_effect_composition__add_primitive_float_int.invoke_obj(
    self.0,
    args,
  )
  m_vibration_effect_composition__add_primitive_float_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationEffect_Composition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationEffect_Composition::from_jobject(obj)
  }
}

///|
pub fn VibrationEffect_Composition::add_primitive_float_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vibration_effect_composition__compose : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibrationEffect$Composition", b"compose", b"()Landroid/os/VibrationEffect;",
  false,
)

///|
/// Compose all of the added primitives together into a single `VibrationEffect`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibrationEffect.Composition#compose()>
pub fn VibrationEffect_Composition::compose(
  self : VibrationEffect_Composition,
) -> VibrationEffect raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vibration_effect_composition__compose.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VibrationEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VibrationEffect::from_jobject(obj)
  }
}

///|
pub fn VibrationEffect_Composition::compose_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VibrationEffect_Composition::cast(
  obj : T,
) -> VibrationEffect_Composition? {
  @JniRuntime.cast(obj.as_jobject())
}
