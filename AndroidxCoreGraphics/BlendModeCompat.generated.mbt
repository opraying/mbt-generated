///|
/// Compat version of `android.graphics.BlendMode`, usages of `BlendModeCompat` will map to `android.graphics.PorterDuff.Mode` wherever possible
/// signature: Ljava/lang/Enum<Landroidx/core/graphics/BlendModeCompat;>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat>
/// java: androidx.core.graphics.BlendModeCompat
pub struct BlendModeCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlendModeCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlendModeCompat with fn from_jobject(obj) {
  BlendModeCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlendModeCompat with fn static_class_name() {
  Some(b"androidx/core/graphics/BlendModeCompat")
}

///|
pub impl Eq for BlendModeCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlendModeCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlendModeCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlendModeCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlendModeCompat with Eq::{equal, not_equal}

///|
pub extend BlendModeCompat with Hash::{hash_combine, hash}

///|
pub extend BlendModeCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for BlendModeCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BlendModeCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlendModeCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlendModeCompat {
  fn as_blend_mode_compat(Self) -> BlendModeCompat
}

///|
pub impl IsBlendModeCompat for BlendModeCompat with fn as_blend_mode_compat(
  self,
) {
  self
}

///|
pub extend BlendModeCompat with IsBlendModeCompat::{as_blend_mode_compat}

///|
pub impl @JavaIo.IsSerializable for BlendModeCompat with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BlendModeCompat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for BlendModeCompat with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend BlendModeCompat with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for BlendModeCompat with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend BlendModeCompat with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for BlendModeCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlendModeCompat with @JavaLang.IsObject::{as_object}

///|
let f_blend_mode_compat__clear : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"CLEAR", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#CLEAR>
pub fn BlendModeCompat::get_clear() -> BlendModeCompat {
  match f_blend_mode_compat__clear.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"COLOR", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#COLOR>
pub fn BlendModeCompat::get_color() -> BlendModeCompat {
  match f_blend_mode_compat__color.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__color_burn : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"COLOR_BURN", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#COLOR_BURN>
pub fn BlendModeCompat::get_color_burn() -> BlendModeCompat {
  match f_blend_mode_compat__color_burn.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__color_dodge : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"COLOR_DODGE", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#COLOR_DODGE>
pub fn BlendModeCompat::get_color_dodge() -> BlendModeCompat {
  match f_blend_mode_compat__color_dodge.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__darken : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"DARKEN", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#DARKEN>
pub fn BlendModeCompat::get_darken() -> BlendModeCompat {
  match f_blend_mode_compat__darken.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__difference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"DIFFERENCE", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#DIFFERENCE>
pub fn BlendModeCompat::get_difference() -> BlendModeCompat {
  match f_blend_mode_compat__difference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__dst : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"DST", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#DST>
pub fn BlendModeCompat::get_dst() -> BlendModeCompat {
  match f_blend_mode_compat__dst.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__dst_atop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"DST_ATOP", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#DST_ATOP>
pub fn BlendModeCompat::get_dst_atop() -> BlendModeCompat {
  match f_blend_mode_compat__dst_atop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__dst_in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"DST_IN", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#DST_IN>
pub fn BlendModeCompat::get_dst_in() -> BlendModeCompat {
  match f_blend_mode_compat__dst_in.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__dst_out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"DST_OUT", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#DST_OUT>
pub fn BlendModeCompat::get_dst_out() -> BlendModeCompat {
  match f_blend_mode_compat__dst_out.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__dst_over : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"DST_OVER", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#DST_OVER>
pub fn BlendModeCompat::get_dst_over() -> BlendModeCompat {
  match f_blend_mode_compat__dst_over.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__exclusion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"EXCLUSION", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#EXCLUSION>
pub fn BlendModeCompat::get_exclusion() -> BlendModeCompat {
  match f_blend_mode_compat__exclusion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__hard_light : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"HARD_LIGHT", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#HARD_LIGHT>
pub fn BlendModeCompat::get_hard_light() -> BlendModeCompat {
  match f_blend_mode_compat__hard_light.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__hue : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"HUE", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#HUE>
pub fn BlendModeCompat::get_hue() -> BlendModeCompat {
  match f_blend_mode_compat__hue.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__lighten : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"LIGHTEN", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#LIGHTEN>
pub fn BlendModeCompat::get_lighten() -> BlendModeCompat {
  match f_blend_mode_compat__lighten.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__luminosity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"LUMINOSITY", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#LUMINOSITY>
pub fn BlendModeCompat::get_luminosity() -> BlendModeCompat {
  match f_blend_mode_compat__luminosity.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__modulate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"MODULATE", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#MODULATE>
pub fn BlendModeCompat::get_modulate() -> BlendModeCompat {
  match f_blend_mode_compat__modulate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__multiply : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"MULTIPLY", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#MULTIPLY>
pub fn BlendModeCompat::get_multiply() -> BlendModeCompat {
  match f_blend_mode_compat__multiply.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__overlay : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"OVERLAY", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#OVERLAY>
pub fn BlendModeCompat::get_overlay() -> BlendModeCompat {
  match f_blend_mode_compat__overlay.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__plus : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"PLUS", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#PLUS>
pub fn BlendModeCompat::get_plus() -> BlendModeCompat {
  match f_blend_mode_compat__plus.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__saturation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SATURATION", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SATURATION>
pub fn BlendModeCompat::get_saturation() -> BlendModeCompat {
  match f_blend_mode_compat__saturation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__screen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SCREEN", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SCREEN>
pub fn BlendModeCompat::get_screen() -> BlendModeCompat {
  match f_blend_mode_compat__screen.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__soft_light : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SOFT_LIGHT", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SOFT_LIGHT>
pub fn BlendModeCompat::get_soft_light() -> BlendModeCompat {
  match f_blend_mode_compat__soft_light.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__src : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SRC", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SRC>
pub fn BlendModeCompat::get_src() -> BlendModeCompat {
  match f_blend_mode_compat__src.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__src_atop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SRC_ATOP", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SRC_ATOP>
pub fn BlendModeCompat::get_src_atop() -> BlendModeCompat {
  match f_blend_mode_compat__src_atop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__src_in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SRC_IN", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SRC_IN>
pub fn BlendModeCompat::get_src_in() -> BlendModeCompat {
  match f_blend_mode_compat__src_in.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__src_out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SRC_OUT", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SRC_OUT>
pub fn BlendModeCompat::get_src_out() -> BlendModeCompat {
  match f_blend_mode_compat__src_out.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__src_over : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"SRC_OVER", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#SRC_OVER>
pub fn BlendModeCompat::get_src_over() -> BlendModeCompat {
  match f_blend_mode_compat__src_over.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let f_blend_mode_compat__xor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"XOR", b"Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#XOR>
pub fn BlendModeCompat::get_xor() -> BlendModeCompat {
  match f_blend_mode_compat__xor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendModeCompat::from_jobject(obj)
  }
}

///|
let m_blend_mode_compat__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"valueOf", b"(Ljava/lang/String;)Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#valueOf(java.lang.String)>
pub fn BlendModeCompat::value_of(name : String) -> BlendModeCompat? {
  let args = m_blend_mode_compat__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_blend_mode_compat__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_blend_mode_compat__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(BlendModeCompat::from_jobject(obj))
  }
}

///|
let m_blend_mode_compat__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BlendModeCompat", b"values", b"()[Landroidx/core/graphics/BlendModeCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeCompat#values()>
pub fn BlendModeCompat::values() -> @JniRuntime.JObjectArray[BlendModeCompat]? {
  let value = m_blend_mode_compat__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BlendModeCompat::cast(
  obj : T,
) -> BlendModeCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn BlendModeCompat::name(self : BlendModeCompat) -> String {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn BlendModeCompat::ordinal(self : BlendModeCompat) -> Int32 {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn BlendModeCompat::to_string_(self : BlendModeCompat) -> String {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BlendModeCompat::equals(
  self : BlendModeCompat,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn BlendModeCompat::hash_code(self : BlendModeCompat) -> Int32 {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn BlendModeCompat::clone(
  self : BlendModeCompat,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsBlendModeCompat] BlendModeCompat::compare_to(
  self : BlendModeCompat,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_blend_mode_compat())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn BlendModeCompat::declaring_class(
  self : BlendModeCompat,
) -> @JavaLang.Class[BlendModeCompat] {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn BlendModeCompat::finalize(self : BlendModeCompat) -> Unit {
  let super_ : @JavaLang.Enum[BlendModeCompat] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
