///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan>
/// java: android.text.style.ImageSpan
pub struct ImageSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageSpan with fn from_jobject(obj) {
  ImageSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageSpan with fn static_class_name() {
  Some(b"android/text/style/ImageSpan")
}

///|
pub impl Eq for ImageSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageSpan with Eq::{equal, not_equal}

///|
pub extend ImageSpan with Hash::{hash_combine, hash}

///|
pub extend ImageSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageSpan with fn to_repr(self) {
  @debug.Repr::opaque_("ImageSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ImageSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageSpan {
  fn as_image_span(Self) -> ImageSpan
}

///|
pub impl IsImageSpan for ImageSpan with fn as_image_span(self) {
  self
}

///|
pub extend ImageSpan with IsImageSpan::{as_image_span}

///|
pub impl IsCharacterStyle for ImageSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend ImageSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsDynamicDrawableSpan for ImageSpan with fn as_dynamic_drawable_span(
  self,
) {
  DynamicDrawableSpan::from_jobject(self.0)
}

///|
pub extend ImageSpan with IsDynamicDrawableSpan::{as_dynamic_drawable_span}

///|
pub impl IsMetricAffectingSpan for ImageSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend ImageSpan with IsMetricAffectingSpan::{as_metric_affecting_span}

///|
pub impl IsReplacementSpan for ImageSpan with fn as_replacement_span(self) {
  ReplacementSpan::from_jobject(self.0)
}

///|
pub extend ImageSpan with IsReplacementSpan::{as_replacement_span}

///|
pub impl IsUpdateAppearance for ImageSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend ImageSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for ImageSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend ImageSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for ImageSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageSpan with @JavaLang.IsObject::{as_object}

///|
let m_image_span__drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"getDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#getDrawable()>
pub fn ImageSpan::drawable(
  self : ImageSpan,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_image_span__drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_image_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/graphics/Bitmap;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] ImageSpan::new(b : T) -> ImageSpan {
  let made = m_image_span__new.invoke_new_obj(b.as_bitmap().as_jobject())
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_context_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/content/Context;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.content.Context,%20android.graphics.Bitmap)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidGraphics.IsBitmap] ImageSpan::new_context_bitmap(
  context : T0,
  bitmap : T1,
) -> ImageSpan {
  let args = m_image_span__new_context_bitmap.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = bitmap.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let made = m_image_span__new_context_bitmap.invoke_new(args)
  m_image_span__new_context_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_context_bitmap_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/content/Context;Landroid/graphics/Bitmap;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.content.Context,%20android.graphics.Bitmap,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidGraphics.IsBitmap] ImageSpan::new_context_bitmap_int(
  context : T0,
  bitmap : T1,
  vertical_alignment : Int32,
) -> ImageSpan {
  let args = m_image_span__new_context_bitmap_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = bitmap.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, vertical_alignment)
  let made = m_image_span__new_context_bitmap_int.invoke_new(args)
  m_image_span__new_context_bitmap_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/content/Context;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ImageSpan::new_context_int(
  context : T,
  resource_id : Int32,
) -> ImageSpan {
  let args = m_image_span__new_context_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource_id)
  let made = m_image_span__new_context_int.invoke_new(args)
  m_image_span__new_context_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_context_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/content/Context;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] ImageSpan::new_context_int_int(
  context : T,
  resource_id : Int32,
  vertical_alignment : Int32,
) -> ImageSpan {
  let args = m_image_span__new_context_int_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource_id)
  args.set_i32(2, vertical_alignment)
  let made = m_image_span__new_context_int_int.invoke_new(args)
  m_image_span__new_context_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_context_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/content/Context;Landroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ImageSpan::new_context_uri(
  context : T0,
  uri : T1,
) -> ImageSpan {
  let args = m_image_span__new_context_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let made = m_image_span__new_context_uri.invoke_new(args)
  m_image_span__new_context_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_context_uri_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/content/Context;Landroid/net/Uri;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.content.Context,%20android.net.Uri,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ImageSpan::new_context_uri_int(
  context : T0,
  uri : T1,
  vertical_alignment : Int32,
) -> ImageSpan {
  let args = m_image_span__new_context_uri_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, vertical_alignment)
  let made = m_image_span__new_context_uri_int.invoke_new(args)
  m_image_span__new_context_uri_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ImageSpan::new_drawable(
  drawable : T,
) -> ImageSpan {
  let made = m_image_span__new_drawable.invoke_new_obj(
    drawable.as_drawable().as_jobject(),
  )
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/graphics/drawable/Drawable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.graphics.drawable.Drawable,%20int)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ImageSpan::new_drawable_int(
  drawable : T,
  vertical_alignment : Int32,
) -> ImageSpan {
  let args = m_image_span__new_drawable_int.borrow_args(2)
  let held0 = drawable.as_drawable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, vertical_alignment)
  let made = m_image_span__new_drawable_int.invoke_new(args)
  m_image_span__new_drawable_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_drawable_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.graphics.drawable.Drawable,%20java.lang.String)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ImageSpan::new_drawable_string(
  drawable : T,
  source : String,
) -> ImageSpan {
  let args = m_image_span__new_drawable_string.borrow_args(2)
  let held0 = drawable.as_drawable().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, source)
  let made = m_image_span__new_drawable_string.invoke_new(args)
  args.drop_locals()
  m_image_span__new_drawable_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_drawable_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.graphics.drawable.Drawable,%20java.lang.String,%20int)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ImageSpan::new_drawable_string_int(
  drawable : T,
  source : String,
  vertical_alignment : Int32,
) -> ImageSpan {
  let args = m_image_span__new_drawable_string_int.borrow_args(3)
  let held0 = drawable.as_drawable().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, source)
  args.set_i32(2, vertical_alignment)
  let made = m_image_span__new_drawable_string_int.invoke_new(args)
  args.drop_locals()
  m_image_span__new_drawable_string_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"<init>", b"(Landroid/graphics/Bitmap;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#ImageSpan(android.graphics.Bitmap,%20int)>
pub fn[T : @AndroidGraphics.IsBitmap] ImageSpan::new_int(
  b : T,
  vertical_alignment : Int32,
) -> ImageSpan {
  let args = m_image_span__new_int.borrow_args(2)
  let held0 = b.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, vertical_alignment)
  let made = m_image_span__new_int.invoke_new(args)
  m_image_span__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ImageSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_image_span__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"getSource", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#getSource()>
pub fn ImageSpan::source(self : ImageSpan) -> String? {
  let value = m_image_span__source.invoke_string_0(self.0)
  value
}

///|
let m_image_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ImageSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ImageSpan#toString()>
pub fn ImageSpan::to_string_(self : ImageSpan) -> String? {
  let value = m_image_span__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageSpan::cast(obj : T) -> ImageSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#getVerticalAlignment()>
pub fn ImageSpan::vertical_alignment(self : ImageSpan) -> Int32 {
  self.as_dynamic_drawable_span().vertical_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#getSize(android.graphics.Paint,%20java.lang.CharSequence,%20int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @AndroidGraphics.IsPaint,
  T1 : @JavaLang.ToCharSequence,
  T4 : @AndroidGraphics.IsPaint_FontMetricsInt,
] ImageSpan::get_size(
  self : ImageSpan,
  paint : T0,
  text : T1,
  start : Int32,
  end : Int32,
  fm : T4?,
) -> Int32 {
  self.as_dynamic_drawable_span().get_size(paint, text, start, end, fm)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#draw(android.graphics.Canvas,%20java.lang.CharSequence,%20int,%20int,%20float,%20int,%20int,%20int,%20android.graphics.Paint)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @JavaLang.ToCharSequence,
  T8 : @AndroidGraphics.IsPaint,
] ImageSpan::draw(
  self : ImageSpan,
  canvas : T0,
  text : T1,
  start : Int32,
  end : Int32,
  x : Float,
  top : Int32,
  y : Int32,
  bottom : Int32,
  paint : T8,
) -> Unit {
  self
  .as_dynamic_drawable_span()
  .draw(canvas, text, start, end, x, top, y, bottom, paint)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#getContentDescription()>
pub fn ImageSpan::content_description(
  self : ImageSpan,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_replacement_span().content_description()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ImageSpan::set_content_description(
  self : ImageSpan,
  content_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_replacement_span().set_content_description(content_description)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ImageSpan::update_measure_state(
  self : ImageSpan,
  p : T,
) -> Unit {
  self.as_replacement_span().update_measure_state(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ImageSpan::update_draw_state(
  self : ImageSpan,
  ds : T,
) -> Unit {
  self.as_replacement_span().update_draw_state(ds)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn ImageSpan::underlying(self : ImageSpan) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
