///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard>
/// java: android.text.style.LineHeightSpan$Standard
pub struct LineHeightSpan_Standard(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan_Standard with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan_Standard with fn from_jobject(
  obj,
) {
  LineHeightSpan_Standard(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan_Standard with fn static_class_name() {
  Some(b"android/text/style/LineHeightSpan$Standard")
}

///|
pub impl Eq for LineHeightSpan_Standard with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineHeightSpan_Standard with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineHeightSpan_Standard with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineHeightSpan_Standard with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineHeightSpan_Standard with Eq::{equal, not_equal}

///|
pub extend LineHeightSpan_Standard with Hash::{hash_combine, hash}

///|
pub extend LineHeightSpan_Standard with Show::{output, to_string}

///|
pub impl @debug.Debug for LineHeightSpan_Standard with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineHeightSpan_Standard",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineHeightSpan_Standard with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineHeightSpan_Standard {
  fn as_line_height_span_standard(Self) -> LineHeightSpan_Standard
}

///|
pub impl IsLineHeightSpan_Standard for LineHeightSpan_Standard with fn as_line_height_span_standard(
  self,
) {
  self
}

///|
pub extend LineHeightSpan_Standard with IsLineHeightSpan_Standard::{
  as_line_height_span_standard,
}

///|
pub impl @AndroidOs.IsParcelable for LineHeightSpan_Standard with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_Standard with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for LineHeightSpan_Standard with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_Standard with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsLineHeightSpan for LineHeightSpan_Standard with fn as_line_height_span(
  self,
) {
  LineHeightSpan::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_Standard with IsLineHeightSpan::{as_line_height_span}

///|
pub impl IsParagraphStyle for LineHeightSpan_Standard with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_Standard with IsParagraphStyle::{as_paragraph_style}

///|
pub impl IsWrapTogetherSpan for LineHeightSpan_Standard with fn as_wrap_together_span(
  self,
) {
  WrapTogetherSpan::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_Standard with IsWrapTogetherSpan::{
  as_wrap_together_span,
}

///|
pub impl @JavaLang.IsObject for LineHeightSpan_Standard with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_Standard with @JavaLang.IsObject::{as_object}

///|
let m_line_height_span_standard__choose_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$Standard", b"chooseHeight", b"(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard#chooseHeight(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T5 : @AndroidGraphics.IsPaint_FontMetricsInt,
] LineHeightSpan_Standard::choose_height(
  self : LineHeightSpan_Standard,
  text : T0,
  start : Int32,
  end : Int32,
  spanstartv : Int32,
  line_height : Int32,
  fm : T5,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_line_height_span_standard__choose_height.borrow_args(6)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, spanstartv)
  args.set_i32(4, line_height)
  let held5 = fm.as_paint_font_metrics_int().as_jobject()
  args.set_obj(5, held5)
  m_line_height_span_standard__choose_height.invoke_void(self.0, args)
  m_line_height_span_standard__choose_height.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
pub fn LineHeightSpan_Standard::choose_height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_height_span_standard__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$Standard", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard#describeContents()>
pub fn LineHeightSpan_Standard::describe_contents(
  self : LineHeightSpan_Standard,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_line_height_span_standard__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn LineHeightSpan_Standard::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_height_span_standard__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$Standard", b"getHeight", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard#getHeight()>
pub fn LineHeightSpan_Standard::height(
  self : LineHeightSpan_Standard,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_line_height_span_standard__height.invoke_i32_0(self.0)
  value
}

///|
pub fn LineHeightSpan_Standard::height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_height_span_standard__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$Standard", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard#Standard(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] LineHeightSpan_Standard::new(
  src : T,
) -> LineHeightSpan_Standard raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_line_height_span_standard__new.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => LineHeightSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineHeightSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LineHeightSpan_Standard::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_height_span_standard__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$Standard", b"<init>", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard#Standard(int)>
pub fn LineHeightSpan_Standard::new_int(
  height : Int32,
) -> LineHeightSpan_Standard raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_line_height_span_standard__new_int.invoke_new_i32(height)
  match made {
    Some(obj) => LineHeightSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineHeightSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LineHeightSpan_Standard::new_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_height_span_standard__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$Standard", b"getSpanTypeId", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard#getSpanTypeId()>
pub fn LineHeightSpan_Standard::span_type_id(
  self : LineHeightSpan_Standard,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_line_height_span_standard__span_type_id.invoke_i32_0(self.0)
  value
}

///|
pub fn LineHeightSpan_Standard::span_type_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_line_height_span_standard__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$Standard", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.Standard#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LineHeightSpan_Standard::write_to_parcel(
  self : LineHeightSpan_Standard,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_line_height_span_standard__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn LineHeightSpan_Standard::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] LineHeightSpan_Standard::cast(
  obj : T,
) -> LineHeightSpan_Standard? {
  @JniRuntime.cast(obj.as_jobject())
}
