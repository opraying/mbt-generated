///|
/// Docs: <https://developer.android.com/reference/android/text/style/TabStopSpan.Standard>
/// java: android.text.style.TabStopSpan$Standard
pub struct TabStopSpan_Standard(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabStopSpan_Standard with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabStopSpan_Standard with fn from_jobject(
  obj,
) {
  TabStopSpan_Standard(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabStopSpan_Standard with fn static_class_name() {
  Some(b"android/text/style/TabStopSpan$Standard")
}

///|
pub impl Eq for TabStopSpan_Standard with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabStopSpan_Standard with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabStopSpan_Standard with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabStopSpan_Standard with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabStopSpan_Standard with Eq::{equal, not_equal}

///|
pub extend TabStopSpan_Standard with Hash::{hash_combine, hash}

///|
pub extend TabStopSpan_Standard with Show::{output, to_string}

///|
pub impl @debug.Debug for TabStopSpan_Standard with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabStopSpan_Standard",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabStopSpan_Standard with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabStopSpan_Standard {
  fn as_tab_stop_span_standard(Self) -> TabStopSpan_Standard
}

///|
pub impl IsTabStopSpan_Standard for TabStopSpan_Standard with fn as_tab_stop_span_standard(
  self,
) {
  self
}

///|
pub extend TabStopSpan_Standard with IsTabStopSpan_Standard::{
  as_tab_stop_span_standard,
}

///|
pub impl IsParagraphStyle for TabStopSpan_Standard with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend TabStopSpan_Standard with IsParagraphStyle::{as_paragraph_style}

///|
pub impl IsTabStopSpan for TabStopSpan_Standard with fn as_tab_stop_span(self) {
  TabStopSpan::from_jobject(self.0)
}

///|
pub extend TabStopSpan_Standard with IsTabStopSpan::{as_tab_stop_span}

///|
pub impl @JavaLang.IsObject for TabStopSpan_Standard with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabStopSpan_Standard with @JavaLang.IsObject::{as_object}

///|
let m_tab_stop_span_standard__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TabStopSpan$Standard", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TabStopSpan.Standard#Standard(int)>
pub fn TabStopSpan_Standard::new(offset : Int32) -> TabStopSpan_Standard {
  let made = m_tab_stop_span_standard__new.invoke_new_i32(offset)
  match made {
    Some(obj) => TabStopSpan_Standard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TabStopSpan_Standard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tab_stop_span_standard__tab_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TabStopSpan$Standard", b"getTabStop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TabStopSpan.Standard#getTabStop()>
pub fn TabStopSpan_Standard::tab_stop(self : TabStopSpan_Standard) -> Int32 {
  let value = m_tab_stop_span_standard__tab_stop.invoke_i32_0(self.0)
  value
}

///|
let m_tab_stop_span_standard__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TabStopSpan$Standard", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TabStopSpan.Standard#toString()>
pub fn TabStopSpan_Standard::to_string_(self : TabStopSpan_Standard) -> String? {
  let value = m_tab_stop_span_standard__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TabStopSpan_Standard::cast(
  obj : T,
) -> TabStopSpan_Standard? {
  @JniRuntime.cast(obj.as_jobject())
}
