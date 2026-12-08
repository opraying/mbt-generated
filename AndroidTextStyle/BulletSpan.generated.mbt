///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan>
/// java: android.text.style.BulletSpan
pub struct BulletSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BulletSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BulletSpan with fn from_jobject(obj) {
  BulletSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for BulletSpan with fn static_class_name() {
  Some(b"android/text/style/BulletSpan")
}

///|
pub impl Eq for BulletSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BulletSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BulletSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BulletSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BulletSpan with Eq::{equal, not_equal}

///|
pub extend BulletSpan with Hash::{hash_combine, hash}

///|
pub extend BulletSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for BulletSpan with fn to_repr(self) {
  @debug.Repr::opaque_("BulletSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BulletSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsBulletSpan {
  fn as_bullet_span(Self) -> BulletSpan
}

///|
pub impl IsBulletSpan for BulletSpan with fn as_bullet_span(self) {
  self
}

///|
pub extend BulletSpan with IsBulletSpan::{as_bullet_span}

///|
pub impl @AndroidOs.IsParcelable for BulletSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BulletSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for BulletSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend BulletSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

///|
pub impl IsLeadingMarginSpan for BulletSpan with fn as_leading_margin_span(self) {
  LeadingMarginSpan::from_jobject(self.0)
}

///|
pub extend BulletSpan with IsLeadingMarginSpan::{as_leading_margin_span}

///|
pub impl IsParagraphStyle for BulletSpan with fn as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend BulletSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for BulletSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BulletSpan with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#STANDARD_GAP_WIDTH>
pub const BulletSpan_STANDARD_GAP_WIDTH : Int32 = 2

///|
let m_bullet_span__bullet_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"getBulletRadius", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#getBulletRadius()>
pub fn BulletSpan::bullet_radius(
  self : BulletSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bullet_span__bullet_radius.invoke_i32_0(self.0)
  value
}

///|
pub fn BulletSpan::bullet_radius_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bullet_span__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"getColor", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#getColor()>
pub fn BulletSpan::color(self : BulletSpan) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bullet_span__color.invoke_i32_0(self.0)
  value
}

///|
pub fn BulletSpan::color_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bullet_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#describeContents()>
pub fn BulletSpan::describe_contents(self : BulletSpan) -> Int32 {
  let value = m_bullet_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_bullet_span__draw_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"drawLeadingMargin", b"(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#drawLeadingMargin(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20boolean,%20android.text.Layout)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPaint,
  T7 : @JavaLang.ToCharSequence,
  T11 : @AndroidText.IsLayout,
] BulletSpan::draw_leading_margin(
  self : BulletSpan,
  canvas : T0,
  paint : T1,
  x : Int32,
  dir : Int32,
  top : Int32,
  baseline : Int32,
  bottom : Int32,
  text : T7,
  start : Int32,
  end : Int32,
  first : Bool,
  layout : T11?,
) -> Unit {
  let args = m_bullet_span__draw_leading_margin.borrow_args(12)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = paint.as_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, dir)
  args.set_i32(4, top)
  args.set_i32(5, baseline)
  args.set_i32(6, bottom)
  let held7 = text.to_char_sequence()
  args.set_obj(7, held7)
  args.set_i32(8, start)
  args.set_i32(9, end)
  args.set_bool(10, first)
  let held11 = match layout {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_layout().as_jobject()
  }
  args.set_obj(11, held11)
  m_bullet_span__draw_leading_margin.invoke_void(self.0, args)
  m_bullet_span__draw_leading_margin.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held11)
}

///|
let m_bullet_span__gap_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"getGapWidth", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#getGapWidth()>
pub fn BulletSpan::gap_width(
  self : BulletSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bullet_span__gap_width.invoke_i32_0(self.0)
  value
}

///|
pub fn BulletSpan::gap_width_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bullet_span__get_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"getLeadingMargin", b"(Z)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#getLeadingMargin(boolean)>
pub fn BulletSpan::get_leading_margin(self : BulletSpan, first : Bool) -> Int32 {
  let args = m_bullet_span__get_leading_margin.borrow_args(1)
  args.set_bool(0, first)
  let value = m_bullet_span__get_leading_margin.invoke_i32(self.0, args)
  m_bullet_span__get_leading_margin.release_args()
  value
}

///|
let m_bullet_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#BulletSpan()>
pub fn BulletSpan::new() -> BulletSpan {
  let made = m_bullet_span__new.invoke_new_0()
  match made {
    Some(obj) => BulletSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BulletSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bullet_span__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#BulletSpan(int)>
pub fn BulletSpan::new_int(gap_width : Int32) -> BulletSpan {
  let made = m_bullet_span__new_int.invoke_new_i32(gap_width)
  match made {
    Some(obj) => BulletSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BulletSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bullet_span__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#BulletSpan(int,%20int)>
pub fn BulletSpan::new_int_int(gap_width : Int32, color : Int32) -> BulletSpan {
  let args = m_bullet_span__new_int_int.borrow_args(2)
  args.set_i32(0, gap_width)
  args.set_i32(1, color)
  let made = m_bullet_span__new_int_int.invoke_new(args)
  m_bullet_span__new_int_int.release_args()
  match made {
    Some(obj) => BulletSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BulletSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bullet_span__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"<init>", b"(III)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#BulletSpan(int,%20int,%20int)>
pub fn BulletSpan::new_int_int_int(
  gap_width : Int32,
  color : Int32,
  bullet_radius : Int32,
) -> BulletSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bullet_span__new_int_int_int.borrow_args(3)
  args.set_i32(0, gap_width)
  args.set_i32(1, color)
  args.set_i32(2, bullet_radius)
  let made = m_bullet_span__new_int_int_int.invoke_new(args)
  m_bullet_span__new_int_int_int.release_args()
  match made {
    Some(obj) => BulletSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BulletSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BulletSpan::new_int_int_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bullet_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#BulletSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] BulletSpan::new_parcel(src : T) -> BulletSpan {
  let made = m_bullet_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => BulletSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BulletSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bullet_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#getSpanTypeId()>
pub fn BulletSpan::span_type_id(self : BulletSpan) -> Int32 {
  let value = m_bullet_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_bullet_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#toString()>
pub fn BulletSpan::to_string_(self : BulletSpan) -> String? {
  let value = m_bullet_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_bullet_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BulletSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BulletSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BulletSpan::write_to_parcel(
  self : BulletSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_bullet_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BulletSpan::cast(obj : T) -> BulletSpan? {
  @JniRuntime.cast(obj.as_jobject())
}
