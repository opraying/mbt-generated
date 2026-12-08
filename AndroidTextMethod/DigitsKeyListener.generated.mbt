///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener>
/// java: android.text.method.DigitsKeyListener
pub struct DigitsKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DigitsKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DigitsKeyListener with fn from_jobject(obj) {
  DigitsKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DigitsKeyListener with fn static_class_name() {
  Some(b"android/text/method/DigitsKeyListener")
}

///|
pub impl Eq for DigitsKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DigitsKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DigitsKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DigitsKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DigitsKeyListener with Eq::{equal, not_equal}

///|
pub extend DigitsKeyListener with Hash::{hash_combine, hash}

///|
pub extend DigitsKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DigitsKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DigitsKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DigitsKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDigitsKeyListener {
  fn as_digits_key_listener(Self) -> DigitsKeyListener
}

///|
pub impl IsDigitsKeyListener for DigitsKeyListener with fn as_digits_key_listener(
  self,
) {
  self
}

///|
pub extend DigitsKeyListener with IsDigitsKeyListener::{as_digits_key_listener}

///|
pub impl @AndroidText.IsInputFilter for DigitsKeyListener with fn as_input_filter(
  self,
) {
  @AndroidText.InputFilter::from_jobject(self.0)
}

///|
pub extend DigitsKeyListener with @AndroidText.IsInputFilter::{as_input_filter}

///|
pub impl IsBaseKeyListener for DigitsKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend DigitsKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for DigitsKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend DigitsKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for DigitsKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend DigitsKeyListener with IsMetaKeyKeyListener::{
  as_meta_key_key_listener,
}

///|
pub impl IsNumberKeyListener for DigitsKeyListener with fn as_number_key_listener(
  self,
) {
  NumberKeyListener::from_jobject(self.0)
}

///|
pub extend DigitsKeyListener with IsNumberKeyListener::{as_number_key_listener}

///|
pub impl @JavaLang.IsObject for DigitsKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DigitsKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_digits_key_listener__accepted_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"getAcceptedChars", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#getAcceptedChars()>
pub fn DigitsKeyListener::accepted_chars(
  self : DigitsKeyListener,
) -> @JniRuntime.JCharArray? {
  let value = m_digits_key_listener__accepted_chars.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_digits_key_listener__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"filter", b"(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : @AndroidText.IsSpanned] DigitsKeyListener::filter(
  self : DigitsKeyListener,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_digits_key_listener__filter.borrow_args(6)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = dest.as_spanned().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, dstart)
  args.set_i32(5, dend)
  let value = m_digits_key_listener__filter.invoke_obj(self.0, args)
  m_digits_key_listener__filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_digits_key_listener__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"getInstance", b"(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#getInstance(java.lang.String)>
pub fn DigitsKeyListener::get_instance(accepted : String) -> DigitsKeyListener {
  let args = m_digits_key_listener__get_instance.borrow_args(1)
  args.set_string(0, accepted)
  let value = m_digits_key_listener__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_digits_key_listener__get_instance.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DigitsKeyListener::from_jobject(obj)
  }
}

///|
let m_digits_key_listener__get_instance_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"getInstance", b"(ZZ)Landroid/text/method/DigitsKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#getInstance(boolean,%20boolean)>
pub fn DigitsKeyListener::get_instance_bool_bool(
  sign : Bool,
  decimal : Bool,
) -> DigitsKeyListener {
  let args = m_digits_key_listener__get_instance_bool_bool.borrow_args(2)
  args.set_bool(0, sign)
  args.set_bool(1, decimal)
  let value = m_digits_key_listener__get_instance_bool_bool.invoke_static_obj(
    args,
  )
  m_digits_key_listener__get_instance_bool_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DigitsKeyListener::from_jobject(obj)
  }
}

///|
let m_digits_key_listener__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"getInstance", b"(Ljava/util/Locale;)Landroid/text/method/DigitsKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DigitsKeyListener::get_instance_locale(
  locale : T?,
) -> DigitsKeyListener {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let value = m_digits_key_listener__get_instance_locale.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DigitsKeyListener::from_jobject(obj)
  }
}

///|
let m_digits_key_listener__get_instance_locale_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"getInstance", b"(Ljava/util/Locale;ZZ)Landroid/text/method/DigitsKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#getInstance(java.util.Locale,%20boolean,%20boolean)>
pub fn[T : @JavaUtil.IsLocale] DigitsKeyListener::get_instance_locale_bool_bool(
  locale : T?,
  sign : Bool,
  decimal : Bool,
) -> DigitsKeyListener {
  let args = m_digits_key_listener__get_instance_locale_bool_bool.borrow_args(3)
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, sign)
  args.set_bool(2, decimal)
  let value = m_digits_key_listener__get_instance_locale_bool_bool.invoke_static_obj(
    args,
  )
  m_digits_key_listener__get_instance_locale_bool_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DigitsKeyListener::from_jobject(obj)
  }
}

///|
let m_digits_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#getInputType()>
pub fn DigitsKeyListener::input_type(self : DigitsKeyListener) -> Int32 {
  let value = m_digits_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_digits_key_listener__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"getInstance", b"()Landroid/text/method/DigitsKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#getInstance()>
pub fn DigitsKeyListener::instance() -> DigitsKeyListener {
  let value = m_digits_key_listener__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DigitsKeyListener::from_jobject(obj)
  }
}

///|
let m_digits_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#DigitsKeyListener()>
pub fn DigitsKeyListener::new() -> DigitsKeyListener {
  let made = m_digits_key_listener__new.invoke_new_0()
  match made {
    Some(obj) => DigitsKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digits_key_listener__new_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"<init>", b"(ZZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#DigitsKeyListener(boolean,%20boolean)>
pub fn DigitsKeyListener::new_bool_bool(
  sign : Bool,
  decimal : Bool,
) -> DigitsKeyListener {
  let args = m_digits_key_listener__new_bool_bool.borrow_args(2)
  args.set_bool(0, sign)
  args.set_bool(1, decimal)
  let made = m_digits_key_listener__new_bool_bool.invoke_new(args)
  m_digits_key_listener__new_bool_bool.release_args()
  match made {
    Some(obj) => DigitsKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digits_key_listener__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"<init>", b"(Ljava/util/Locale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#DigitsKeyListener(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DigitsKeyListener::new_locale(
  locale : T?,
) -> DigitsKeyListener {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let made = m_digits_key_listener__new_locale.invoke_new_obj(held0)
  match made {
    Some(obj) => DigitsKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digits_key_listener__new_locale_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DigitsKeyListener", b"<init>", b"(Ljava/util/Locale;ZZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DigitsKeyListener#DigitsKeyListener(java.util.Locale,%20boolean,%20boolean)>
pub fn[T : @JavaUtil.IsLocale] DigitsKeyListener::new_locale_bool_bool(
  locale : T?,
  sign : Bool,
  decimal : Bool,
) -> DigitsKeyListener {
  let args = m_digits_key_listener__new_locale_bool_bool.borrow_args(3)
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, sign)
  args.set_bool(2, decimal)
  let made = m_digits_key_listener__new_locale_bool_bool.invoke_new(args)
  m_digits_key_listener__new_locale_bool_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DigitsKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigitsKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DigitsKeyListener::cast(
  obj : T,
) -> DigitsKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#lookup(android.view.KeyEvent,%20android.text.Spannable)>
pub fn[T0 : @AndroidView.IsKeyEvent, T1 : @AndroidText.IsSpannable] DigitsKeyListener::lookup(
  self : DigitsKeyListener,
  event : T0,
  content : T1,
) -> Int32 {
  self.as_number_key_listener().lookup(event, content)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] DigitsKeyListener::on_key_down(
  self : DigitsKeyListener,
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
] DigitsKeyListener::backspace(
  self : DigitsKeyListener,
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
] DigitsKeyListener::forward_delete(
  self : DigitsKeyListener,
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
] DigitsKeyListener::on_key_other(
  self : DigitsKeyListener,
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
] DigitsKeyListener::on_key_up(
  self : DigitsKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_key_listener().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] DigitsKeyListener::clear_meta_key_state(
  self : DigitsKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn DigitsKeyListener::clear_meta_key_state_long_int(
  self : DigitsKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
