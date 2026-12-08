///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener>
/// java: android.text.method.TimeKeyListener
pub struct TimeKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeKeyListener with fn from_jobject(obj) {
  TimeKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeKeyListener with fn static_class_name() {
  Some(b"android/text/method/TimeKeyListener")
}

///|
pub impl Eq for TimeKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeKeyListener with Eq::{equal, not_equal}

///|
pub extend TimeKeyListener with Hash::{hash_combine, hash}

///|
pub extend TimeKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeKeyListener {
  fn as_time_key_listener(Self) -> TimeKeyListener
}

///|
pub impl IsTimeKeyListener for TimeKeyListener with fn as_time_key_listener(
  self,
) {
  self
}

///|
pub extend TimeKeyListener with IsTimeKeyListener::{as_time_key_listener}

///|
pub impl @AndroidText.IsInputFilter for TimeKeyListener with fn as_input_filter(
  self,
) {
  @AndroidText.InputFilter::from_jobject(self.0)
}

///|
pub extend TimeKeyListener with @AndroidText.IsInputFilter::{as_input_filter}

///|
pub impl IsBaseKeyListener for TimeKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend TimeKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for TimeKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend TimeKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for TimeKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend TimeKeyListener with IsMetaKeyKeyListener::{as_meta_key_key_listener}

///|
pub impl IsNumberKeyListener for TimeKeyListener with fn as_number_key_listener(
  self,
) {
  NumberKeyListener::from_jobject(self.0)
}

///|
pub extend TimeKeyListener with IsNumberKeyListener::{as_number_key_listener}

///|
pub impl @JavaLang.IsObject for TimeKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeKeyListener with @JavaLang.IsObject::{as_object}

///|
let f_time_key_listener__characters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/method/TimeKeyListener", b"CHARACTERS", b"[C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener#CHARACTERS>
pub fn TimeKeyListener::get_characters() -> @JniRuntime.JCharArray? {
  match f_time_key_listener__characters.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_time_key_listener__accepted_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TimeKeyListener", b"getAcceptedChars", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener#getAcceptedChars()>
pub fn TimeKeyListener::accepted_chars(
  self : TimeKeyListener,
) -> @JniRuntime.JCharArray {
  let value = m_time_key_listener__accepted_chars.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JCharArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JCharArray::from_jobject(obj)
  }
}

///|
let m_time_key_listener__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TimeKeyListener", b"getInstance", b"(Ljava/util/Locale;)Landroid/text/method/TimeKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TimeKeyListener::get_instance(
  locale : T?,
) -> TimeKeyListener {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let value = m_time_key_listener__get_instance.invoke_static_obj_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeKeyListener::from_jobject(obj)
  }
}

///|
let m_time_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TimeKeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener#getInputType()>
pub fn TimeKeyListener::input_type(self : TimeKeyListener) -> Int32 {
  let value = m_time_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_time_key_listener__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TimeKeyListener", b"getInstance", b"()Landroid/text/method/TimeKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener#getInstance()>
pub fn TimeKeyListener::instance() -> TimeKeyListener {
  let value = m_time_key_listener__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeKeyListener::from_jobject(obj)
  }
}

///|
let m_time_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TimeKeyListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener#TimeKeyListener()>
pub fn TimeKeyListener::new() -> TimeKeyListener {
  let made = m_time_key_listener__new.invoke_new_0()
  match made {
    Some(obj) => TimeKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_key_listener__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TimeKeyListener", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TimeKeyListener#TimeKeyListener(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TimeKeyListener::new_locale(
  locale : T?,
) -> TimeKeyListener {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let made = m_time_key_listener__new_locale.invoke_new_obj(held0)
  match made {
    Some(obj) => TimeKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeKeyListener::cast(
  obj : T,
) -> TimeKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#lookup(android.view.KeyEvent,%20android.text.Spannable)>
pub fn[T0 : @AndroidView.IsKeyEvent, T1 : @AndroidText.IsSpannable] TimeKeyListener::lookup(
  self : TimeKeyListener,
  event : T0,
  content : T1,
) -> Int32 {
  self.as_number_key_listener().lookup(event, content)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : @AndroidText.IsSpanned] TimeKeyListener::filter(
  self : TimeKeyListener,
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
] TimeKeyListener::on_key_down(
  self : TimeKeyListener,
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
] TimeKeyListener::backspace(
  self : TimeKeyListener,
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
] TimeKeyListener::forward_delete(
  self : TimeKeyListener,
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
] TimeKeyListener::on_key_other(
  self : TimeKeyListener,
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
] TimeKeyListener::on_key_up(
  self : TimeKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_key_listener().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] TimeKeyListener::clear_meta_key_state(
  self : TimeKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn TimeKeyListener::clear_meta_key_state_long_int(
  self : TimeKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
