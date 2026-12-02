/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod>
/// java: android.text.method.PasswordTransformationMethod
pub struct PasswordTransformationMethod(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PasswordTransformationMethod with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PasswordTransformationMethod with from_jobject(obj) {
  PasswordTransformationMethod(obj)
}

pub impl @JniRuntime.JavaObject for PasswordTransformationMethod with static_class_name() {
  Some(b"android/text/method/PasswordTransformationMethod")
}

pub impl Eq for PasswordTransformationMethod with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PasswordTransformationMethod with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PasswordTransformationMethod with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PasswordTransformationMethod with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PasswordTransformationMethod with Eq::{equal, not_equal}

pub extend PasswordTransformationMethod with Hash::{hash_combine, hash}

pub extend PasswordTransformationMethod with Show::{output, to_string}

pub impl @debug.Debug for PasswordTransformationMethod with to_repr(self) {
  @debug.Repr::opaque_("PasswordTransformationMethod", @debug.Repr::literal(self.0.to_string()))
}

pub extend PasswordTransformationMethod with @debug.Debug::{to_repr}

pub(open) trait IsPasswordTransformationMethod {
  as_password_transformation_method(Self) -> PasswordTransformationMethod
}

pub impl IsPasswordTransformationMethod for PasswordTransformationMethod with as_password_transformation_method(self) {
  self
}

pub extend PasswordTransformationMethod with IsPasswordTransformationMethod::{as_password_transformation_method}

pub impl @AndroidText.IsNoCopySpan for PasswordTransformationMethod with as_no_copy_span(self) {
  @AndroidText.NoCopySpan::from_jobject(self.0)
}

pub extend PasswordTransformationMethod with @AndroidText.IsNoCopySpan::{as_no_copy_span}

pub impl @AndroidText.IsTextWatcher for PasswordTransformationMethod with as_text_watcher(self) {
  @AndroidText.TextWatcher::from_jobject(self.0)
}

pub extend PasswordTransformationMethod with @AndroidText.IsTextWatcher::{as_text_watcher}

pub impl IsTransformationMethod for PasswordTransformationMethod with as_transformation_method(self) {
  TransformationMethod::from_jobject(self.0)
}

pub extend PasswordTransformationMethod with IsTransformationMethod::{as_transformation_method}

pub impl @JavaLang.IsObject for PasswordTransformationMethod with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PasswordTransformationMethod with @JavaLang.IsObject::{as_object}

let m_password_transformation_method__after_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/PasswordTransformationMethod", b"afterTextChanged", b"(Landroid/text/Editable;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod#afterTextChanged(android.text.Editable)>
pub fn[T : @AndroidText.IsEditable] PasswordTransformationMethod::after_text_changed(self : PasswordTransformationMethod, s : T) -> Unit {
  m_password_transformation_method__after_text_changed.invoke_void_obj(self.0, s.as_editable().as_jobject())
}

let m_password_transformation_method__before_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/PasswordTransformationMethod", b"beforeTextChanged", b"(Ljava/lang/CharSequence;III)V", false)
/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod#beforeTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] PasswordTransformationMethod::before_text_changed(self : PasswordTransformationMethod, s : T, start : Int, count : Int, after : Int) -> Unit {
  let args = m_password_transformation_method__before_text_changed.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  args.set_i32(3, after)
  m_password_transformation_method__before_text_changed.invoke_void(self.0, args)
  m_password_transformation_method__before_text_changed.release_args()
  @JniRuntime.keepalive(held0)
}

let m_password_transformation_method__get_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/PasswordTransformationMethod", b"getTransformation", b"(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;", false)
/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod#getTransformation(java.lang.CharSequence,%20android.view.View)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidView.IsView] PasswordTransformationMethod::get_transformation(self : PasswordTransformationMethod, source : T0, view : T1) -> @JavaLang.CharSequence? {
  let args = m_password_transformation_method__get_transformation.borrow_args(2)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_password_transformation_method__get_transformation.invoke_obj(self.0, args)
  m_password_transformation_method__get_transformation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

let m_password_transformation_method__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/PasswordTransformationMethod", b"getInstance", b"()Landroid/text/method/PasswordTransformationMethod;", true)
/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod#getInstance()>
pub fn PasswordTransformationMethod::instance() -> PasswordTransformationMethod? {
  let value = m_password_transformation_method__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(PasswordTransformationMethod::from_jobject(obj))
  }
}

let m_password_transformation_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/PasswordTransformationMethod", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod#PasswordTransformationMethod()>
pub fn PasswordTransformationMethod::new() -> PasswordTransformationMethod {
  let made = m_password_transformation_method__new.invoke_new_0()
  match made {
    Some(obj) => PasswordTransformationMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PasswordTransformationMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_password_transformation_method__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/PasswordTransformationMethod", b"onFocusChanged", b"(Landroid/view/View;Ljava/lang/CharSequence;ZILandroid/graphics/Rect;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod#onFocusChanged(android.view.View,%20java.lang.CharSequence,%20boolean,%20int,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.ToCharSequence, T4 : @AndroidGraphics.IsRect] PasswordTransformationMethod::on_focus_changed(self : PasswordTransformationMethod, view : T0, source_text : T1, focused : Bool, direction : Int, previously_focused_rect : T4) -> Unit {
  let args = m_password_transformation_method__on_focus_changed.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = source_text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_bool(2, focused)
  args.set_i32(3, direction)
  let held4 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(4, held4)
  m_password_transformation_method__on_focus_changed.invoke_void(self.0, args)
  m_password_transformation_method__on_focus_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

let m_password_transformation_method__on_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/PasswordTransformationMethod", b"onTextChanged", b"(Ljava/lang/CharSequence;III)V", false)
/// Docs: <https://developer.android.com/reference/android/text/method/PasswordTransformationMethod#onTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] PasswordTransformationMethod::on_text_changed(self : PasswordTransformationMethod, s : T, start : Int, before : Int, count : Int) -> Unit {
  let args = m_password_transformation_method__on_text_changed.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, before)
  args.set_i32(3, count)
  m_password_transformation_method__on_text_changed.invoke_void(self.0, args)
  m_password_transformation_method__on_text_changed.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] PasswordTransformationMethod::cast(obj : T) -> PasswordTransformationMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

