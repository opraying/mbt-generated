///|
/// This class processes HTML strings into displayable styled text.
/// Docs: <https://developer.android.com/reference/android/text/Html>
/// java: android.text.Html
pub struct Html(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Html with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Html with fn from_jobject(obj) {
  Html(obj)
}

///|
pub impl @JniRuntime.JavaObject for Html with fn static_class_name() {
  Some(b"android/text/Html")
}

///|
pub impl Eq for Html with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Html with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Html with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Html with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Html with Eq::{equal, not_equal}

///|
pub extend Html with Hash::{hash_combine, hash}

///|
pub extend Html with Show::{output, to_string}

///|
pub impl @debug.Debug for Html with fn to_repr(self) {
  @debug.Repr::opaque_("Html", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Html with @debug.Debug::{to_repr}

///|
pub(open) trait IsHtml {
  fn as_html(Self) -> Html
}

///|
pub impl IsHtml for Html with fn as_html(self) {
  self
}

///|
pub extend Html with IsHtml::{as_html}

///|
pub impl @JavaLang.IsObject for Html with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Html with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_MODE_COMPACT>
pub const Html_FROM_HTML_MODE_COMPACT : Int32 = 63

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_MODE_LEGACY>
pub const Html_FROM_HTML_MODE_LEGACY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_OPTION_USE_CSS_COLORS>
pub const Html_FROM_HTML_OPTION_USE_CSS_COLORS : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_SEPARATOR_LINE_BREAK_BLOCKQUOTE>
pub const Html_FROM_HTML_SEPARATOR_LINE_BREAK_BLOCKQUOTE : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_SEPARATOR_LINE_BREAK_DIV>
pub const Html_FROM_HTML_SEPARATOR_LINE_BREAK_DIV : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_SEPARATOR_LINE_BREAK_HEADING>
pub const Html_FROM_HTML_SEPARATOR_LINE_BREAK_HEADING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_SEPARATOR_LINE_BREAK_LIST>
pub const Html_FROM_HTML_SEPARATOR_LINE_BREAK_LIST : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_SEPARATOR_LINE_BREAK_LIST_ITEM>
pub const Html_FROM_HTML_SEPARATOR_LINE_BREAK_LIST_ITEM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#FROM_HTML_SEPARATOR_LINE_BREAK_PARAGRAPH>
pub const Html_FROM_HTML_SEPARATOR_LINE_BREAK_PARAGRAPH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#TO_HTML_PARAGRAPH_LINES_CONSECUTIVE>
pub const Html_TO_HTML_PARAGRAPH_LINES_CONSECUTIVE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#TO_HTML_PARAGRAPH_LINES_INDIVIDUAL>
pub const Html_TO_HTML_PARAGRAPH_LINES_INDIVIDUAL : Int32 = 1

///|
let m_html__escape_html : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html", b"escapeHtml", b"(Ljava/lang/CharSequence;)Ljava/lang/String;",
  true,
)

///|
/// Returns an HTML escaped representation of the given plain text.
/// Docs: <https://developer.android.com/reference/android/text/Html#escapeHtml(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Html::escape_html(text : T) -> String? {
  let value = m_html__escape_html.invoke_static_string_obj(
    text.to_char_sequence(),
  )
  value
}

///|
let m_html__from_html : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html", b"fromHtml", b"(Ljava/lang/String;)Landroid/text/Spanned;",
  true,
)

///|
/// Returns displayable styled text from the provided HTML string with the legacy flags `#FROM_HTML_MODE_LEGACY`.
/// Docs: <https://developer.android.com/reference/android/text/Html#fromHtml(java.lang.String)>
pub fn Html::from_html(source : String) -> Spanned? {
  let args = m_html__from_html.borrow_args(1)
  args.set_string(0, source)
  let value = m_html__from_html.invoke_static_obj(args)
  args.drop_locals()
  m_html__from_html.release_args()
  match value {
    None => None
    Some(obj) => Some(Spanned::from_jobject(obj))
  }
}

///|
let m_html__from_html_image_getter_tag_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html", b"fromHtml", b"(Ljava/lang/String;Landroid/text/Html$ImageGetter;Landroid/text/Html$TagHandler;)Landroid/text/Spanned;",
  true,
)

///|
/// Returns displayable styled text from the provided HTML string with the legacy flags `#FROM_HTML_MODE_LEGACY`.
/// Docs: <https://developer.android.com/reference/android/text/Html#fromHtml(java.lang.String,%20android.text.Html.ImageGetter,%20android.text.Html.TagHandler)>
pub fn[T1 : IsHtml_ImageGetter, T2 : IsHtml_TagHandler] Html::from_html_image_getter_tag_handler(
  source : String,
  image_getter : T1,
  tag_handler : T2,
) -> Spanned? {
  let args = m_html__from_html_image_getter_tag_handler.borrow_args(3)
  args.set_string(0, source)
  let held1 = image_getter.as_html_image_getter().as_jobject()
  args.set_obj(1, held1)
  let held2 = tag_handler.as_html_tag_handler().as_jobject()
  args.set_obj(2, held2)
  let value = m_html__from_html_image_getter_tag_handler.invoke_static_obj(args)
  args.drop_locals()
  m_html__from_html_image_getter_tag_handler.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Spanned::from_jobject(obj))
  }
}

///|
let m_html__from_html_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html", b"fromHtml", b"(Ljava/lang/String;I)Landroid/text/Spanned;",
  true,
)

///|
/// Returns displayable styled text from the provided HTML string.
/// Docs: <https://developer.android.com/reference/android/text/Html#fromHtml(java.lang.String,%20int)>
pub fn Html::from_html_int(source : String, flags : Int32) -> Spanned? {
  let args = m_html__from_html_int.borrow_args(2)
  args.set_string(0, source)
  args.set_i32(1, flags)
  let value = m_html__from_html_int.invoke_static_obj(args)
  args.drop_locals()
  m_html__from_html_int.release_args()
  match value {
    None => None
    Some(obj) => Some(Spanned::from_jobject(obj))
  }
}

///|
let m_html__from_html_int_image_getter_tag_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html", b"fromHtml", b"(Ljava/lang/String;ILandroid/text/Html$ImageGetter;Landroid/text/Html$TagHandler;)Landroid/text/Spanned;",
  true,
)

///|
/// Returns displayable styled text from the provided HTML string.
/// Docs: <https://developer.android.com/reference/android/text/Html#fromHtml(java.lang.String,%20int,%20android.text.Html.ImageGetter,%20android.text.Html.TagHandler)>
pub fn[T2 : IsHtml_ImageGetter, T3 : IsHtml_TagHandler] Html::from_html_int_image_getter_tag_handler(
  source : String,
  flags : Int32,
  image_getter : T2,
  tag_handler : T3,
) -> Spanned? {
  let args = m_html__from_html_int_image_getter_tag_handler.borrow_args(4)
  args.set_string(0, source)
  args.set_i32(1, flags)
  let held2 = image_getter.as_html_image_getter().as_jobject()
  args.set_obj(2, held2)
  let held3 = tag_handler.as_html_tag_handler().as_jobject()
  args.set_obj(3, held3)
  let value = m_html__from_html_int_image_getter_tag_handler.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_html__from_html_int_image_getter_tag_handler.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(Spanned::from_jobject(obj))
  }
}

///|
let m_html__to_html : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html", b"toHtml", b"(Landroid/text/Spanned;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Html#toHtml(android.text.Spanned)>
pub fn[T : IsSpanned] Html::to_html(text : T) -> String? {
  let value = m_html__to_html.invoke_static_string_obj(
    text.as_spanned().as_jobject(),
  )
  value
}

///|
let m_html__to_html_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html", b"toHtml", b"(Landroid/text/Spanned;I)Ljava/lang/String;",
  true,
)

///|
/// Returns an HTML representation of the provided Spanned text.
/// Docs: <https://developer.android.com/reference/android/text/Html#toHtml(android.text.Spanned,%20int)>
pub fn[T : IsSpanned] Html::to_html_int(text : T, option : Int32) -> String? {
  let args = m_html__to_html_int.borrow_args(2)
  let held0 = text.as_spanned().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, option)
  let value = m_html__to_html_int.invoke_static_string(args)
  m_html__to_html_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Html::cast(obj : T) -> Html? {
  @JniRuntime.cast(obj.as_jobject())
}
