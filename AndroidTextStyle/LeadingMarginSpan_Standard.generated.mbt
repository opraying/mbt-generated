///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard>
/// java: android.text.style.LeadingMarginSpan$Standard
pub struct LeadingMarginSpan_Standard(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan_Standard with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan_Standard with fn from_jobject(
  obj,
) {
  LeadingMarginSpan_Standard(obj)
}

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan_Standard with fn static_class_name() {
  Some(b"android/text/style/LeadingMarginSpan$Standard")
}

///|
pub impl Eq for LeadingMarginSpan_Standard with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LeadingMarginSpan_Standard with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LeadingMarginSpan_Standard with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LeadingMarginSpan_Standard with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LeadingMarginSpan_Standard with Eq::{equal, not_equal}

///|
pub extend LeadingMarginSpan_Standard with Hash::{hash_combine, hash}

///|
pub extend LeadingMarginSpan_Standard with Show::{output, to_string}

///|
pub impl @debug.Debug for LeadingMarginSpan_Standard with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LeadingMarginSpan_Standard",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LeadingMarginSpan_Standard with @debug.Debug::{to_repr}

///|
pub(open) trait IsLeadingMarginSpan_Standard {
  fn as_leading_margin_span_standard(Self) -> LeadingMarginSpan_Standard
}

///|
pub impl IsLeadingMarginSpan_Standard for LeadingMarginSpan_Standard with fn as_leading_margin_span_standard(
  self,
) {
  self
}

///|
pub extend LeadingMarginSpan_Standard with IsLeadingMarginSpan_Standard::{
  as_leading_margin_span_standard,
}

///|
pub impl @AndroidOs.IsParcelable for LeadingMarginSpan_Standard with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_Standard with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @AndroidText.IsParcelableSpan for LeadingMarginSpan_Standard with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_Standard with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsLeadingMarginSpan for LeadingMarginSpan_Standard with fn as_leading_margin_span(
  self,
) {
  LeadingMarginSpan::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_Standard with IsLeadingMarginSpan::{
  as_leading_margin_span,
}

///|
pub impl IsParagraphStyle for LeadingMarginSpan_Standard with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_Standard with IsParagraphStyle::{
  as_paragraph_style,
}

///|
pub impl @JavaLang.IsObject for LeadingMarginSpan_Standard with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_Standard with @JavaLang.IsObject::{as_object}

///|
let m_leading_margin_span_standard__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#describeContents()>
pub fn LeadingMarginSpan_Standard::describe_contents(
  self : LeadingMarginSpan_Standard,
) -> Int32 {
  let value = m_leading_margin_span_standard__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_leading_margin_span_standard__draw_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"drawLeadingMargin", b"(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#drawLeadingMargin(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20boolean,%20android.text.Layout)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPaint,
  T7 : @JavaLang.ToCharSequence,
  T11 : @AndroidText.IsLayout,
] LeadingMarginSpan_Standard::draw_leading_margin(
  self : LeadingMarginSpan_Standard,
  c : T0,
  p : T1,
  x : Int32,
  dir : Int32,
  top : Int32,
  baseline : Int32,
  bottom : Int32,
  text : T7,
  start : Int32,
  end : Int32,
  first : Bool,
  layout : T11,
) -> Unit {
  let args = m_leading_margin_span_standard__draw_leading_margin.borrow_args(12)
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
  m_leading_margin_span_standard__draw_leading_margin.invoke_void(self.0, args)
  m_leading_margin_span_standard__draw_leading_margin.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held11)
}

///|
let m_leading_margin_span_standard__get_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"getLeadingMargin", b"(Z)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#getLeadingMargin(boolean)>
pub fn LeadingMarginSpan_Standard::get_leading_margin(
  self : LeadingMarginSpan_Standard,
  first : Bool,
) -> Int32 {
  let args = m_leading_margin_span_standard__get_leading_margin.borrow_args(1)
  args.set_bool(0, first)
  let value = m_leading_margin_span_standard__get_leading_margin.invoke_i32(
    self.0,
    args,
  )
  m_leading_margin_span_standard__get_leading_margin.release_args()
  value
}

///|
let m_leading_margin_span_standard__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#Standard(int)>
pub fn LeadingMarginSpan_Standard::new(
  every : Int32,
) -> LeadingMarginSpan_Standard {
  let made = m_leading_margin_span_standard__new.invoke_new_i32(every)
  match made {
    Some(obj) => LeadingMarginSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LeadingMarginSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_leading_margin_span_standard__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#Standard(int,%20int)>
pub fn LeadingMarginSpan_Standard::new_int(
  first : Int32,
  rest : Int32,
) -> LeadingMarginSpan_Standard {
  let args = m_leading_margin_span_standard__new_int.borrow_args(2)
  args.set_i32(0, first)
  args.set_i32(1, rest)
  let made = m_leading_margin_span_standard__new_int.invoke_new(args)
  m_leading_margin_span_standard__new_int.release_args()
  match made {
    Some(obj) => LeadingMarginSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LeadingMarginSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_leading_margin_span_standard__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#Standard(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] LeadingMarginSpan_Standard::new_parcel(
  src : T,
) -> LeadingMarginSpan_Standard {
  let made = m_leading_margin_span_standard__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => LeadingMarginSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LeadingMarginSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_leading_margin_span_standard__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#getSpanTypeId()>
pub fn LeadingMarginSpan_Standard::span_type_id(
  self : LeadingMarginSpan_Standard,
) -> Int32 {
  let value = m_leading_margin_span_standard__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_leading_margin_span_standard__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$Standard", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.Standard#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LeadingMarginSpan_Standard::write_to_parcel(
  self : LeadingMarginSpan_Standard,
  dest : T,
  flags : Int32,
) -> Unit {
  m_leading_margin_span_standard__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LeadingMarginSpan_Standard::cast(
  obj : T,
) -> LeadingMarginSpan_Standard? {
  @JniRuntime.cast(obj.as_jobject())
}
