///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener>
/// java: android.text.method.DateKeyListener
pub struct DateKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateKeyListener with fn from_jobject(obj) {
  DateKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateKeyListener with fn static_class_name() {
  Some(b"android/text/method/DateKeyListener")
}

///|
pub impl Eq for DateKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateKeyListener with Eq::{equal, not_equal}

///|
pub extend DateKeyListener with Hash::{hash_combine, hash}

///|
pub extend DateKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DateKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateKeyListener {
  fn as_date_key_listener(Self) -> DateKeyListener
}

///|
pub impl IsDateKeyListener for DateKeyListener with fn as_date_key_listener(
  self,
) {
  self
}

///|
pub extend DateKeyListener with IsDateKeyListener::{as_date_key_listener}

///|
pub impl @AndroidText.IsInputFilter for DateKeyListener with fn as_input_filter(
  self,
) {
  @AndroidText.InputFilter::from_jobject(self.0)
}

///|
pub extend DateKeyListener with @AndroidText.IsInputFilter::{as_input_filter}

///|
pub impl IsBaseKeyListener for DateKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend DateKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for DateKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend DateKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for DateKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend DateKeyListener with IsMetaKeyKeyListener::{as_meta_key_key_listener}

///|
pub impl IsNumberKeyListener for DateKeyListener with fn as_number_key_listener(
  self,
) {
  NumberKeyListener::from_jobject(self.0)
}

///|
pub extend DateKeyListener with IsNumberKeyListener::{as_number_key_listener}

///|
pub impl @JavaLang.IsObject for DateKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateKeyListener with @JavaLang.IsObject::{as_object}

///|
let f_date_key_listener__characters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/method/DateKeyListener", b"CHARACTERS", b"[C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener#CHARACTERS>
pub fn DateKeyListener::get_characters() -> @JniRuntime.JCharArray? {
  match f_date_key_listener__characters.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_date_key_listener__accepted_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DateKeyListener", b"getAcceptedChars", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener#getAcceptedChars()>
pub fn DateKeyListener::accepted_chars(
  self : DateKeyListener,
) -> @JniRuntime.JCharArray {
  let value = m_date_key_listener__accepted_chars.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JCharArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JCharArray::from_jobject(obj)
  }
}

///|
let m_date_key_listener__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DateKeyListener", b"getInstance", b"(Ljava/util/Locale;)Landroid/text/method/DateKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateKeyListener::get_instance(
  locale : T?,
) -> DateKeyListener {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let value = m_date_key_listener__get_instance.invoke_static_obj_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DateKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateKeyListener::from_jobject(obj)
  }
}

///|
let m_date_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DateKeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener#getInputType()>
pub fn DateKeyListener::input_type(self : DateKeyListener) -> Int32 {
  let value = m_date_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_date_key_listener__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DateKeyListener", b"getInstance", b"()Landroid/text/method/DateKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener#getInstance()>
pub fn DateKeyListener::instance() -> DateKeyListener {
  let value = m_date_key_listener__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DateKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateKeyListener::from_jobject(obj)
  }
}

///|
let m_date_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DateKeyListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener#DateKeyListener()>
pub fn DateKeyListener::new() -> DateKeyListener {
  let made = m_date_key_listener__new.invoke_new_0()
  match made {
    Some(obj) => DateKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_key_listener__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DateKeyListener", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DateKeyListener#DateKeyListener(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateKeyListener::new_locale(
  locale : T?,
) -> DateKeyListener {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let made = m_date_key_listener__new_locale.invoke_new_obj(held0)
  match made {
    Some(obj) => DateKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DateKeyListener::cast(
  obj : T,
) -> DateKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#lookup(android.view.KeyEvent,%20android.text.Spannable)>
pub fn[T0 : @AndroidView.IsKeyEvent, T1 : @AndroidText.IsSpannable] DateKeyListener::lookup(
  self : DateKeyListener,
  event : T0,
  content : T1,
) -> Int32 {
  self.as_number_key_listener().lookup(event, content)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : @AndroidText.IsSpanned] DateKeyListener::filter(
  self : DateKeyListener,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  self.as_number_key_listener().filter(source, start, end, dest, dstart, dend)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] DateKeyListener::on_key_down(
  self : DateKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_number_key_listener().on_key_down(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#backspace(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] DateKeyListener::backspace(
  self : DateKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_base_key_listener().backspace(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#forwardDelete(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] DateKeyListener::forward_delete(
  self : DateKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_base_key_listener().forward_delete(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#onKeyOther(android.view.View,%20android.text.Editable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T2 : @AndroidView.IsKeyEvent,
] DateKeyListener::on_key_other(
  self : DateKeyListener,
  view : T0,
  content : T1,
  event : T2,
) -> Bool {
  self.as_base_key_listener().on_key_other(view, content, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#onKeyUp(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] DateKeyListener::on_key_up(
  self : DateKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_key_listener().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] DateKeyListener::clear_meta_key_state(
  self : DateKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn DateKeyListener::clear_meta_key_state_long_int(
  self : DateKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
