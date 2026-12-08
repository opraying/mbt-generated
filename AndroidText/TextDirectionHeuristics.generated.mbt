///|
/// Some objects that implement `TextDirectionHeuristic`.
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics>
/// java: android.text.TextDirectionHeuristics
pub struct TextDirectionHeuristics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextDirectionHeuristics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextDirectionHeuristics with fn from_jobject(
  obj,
) {
  TextDirectionHeuristics(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextDirectionHeuristics with fn static_class_name() {
  Some(b"android/text/TextDirectionHeuristics")
}

///|
pub impl Eq for TextDirectionHeuristics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextDirectionHeuristics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextDirectionHeuristics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextDirectionHeuristics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextDirectionHeuristics with Eq::{equal, not_equal}

///|
pub extend TextDirectionHeuristics with Hash::{hash_combine, hash}

///|
pub extend TextDirectionHeuristics with Show::{output, to_string}

///|
pub impl @debug.Debug for TextDirectionHeuristics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextDirectionHeuristics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextDirectionHeuristics with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextDirectionHeuristics {
  fn as_text_direction_heuristics(Self) -> TextDirectionHeuristics
}

///|
pub impl IsTextDirectionHeuristics for TextDirectionHeuristics with fn as_text_direction_heuristics(
  self,
) {
  self
}

///|
pub extend TextDirectionHeuristics with IsTextDirectionHeuristics::{
  as_text_direction_heuristics,
}

///|
pub impl @JavaLang.IsObject for TextDirectionHeuristics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextDirectionHeuristics with @JavaLang.IsObject::{as_object}

///|
let f_text_direction_heuristics__anyrtl_ltr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextDirectionHeuristics", b"ANYRTL_LTR", b"Landroid/text/TextDirectionHeuristic;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics#ANYRTL_LTR>
pub fn TextDirectionHeuristics::get_anyrtl_ltr() -> TextDirectionHeuristic? {
  match f_text_direction_heuristics__anyrtl_ltr.get_static_obj() {
    None => None
    Some(obj) => Some(TextDirectionHeuristic::from_jobject(obj))
  }
}

///|
let f_text_direction_heuristics__firststrong_ltr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextDirectionHeuristics", b"FIRSTSTRONG_LTR", b"Landroid/text/TextDirectionHeuristic;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics#FIRSTSTRONG_LTR>
pub fn TextDirectionHeuristics::get_firststrong_ltr() -> TextDirectionHeuristic? {
  match f_text_direction_heuristics__firststrong_ltr.get_static_obj() {
    None => None
    Some(obj) => Some(TextDirectionHeuristic::from_jobject(obj))
  }
}

///|
let f_text_direction_heuristics__firststrong_rtl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextDirectionHeuristics", b"FIRSTSTRONG_RTL", b"Landroid/text/TextDirectionHeuristic;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics#FIRSTSTRONG_RTL>
pub fn TextDirectionHeuristics::get_firststrong_rtl() -> TextDirectionHeuristic? {
  match f_text_direction_heuristics__firststrong_rtl.get_static_obj() {
    None => None
    Some(obj) => Some(TextDirectionHeuristic::from_jobject(obj))
  }
}

///|
let f_text_direction_heuristics__locale : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextDirectionHeuristics", b"LOCALE", b"Landroid/text/TextDirectionHeuristic;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics#LOCALE>
pub fn TextDirectionHeuristics::get_locale() -> TextDirectionHeuristic? {
  match f_text_direction_heuristics__locale.get_static_obj() {
    None => None
    Some(obj) => Some(TextDirectionHeuristic::from_jobject(obj))
  }
}

///|
let f_text_direction_heuristics__ltr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextDirectionHeuristics", b"LTR", b"Landroid/text/TextDirectionHeuristic;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics#LTR>
pub fn TextDirectionHeuristics::get_ltr() -> TextDirectionHeuristic? {
  match f_text_direction_heuristics__ltr.get_static_obj() {
    None => None
    Some(obj) => Some(TextDirectionHeuristic::from_jobject(obj))
  }
}

///|
let f_text_direction_heuristics__rtl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextDirectionHeuristics", b"RTL", b"Landroid/text/TextDirectionHeuristic;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics#RTL>
pub fn TextDirectionHeuristics::get_rtl() -> TextDirectionHeuristic? {
  match f_text_direction_heuristics__rtl.get_static_obj() {
    None => None
    Some(obj) => Some(TextDirectionHeuristic::from_jobject(obj))
  }
}

///|
let m_text_direction_heuristics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextDirectionHeuristics", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristics#TextDirectionHeuristics()>
pub fn TextDirectionHeuristics::new() -> TextDirectionHeuristics {
  let made = m_text_direction_heuristics__new.invoke_new_0()
  match made {
    Some(obj) => TextDirectionHeuristics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextDirectionHeuristics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextDirectionHeuristics::cast(
  obj : T,
) -> TextDirectionHeuristics? {
  @JniRuntime.cast(obj.as_jobject())
}
