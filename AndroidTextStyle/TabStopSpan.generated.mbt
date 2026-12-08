///|
/// Docs: <https://developer.android.com/reference/android/text/style/TabStopSpan>
/// java: android.text.style.TabStopSpan
pub struct TabStopSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabStopSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabStopSpan with fn from_jobject(obj) {
  TabStopSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabStopSpan with fn static_class_name() {
  Some(b"android/text/style/TabStopSpan")
}

///|
pub impl Eq for TabStopSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabStopSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabStopSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabStopSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabStopSpan with Eq::{equal, not_equal}

///|
pub extend TabStopSpan with Hash::{hash_combine, hash}

///|
pub extend TabStopSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for TabStopSpan with fn to_repr(self) {
  @debug.Repr::opaque_("TabStopSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TabStopSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabStopSpan {
  fn as_tab_stop_span(Self) -> TabStopSpan
}

///|
pub impl IsTabStopSpan for TabStopSpan with fn as_tab_stop_span(self) {
  self
}

///|
pub extend TabStopSpan with IsTabStopSpan::{as_tab_stop_span}

///|
pub impl IsParagraphStyle for TabStopSpan with fn as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend TabStopSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for TabStopSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabStopSpan with @JavaLang.IsObject::{as_object}

///|
let m_tab_stop_span__tab_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TabStopSpan", b"getTabStop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TabStopSpan#getTabStop()>
pub fn TabStopSpan::tab_stop(self : TabStopSpan) -> Int32 {
  let value = m_tab_stop_span__tab_stop.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TabStopSpan::cast(obj : T) -> TabStopSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.style.TabStopSpan.getTabStop`.
pub fn TabStopSpan::implement(
  tab_stop : () -> Int32 raise?,
) -> TabStopSpan raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/text/style/TabStopSpan"], (
    __sig,
    _args,
  ) => {
    if __sig == "getTabStop()I" {
      Some(@JniRuntime.box_int(tab_stop()))
    } else {
      None
    }
  })
  TabStopSpan::from_jobject(__proxy)
}
