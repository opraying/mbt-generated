///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan>
/// java: android.text.style.URLSpan
pub struct URLSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLSpan with fn from_jobject(obj) {
  URLSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLSpan with fn static_class_name() {
  Some(b"android/text/style/URLSpan")
}

///|
pub impl Eq for URLSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLSpan with Eq::{equal, not_equal}

///|
pub extend URLSpan with Hash::{hash_combine, hash}

///|
pub extend URLSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for URLSpan with fn to_repr(self) {
  @debug.Repr::opaque_("URLSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend URLSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLSpan {
  fn as_url_span(Self) -> URLSpan
}

///|
pub impl IsURLSpan for URLSpan with fn as_url_span(self) {
  self
}

///|
pub extend URLSpan with IsURLSpan::{as_url_span}

///|
pub impl @AndroidOs.IsParcelable for URLSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend URLSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for URLSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend URLSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

///|
pub impl IsCharacterStyle for URLSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend URLSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsClickableSpan for URLSpan with fn as_clickable_span(self) {
  ClickableSpan::from_jobject(self.0)
}

///|
pub extend URLSpan with IsClickableSpan::{as_clickable_span}

///|
pub impl IsUpdateAppearance for URLSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend URLSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for URLSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLSpan with @JavaLang.IsObject::{as_object}

///|
let m_url_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#describeContents()>
pub fn URLSpan::describe_contents(self : URLSpan) -> Int32 {
  let value = m_url_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_url_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#URLSpan(java.lang.String)>
pub fn URLSpan::new(url : String) -> URLSpan {
  let args = m_url_span__new.borrow_args(1)
  args.set_string(0, url)
  let made = m_url_span__new.invoke_new(args)
  args.drop_locals()
  m_url_span__new.release_args()
  match made {
    Some(obj) => URLSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#URLSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] URLSpan::new_parcel(src : T) -> URLSpan {
  let made = m_url_span__new_parcel.invoke_new_obj(src.as_parcel().as_jobject())
  match made {
    Some(obj) => URLSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_span__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"onClick", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#onClick(android.view.View)>
pub fn[T : @AndroidView.IsView] URLSpan::on_click(
  self : URLSpan,
  widget : T,
) -> Unit {
  m_url_span__on_click.invoke_void_obj(self.0, widget.as_view().as_jobject())
}

///|
let m_url_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#getSpanTypeId()>
pub fn URLSpan::span_type_id(self : URLSpan) -> Int32 {
  let value = m_url_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_url_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#toString()>
pub fn URLSpan::to_string_(self : URLSpan) -> String? {
  let value = m_url_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_url_span__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"getURL", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#getURL()>
pub fn URLSpan::url(self : URLSpan) -> String? {
  let value = m_url_span__url.invoke_string_0(self.0)
  value
}

///|
let m_url_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/URLSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/URLSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] URLSpan::write_to_parcel(
  self : URLSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_url_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] URLSpan::cast(obj : T) -> URLSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ClickableSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] URLSpan::update_draw_state(
  self : URLSpan,
  ds : T,
) -> Unit {
  self.as_clickable_span().update_draw_state(ds)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn URLSpan::underlying(self : URLSpan) -> CharacterStyle? {
  self.as_character_style().underlying()
}
