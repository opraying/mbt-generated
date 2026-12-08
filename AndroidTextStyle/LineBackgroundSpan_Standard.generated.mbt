///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard>
/// java: android.text.style.LineBackgroundSpan$Standard
pub struct LineBackgroundSpan_Standard(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineBackgroundSpan_Standard with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineBackgroundSpan_Standard with fn from_jobject(
  obj,
) {
  LineBackgroundSpan_Standard(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineBackgroundSpan_Standard with fn static_class_name() {
  Some(b"android/text/style/LineBackgroundSpan$Standard")
}

///|
pub impl Eq for LineBackgroundSpan_Standard with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineBackgroundSpan_Standard with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineBackgroundSpan_Standard with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineBackgroundSpan_Standard with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineBackgroundSpan_Standard with Eq::{equal, not_equal}

///|
pub extend LineBackgroundSpan_Standard with Hash::{hash_combine, hash}

///|
pub extend LineBackgroundSpan_Standard with Show::{output, to_string}

///|
pub impl @debug.Debug for LineBackgroundSpan_Standard with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineBackgroundSpan_Standard",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineBackgroundSpan_Standard with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineBackgroundSpan_Standard {
  fn as_line_background_span_standard(Self) -> LineBackgroundSpan_Standard
}

///|
pub impl IsLineBackgroundSpan_Standard for LineBackgroundSpan_Standard with fn as_line_background_span_standard(
  self,
) {
  self
}

///|
pub extend LineBackgroundSpan_Standard with IsLineBackgroundSpan_Standard::{
  as_line_background_span_standard,
}

///|
pub impl @AndroidOs.IsParcelable for LineBackgroundSpan_Standard with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LineBackgroundSpan_Standard with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @AndroidText.IsParcelableSpan for LineBackgroundSpan_Standard with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend LineBackgroundSpan_Standard with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsLineBackgroundSpan for LineBackgroundSpan_Standard with fn as_line_background_span(
  self,
) {
  LineBackgroundSpan::from_jobject(self.0)
}

///|
pub extend LineBackgroundSpan_Standard with IsLineBackgroundSpan::{
  as_line_background_span,
}

///|
pub impl IsParagraphStyle for LineBackgroundSpan_Standard with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LineBackgroundSpan_Standard with IsParagraphStyle::{
  as_paragraph_style,
}

///|
pub impl @JavaLang.IsObject for LineBackgroundSpan_Standard with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LineBackgroundSpan_Standard with @JavaLang.IsObject::{as_object}

///|
let m_line_background_span_standard__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan$Standard", b"getColor", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard#getColor()>
pub fn LineBackgroundSpan_Standard::color(
  self : LineBackgroundSpan_Standard,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_line_background_span_standard__color.invoke_i32_0(self.0)
  value
}

///|
pub fn LineBackgroundSpan_Standard::color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_background_span_standard__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan$Standard", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard#describeContents()>
pub fn LineBackgroundSpan_Standard::describe_contents(
  self : LineBackgroundSpan_Standard,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_line_background_span_standard__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn LineBackgroundSpan_Standard::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_background_span_standard__draw_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan$Standard", b"drawBackground", b"(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;III)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard#drawBackground(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPaint,
  T7 : @JavaLang.ToCharSequence,
] LineBackgroundSpan_Standard::draw_background(
  self : LineBackgroundSpan_Standard,
  canvas : T0,
  paint : T1,
  left : Int32,
  right : Int32,
  top : Int32,
  baseline : Int32,
  bottom : Int32,
  text : T7,
  start : Int32,
  end : Int32,
  line_number : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_line_background_span_standard__draw_background.borrow_args(11)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = paint.as_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, left)
  args.set_i32(3, right)
  args.set_i32(4, top)
  args.set_i32(5, baseline)
  args.set_i32(6, bottom)
  let held7 = text.to_char_sequence()
  args.set_obj(7, held7)
  args.set_i32(8, start)
  args.set_i32(9, end)
  args.set_i32(10, line_number)
  m_line_background_span_standard__draw_background.invoke_void(self.0, args)
  m_line_background_span_standard__draw_background.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
}

///|
pub fn LineBackgroundSpan_Standard::draw_background_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_background_span_standard__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan$Standard", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard#Standard(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] LineBackgroundSpan_Standard::new(
  src : T,
) -> LineBackgroundSpan_Standard raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_line_background_span_standard__new.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => LineBackgroundSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineBackgroundSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LineBackgroundSpan_Standard::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_background_span_standard__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan$Standard", b"<init>", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard#Standard(int)>
pub fn LineBackgroundSpan_Standard::new_int(
  color : Int32,
) -> LineBackgroundSpan_Standard raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_line_background_span_standard__new_int.invoke_new_i32(color)
  match made {
    Some(obj) => LineBackgroundSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineBackgroundSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LineBackgroundSpan_Standard::new_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_background_span_standard__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan$Standard", b"getSpanTypeId", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard#getSpanTypeId()>
pub fn LineBackgroundSpan_Standard::span_type_id(
  self : LineBackgroundSpan_Standard,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_line_background_span_standard__span_type_id.invoke_i32_0(self.0)
  value
}

///|
pub fn LineBackgroundSpan_Standard::span_type_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_background_span_standard__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan$Standard", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan.Standard#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LineBackgroundSpan_Standard::write_to_parcel(
  self : LineBackgroundSpan_Standard,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_line_background_span_standard__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn LineBackgroundSpan_Standard::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] LineBackgroundSpan_Standard::cast(
  obj : T,
) -> LineBackgroundSpan_Standard? {
  @JniRuntime.cast(obj.as_jobject())
}
