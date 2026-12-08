///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard>
/// java: android.text.style.AlignmentSpan$Standard
pub struct AlignmentSpan_Standard(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentSpan_Standard with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentSpan_Standard with fn from_jobject(
  obj,
) {
  AlignmentSpan_Standard(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentSpan_Standard with fn static_class_name() {
  Some(b"android/text/style/AlignmentSpan$Standard")
}

///|
pub impl Eq for AlignmentSpan_Standard with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentSpan_Standard with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentSpan_Standard with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentSpan_Standard with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentSpan_Standard with Eq::{equal, not_equal}

///|
pub extend AlignmentSpan_Standard with Hash::{hash_combine, hash}

///|
pub extend AlignmentSpan_Standard with Show::{output, to_string}

///|
pub impl @debug.Debug for AlignmentSpan_Standard with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlignmentSpan_Standard",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentSpan_Standard with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlignmentSpan_Standard {
  fn as_alignment_span_standard(Self) -> AlignmentSpan_Standard
}

///|
pub impl IsAlignmentSpan_Standard for AlignmentSpan_Standard with fn as_alignment_span_standard(
  self,
) {
  self
}

///|
pub extend AlignmentSpan_Standard with IsAlignmentSpan_Standard::{
  as_alignment_span_standard,
}

///|
pub impl @AndroidOs.IsParcelable for AlignmentSpan_Standard with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AlignmentSpan_Standard with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for AlignmentSpan_Standard with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend AlignmentSpan_Standard with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsAlignmentSpan for AlignmentSpan_Standard with fn as_alignment_span(
  self,
) {
  AlignmentSpan::from_jobject(self.0)
}

///|
pub extend AlignmentSpan_Standard with IsAlignmentSpan::{as_alignment_span}

///|
pub impl IsParagraphStyle for AlignmentSpan_Standard with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend AlignmentSpan_Standard with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for AlignmentSpan_Standard with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlignmentSpan_Standard with @JavaLang.IsObject::{as_object}

///|
let m_alignment_span_standard__alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan$Standard", b"getAlignment", b"()Landroid/text/Layout$Alignment;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard#getAlignment()>
pub fn AlignmentSpan_Standard::alignment(
  self : AlignmentSpan_Standard,
) -> @AndroidText.Layout_Alignment? {
  let value = m_alignment_span_standard__alignment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.Layout_Alignment::from_jobject(obj))
  }
}

///|
let m_alignment_span_standard__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan$Standard", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard#describeContents()>
pub fn AlignmentSpan_Standard::describe_contents(
  self : AlignmentSpan_Standard,
) -> Int32 {
  let value = m_alignment_span_standard__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_alignment_span_standard__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan$Standard", b"<init>", b"(Landroid/text/Layout$Alignment;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard#Standard(android.text.Layout.Alignment)>
pub fn[T : @AndroidText.IsLayout_Alignment] AlignmentSpan_Standard::new(
  align : T,
) -> AlignmentSpan_Standard {
  let made = m_alignment_span_standard__new.invoke_new_obj(
    align.as_layout_alignment().as_jobject(),
  )
  match made {
    Some(obj) => AlignmentSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlignmentSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alignment_span_standard__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan$Standard", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard#Standard(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] AlignmentSpan_Standard::new_parcel(
  src : T,
) -> AlignmentSpan_Standard {
  let made = m_alignment_span_standard__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => AlignmentSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlignmentSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alignment_span_standard__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan$Standard", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard#getSpanTypeId()>
pub fn AlignmentSpan_Standard::span_type_id(
  self : AlignmentSpan_Standard,
) -> Int32 {
  let value = m_alignment_span_standard__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_alignment_span_standard__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan$Standard", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard#toString()>
pub fn AlignmentSpan_Standard::to_string_(
  self : AlignmentSpan_Standard,
) -> String? {
  let value = m_alignment_span_standard__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_alignment_span_standard__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan$Standard", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan.Standard#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AlignmentSpan_Standard::write_to_parcel(
  self : AlignmentSpan_Standard,
  dest : T,
  flags : Int32,
) -> Unit {
  m_alignment_span_standard__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AlignmentSpan_Standard::cast(
  obj : T,
) -> AlignmentSpan_Standard? {
  @JniRuntime.cast(obj.as_jobject())
}
