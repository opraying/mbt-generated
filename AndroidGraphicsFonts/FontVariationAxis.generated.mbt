///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis>
/// java: android.graphics.fonts.FontVariationAxis
pub struct FontVariationAxis(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontVariationAxis with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontVariationAxis with fn from_jobject(obj) {
  FontVariationAxis(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontVariationAxis with fn static_class_name() {
  Some(b"android/graphics/fonts/FontVariationAxis")
}

///|
pub impl Eq for FontVariationAxis with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontVariationAxis with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontVariationAxis with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontVariationAxis with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontVariationAxis with Eq::{equal, not_equal}

///|
pub extend FontVariationAxis with Hash::{hash_combine, hash}

///|
pub extend FontVariationAxis with Show::{output, to_string}

///|
pub impl @debug.Debug for FontVariationAxis with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontVariationAxis",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontVariationAxis with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontVariationAxis {
  fn as_font_variation_axis(Self) -> FontVariationAxis
}

///|
pub impl IsFontVariationAxis for FontVariationAxis with fn as_font_variation_axis(
  self,
) {
  self
}

///|
pub extend FontVariationAxis with IsFontVariationAxis::{as_font_variation_axis}

///|
pub impl @JavaLang.IsObject for FontVariationAxis with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontVariationAxis with @JavaLang.IsObject::{as_object}

///|
let m_font_variation_axis__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FontVariationAxis::equals(
  self : FontVariationAxis,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_font_variation_axis__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_font_variation_axis__from_font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"fromFontVariationSettings", b"(Ljava/lang/String;)[Landroid/graphics/fonts/FontVariationAxis;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#fromFontVariationSettings(java.lang.String)>
pub fn FontVariationAxis::from_font_variation_settings(
  settings : String?,
) -> @JniRuntime.JObjectArray[FontVariationAxis]? {
  let args = m_font_variation_axis__from_font_variation_settings.borrow_args(1)
  args.set_string_opt(0, settings)
  let value = m_font_variation_axis__from_font_variation_settings.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_font_variation_axis__from_font_variation_settings.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_font_variation_axis__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#hashCode()>
pub fn FontVariationAxis::hash_code(self : FontVariationAxis) -> Int32 {
  let value = m_font_variation_axis__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_font_variation_axis__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"<init>", b"(Ljava/lang/String;F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#FontVariationAxis(java.lang.String,%20float)>
pub fn FontVariationAxis::new(
  tag_string : String,
  style_value : Float,
) -> FontVariationAxis {
  let args = m_font_variation_axis__new.borrow_args(2)
  args.set_string(0, tag_string)
  args.set_f32(1, style_value)
  let made = m_font_variation_axis__new.invoke_new(args)
  args.drop_locals()
  m_font_variation_axis__new.release_args()
  match made {
    Some(obj) => FontVariationAxis::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FontVariationAxis::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_font_variation_axis__style_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"getStyleValue", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#getStyleValue()>
pub fn FontVariationAxis::style_value(self : FontVariationAxis) -> Float {
  let value = m_font_variation_axis__style_value.invoke_f32_0(self.0)
  value
}

///|
let m_font_variation_axis__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"getTag", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#getTag()>
pub fn FontVariationAxis::tag(self : FontVariationAxis) -> String? {
  let value = m_font_variation_axis__tag.invoke_string_0(self.0)
  value
}

///|
let m_font_variation_axis__to_font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"toFontVariationSettings", b"([Landroid/graphics/fonts/FontVariationAxis;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#toFontVariationSettings(android.graphics.fonts.FontVariationAxis[])>
pub fn FontVariationAxis::to_font_variation_settings(
  axes : @JniRuntime.JObjectArray[FontVariationAxis]?,
) -> String {
  let held0 = match axes {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_font_variation_axis__to_font_variation_settings.invoke_static_string_obj(
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_font_variation_axis__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontVariationAxis", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontVariationAxis#toString()>
pub fn FontVariationAxis::to_string_(self : FontVariationAxis) -> String {
  let value = m_font_variation_axis__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FontVariationAxis::cast(
  obj : T,
) -> FontVariationAxis? {
  @JniRuntime.cast(obj.as_jobject())
}
