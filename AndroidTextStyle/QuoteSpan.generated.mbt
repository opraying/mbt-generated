/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan>
/// java: android.text.style.QuoteSpan
pub struct QuoteSpan(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for QuoteSpan with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for QuoteSpan with from_jobject(obj) {
  QuoteSpan(obj)
}

pub impl @JniRuntime.JavaObject for QuoteSpan with static_class_name() {
  Some(b"android/text/style/QuoteSpan")
}

pub impl Eq for QuoteSpan with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for QuoteSpan with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for QuoteSpan with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend QuoteSpan with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend QuoteSpan with Eq::{equal, not_equal}

pub extend QuoteSpan with Hash::{hash_combine, hash}

pub extend QuoteSpan with Show::{output, to_string}

pub impl @debug.Debug for QuoteSpan with to_repr(self) {
  @debug.Repr::opaque_("QuoteSpan", @debug.Repr::literal(self.0.to_string()))
}

pub extend QuoteSpan with @debug.Debug::{to_repr}

pub(open) trait IsQuoteSpan {
  as_quote_span(Self) -> QuoteSpan
}

pub impl IsQuoteSpan for QuoteSpan with as_quote_span(self) {
  self
}

pub extend QuoteSpan with IsQuoteSpan::{as_quote_span}

pub impl @AndroidOs.IsParcelable for QuoteSpan with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend QuoteSpan with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @AndroidText.IsParcelableSpan for QuoteSpan with as_parcelable_span(self) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

pub extend QuoteSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

pub impl IsLeadingMarginSpan for QuoteSpan with as_leading_margin_span(self) {
  LeadingMarginSpan::from_jobject(self.0)
}

pub extend QuoteSpan with IsLeadingMarginSpan::{as_leading_margin_span}

pub impl IsParagraphStyle for QuoteSpan with as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

pub extend QuoteSpan with IsParagraphStyle::{as_paragraph_style}

pub impl @JavaLang.IsObject for QuoteSpan with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend QuoteSpan with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#STANDARD_COLOR>
pub const QuoteSpan_STANDARD_COLOR : Int = -16776961

/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#STANDARD_GAP_WIDTH_PX>
pub const QuoteSpan_STANDARD_GAP_WIDTH_PX : Int = 2

/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#STANDARD_STRIPE_WIDTH_PX>
pub const QuoteSpan_STANDARD_STRIPE_WIDTH_PX : Int = 2

let m_quote_span__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"getColor", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#getColor()>
pub fn QuoteSpan::color(self : QuoteSpan) -> Int {
  let value = m_quote_span__color.invoke_i32_0(self.0)
  value
}

let m_quote_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#describeContents()>
pub fn QuoteSpan::describe_contents(self : QuoteSpan) -> Int {
  let value = m_quote_span__describe_contents.invoke_i32_0(self.0)
  value
}

let m_quote_span__draw_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"drawLeadingMargin", b"(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#drawLeadingMargin(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20boolean,%20android.text.Layout)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidGraphics.IsPaint, T7 : @JavaLang.ToCharSequence, T11 : @AndroidText.IsLayout] QuoteSpan::draw_leading_margin(self : QuoteSpan, c : T0, p : T1, x : Int, dir : Int, top : Int, baseline : Int, bottom : Int, text : T7, start : Int, end : Int, first : Bool, layout : T11) -> Unit {
  let args = m_quote_span__draw_leading_margin.borrow_args(12)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_paint().as_jobject()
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
  let held11 = layout.as_layout().as_jobject()
  args.set_obj(11, held11)
  m_quote_span__draw_leading_margin.invoke_void(self.0, args)
  m_quote_span__draw_leading_margin.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held11)
}

let m_quote_span__gap_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"getGapWidth", b"()I", false)
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#getGapWidth()>
pub fn QuoteSpan::gap_width(self : QuoteSpan) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_quote_span__gap_width.invoke_i32_0(self.0)
  value
}
pub fn QuoteSpan::gap_width_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_quote_span__get_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"getLeadingMargin", b"(Z)I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#getLeadingMargin(boolean)>
pub fn QuoteSpan::get_leading_margin(self : QuoteSpan, first : Bool) -> Int {
  let args = m_quote_span__get_leading_margin.borrow_args(1)
  args.set_bool(0, first)
  let value = m_quote_span__get_leading_margin.invoke_i32(self.0, args)
  m_quote_span__get_leading_margin.release_args()
  value
}

let m_quote_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#QuoteSpan()>
pub fn QuoteSpan::new() -> QuoteSpan {
  let made = m_quote_span__new.invoke_new_0()
  match made {
    Some(obj) => QuoteSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      QuoteSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_quote_span__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"<init>", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#QuoteSpan(int)>
pub fn QuoteSpan::new_int(color : Int) -> QuoteSpan {
  let made = m_quote_span__new_int.invoke_new_i32(color)
  match made {
    Some(obj) => QuoteSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      QuoteSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_quote_span__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"<init>", b"(III)V", false)
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#QuoteSpan(int,%20int,%20int)>
pub fn QuoteSpan::new_int_int_int(color : Int, stripe_width : Int, gap_width : Int) -> QuoteSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_quote_span__new_int_int_int.borrow_args(3)
  args.set_i32(0, color)
  args.set_i32(1, stripe_width)
  args.set_i32(2, gap_width)
  let made = m_quote_span__new_int_int_int.invoke_new(args)
  m_quote_span__new_int_int_int.release_args()
  match made {
    Some(obj) => QuoteSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      QuoteSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn QuoteSpan::new_int_int_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_quote_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"<init>", b"(Landroid/os/Parcel;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#QuoteSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] QuoteSpan::new_parcel(src : T) -> QuoteSpan {
  let made = m_quote_span__new_parcel.invoke_new_obj(src.as_parcel().as_jobject())
  match made {
    Some(obj) => QuoteSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      QuoteSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_quote_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"getSpanTypeId", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#getSpanTypeId()>
pub fn QuoteSpan::span_type_id(self : QuoteSpan) -> Int {
  let value = m_quote_span__span_type_id.invoke_i32_0(self.0)
  value
}

let m_quote_span__stripe_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"getStripeWidth", b"()I", false)
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#getStripeWidth()>
pub fn QuoteSpan::stripe_width(self : QuoteSpan) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_quote_span__stripe_width.invoke_i32_0(self.0)
  value
}
pub fn QuoteSpan::stripe_width_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_quote_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#toString()>
pub fn QuoteSpan::to_string_(self : QuoteSpan) -> String? {
  let value = m_quote_span__to_string_.invoke_string_0(self.0)
  value
}

let m_quote_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/QuoteSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/QuoteSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] QuoteSpan::write_to_parcel(self : QuoteSpan, dest : T, flags : Int) -> Unit {
  let args = m_quote_span__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_quote_span__write_to_parcel.invoke_void(self.0, args)
  m_quote_span__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] QuoteSpan::cast(obj : T) -> QuoteSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

