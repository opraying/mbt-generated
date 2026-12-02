/// A structure describing general information about a display, such as its size, density, and font scaling.
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics>
/// java: android.util.DisplayMetrics
pub struct DisplayMetrics(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DisplayMetrics with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DisplayMetrics with from_jobject(obj) {
  DisplayMetrics(obj)
}

pub impl @JniRuntime.JavaObject for DisplayMetrics with static_class_name() {
  Some(b"android/util/DisplayMetrics")
}

pub impl Eq for DisplayMetrics with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DisplayMetrics with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DisplayMetrics with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DisplayMetrics with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DisplayMetrics with Eq::{equal, not_equal}

pub extend DisplayMetrics with Hash::{hash_combine, hash}

pub extend DisplayMetrics with Show::{output, to_string}

pub impl @debug.Debug for DisplayMetrics with to_repr(self) {
  @debug.Repr::opaque_("DisplayMetrics", @debug.Repr::literal(self.0.to_string()))
}

pub extend DisplayMetrics with @debug.Debug::{to_repr}

pub(open) trait IsDisplayMetrics {
  as_display_metrics(Self) -> DisplayMetrics
}

pub impl IsDisplayMetrics for DisplayMetrics with as_display_metrics(self) {
  self
}

pub extend DisplayMetrics with IsDisplayMetrics::{as_display_metrics}

pub impl @JavaLang.IsObject for DisplayMetrics with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DisplayMetrics with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_140>
pub const DisplayMetrics_DENSITY_140 : Int = 140

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_180>
pub const DisplayMetrics_DENSITY_180 : Int = 180

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_200>
pub const DisplayMetrics_DENSITY_200 : Int = 200

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_220>
pub const DisplayMetrics_DENSITY_220 : Int = 220

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_260>
pub const DisplayMetrics_DENSITY_260 : Int = 260

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_280>
pub const DisplayMetrics_DENSITY_280 : Int = 280

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_300>
pub const DisplayMetrics_DENSITY_300 : Int = 300

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_340>
pub const DisplayMetrics_DENSITY_340 : Int = 340

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_360>
pub const DisplayMetrics_DENSITY_360 : Int = 360

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_390>
pub const DisplayMetrics_DENSITY_390 : Int = 390

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_400>
pub const DisplayMetrics_DENSITY_400 : Int = 400

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_420>
pub const DisplayMetrics_DENSITY_420 : Int = 420

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_440>
pub const DisplayMetrics_DENSITY_440 : Int = 440

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_450>
pub const DisplayMetrics_DENSITY_450 : Int = 450

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_520>
pub const DisplayMetrics_DENSITY_520 : Int = 520

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_560>
pub const DisplayMetrics_DENSITY_560 : Int = 560

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_600>
pub const DisplayMetrics_DENSITY_600 : Int = 600

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_DEFAULT>
pub const DisplayMetrics_DENSITY_DEFAULT : Int = 160

let f_display_metrics__density_device_stable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"DENSITY_DEVICE_STABLE", b"I", true)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_DEVICE_STABLE>
pub fn DisplayMetrics::get_density_device_stable() -> Int {
  f_display_metrics__density_device_stable.get_static_i32()
}

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_HIGH>
pub const DisplayMetrics_DENSITY_HIGH : Int = 240

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_LOW>
pub const DisplayMetrics_DENSITY_LOW : Int = 120

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_MEDIUM>
pub const DisplayMetrics_DENSITY_MEDIUM : Int = 160

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_TV>
pub const DisplayMetrics_DENSITY_TV : Int = 213

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_XHIGH>
pub const DisplayMetrics_DENSITY_XHIGH : Int = 320

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_XXHIGH>
pub const DisplayMetrics_DENSITY_XXHIGH : Int = 480

/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DENSITY_XXXHIGH>
pub const DisplayMetrics_DENSITY_XXXHIGH : Int = 640

let f_display_metrics__density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"density", b"F", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#density>
pub fn DisplayMetrics::get_density(self : DisplayMetrics) -> Float {
  f_display_metrics__density.get_f32(self.0)
}

pub fn DisplayMetrics::set_density(self : DisplayMetrics, value : Float) -> Unit {
  f_display_metrics__density.set_f32(self.0, value)
}

let f_display_metrics__density_dpi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"densityDpi", b"I", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#densityDpi>
pub fn DisplayMetrics::get_density_dpi(self : DisplayMetrics) -> Int {
  f_display_metrics__density_dpi.get_i32(self.0)
}

pub fn DisplayMetrics::set_density_dpi(self : DisplayMetrics, value : Int) -> Unit {
  f_display_metrics__density_dpi.set_i32(self.0, value)
}

let f_display_metrics__height_pixels : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"heightPixels", b"I", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#heightPixels>
pub fn DisplayMetrics::get_height_pixels(self : DisplayMetrics) -> Int {
  f_display_metrics__height_pixels.get_i32(self.0)
}

pub fn DisplayMetrics::set_height_pixels(self : DisplayMetrics, value : Int) -> Unit {
  f_display_metrics__height_pixels.set_i32(self.0, value)
}

let f_display_metrics__scaled_density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"scaledDensity", b"F", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#scaledDensity>
pub fn DisplayMetrics::get_scaled_density(self : DisplayMetrics) -> Float {
  f_display_metrics__scaled_density.get_f32(self.0)
}

pub fn DisplayMetrics::set_scaled_density(self : DisplayMetrics, value : Float) -> Unit {
  f_display_metrics__scaled_density.set_f32(self.0, value)
}

let f_display_metrics__width_pixels : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"widthPixels", b"I", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#widthPixels>
pub fn DisplayMetrics::get_width_pixels(self : DisplayMetrics) -> Int {
  f_display_metrics__width_pixels.get_i32(self.0)
}

pub fn DisplayMetrics::set_width_pixels(self : DisplayMetrics, value : Int) -> Unit {
  f_display_metrics__width_pixels.set_i32(self.0, value)
}

let f_display_metrics__xdpi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"xdpi", b"F", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#xdpi>
pub fn DisplayMetrics::get_xdpi(self : DisplayMetrics) -> Float {
  f_display_metrics__xdpi.get_f32(self.0)
}

pub fn DisplayMetrics::set_xdpi(self : DisplayMetrics, value : Float) -> Unit {
  f_display_metrics__xdpi.set_f32(self.0, value)
}

let f_display_metrics__ydpi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/util/DisplayMetrics", b"ydpi", b"F", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#ydpi>
pub fn DisplayMetrics::get_ydpi(self : DisplayMetrics) -> Float {
  f_display_metrics__ydpi.get_f32(self.0)
}

pub fn DisplayMetrics::set_ydpi(self : DisplayMetrics, value : Float) -> Unit {
  f_display_metrics__ydpi.set_f32(self.0, value)
}

let m_display_metrics__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/DisplayMetrics", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayMetrics::equals(self : DisplayMetrics, o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_display_metrics__equals.invoke_bool_obj(self.0, held0)
  value
}

let m_display_metrics__equals_display_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/DisplayMetrics", b"equals", b"(Landroid/util/DisplayMetrics;)Z", false)
/// Returns true if these display metrics equal the other display metrics.
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#equals(android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] DisplayMetrics::equals_display_metrics(self : DisplayMetrics, other : T) -> Bool {
  let value = m_display_metrics__equals_display_metrics.invoke_bool_obj(self.0, other.as_display_metrics().as_jobject())
  value
}

let m_display_metrics__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/DisplayMetrics", b"hashCode", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#hashCode()>
pub fn DisplayMetrics::hash_code(self : DisplayMetrics) -> Int {
  let value = m_display_metrics__hash_code.invoke_i32_0(self.0)
  value
}

let m_display_metrics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/DisplayMetrics", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#DisplayMetrics()>
pub fn DisplayMetrics::new() -> DisplayMetrics {
  let made = m_display_metrics__new.invoke_new_0()
  match made {
    Some(obj) => DisplayMetrics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayMetrics::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_display_metrics__set_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/DisplayMetrics", b"setTo", b"(Landroid/util/DisplayMetrics;)V", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#setTo(android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] DisplayMetrics::set_to(self : DisplayMetrics, o : T) -> Unit {
  m_display_metrics__set_to.invoke_void_obj(self.0, o.as_display_metrics().as_jobject())
}

let m_display_metrics__set_to_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/DisplayMetrics", b"setToDefaults", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#setToDefaults()>
pub fn DisplayMetrics::set_to_defaults(self : DisplayMetrics) -> Unit {
  m_display_metrics__set_to_defaults.invoke_void_0(self.0)
}

let m_display_metrics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/DisplayMetrics", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/util/DisplayMetrics#toString()>
pub fn DisplayMetrics::to_string_(self : DisplayMetrics) -> String? {
  let value = m_display_metrics__to_string_.invoke_string_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] DisplayMetrics::cast(obj : T) -> DisplayMetrics? {
  @JniRuntime.cast(obj.as_jobject())
}

