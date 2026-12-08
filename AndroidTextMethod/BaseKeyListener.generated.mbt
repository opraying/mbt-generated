///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener>
/// java: android.text.method.BaseKeyListener
pub struct BaseKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseKeyListener with fn from_jobject(obj) {
  BaseKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseKeyListener with fn static_class_name() {
  Some(b"android/text/method/BaseKeyListener")
}

///|
pub impl Eq for BaseKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseKeyListener with Eq::{equal, not_equal}

///|
pub extend BaseKeyListener with Hash::{hash_combine, hash}

///|
pub extend BaseKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseKeyListener {
  fn as_base_key_listener(Self) -> BaseKeyListener
}

///|
pub impl IsBaseKeyListener for BaseKeyListener with fn as_base_key_listener(
  self,
) {
  self
}

///|
pub extend BaseKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for BaseKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend BaseKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for BaseKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend BaseKeyListener with IsMetaKeyKeyListener::{as_meta_key_key_listener}

///|
pub impl @JavaLang.IsObject for BaseKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_base_key_listener__backspace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseKeyListener", b"backspace", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#backspace(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] BaseKeyListener::backspace(
  self : BaseKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_base_key_listener__backspace.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_base_key_listener__backspace.invoke_bool(self.0, args)
  m_base_key_listener__backspace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_base_key_listener__forward_delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseKeyListener", b"forwardDelete", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#forwardDelete(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] BaseKeyListener::forward_delete(
  self : BaseKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_base_key_listener__forward_delete.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_base_key_listener__forward_delete.invoke_bool(self.0, args)
  m_base_key_listener__forward_delete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_base_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseKeyListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#BaseKeyListener()>
pub fn BaseKeyListener::new() -> BaseKeyListener {
  let made = m_base_key_listener__new.invoke_new_0()
  match made {
    Some(obj) => BaseKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_key_listener__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseKeyListener", b"onKeyDown", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] BaseKeyListener::on_key_down(
  self : BaseKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_base_key_listener__on_key_down.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_base_key_listener__on_key_down.invoke_bool(self.0, args)
  m_base_key_listener__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_base_key_listener__on_key_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseKeyListener", b"onKeyOther", b"(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#onKeyOther(android.view.View,%20android.text.Editable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T2 : @AndroidView.IsKeyEvent,
] BaseKeyListener::on_key_other(
  self : BaseKeyListener,
  view : T0,
  content : T1,
  event : T2,
) -> Bool {
  let args = m_base_key_listener__on_key_other.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_key_listener__on_key_other.invoke_bool(self.0, args)
  m_base_key_listener__on_key_other.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseKeyListener::cast(
  obj : T,
) -> BaseKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#onKeyUp(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] BaseKeyListener::on_key_up(
  self : BaseKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_meta_key_key_listener().on_key_up(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] BaseKeyListener::clear_meta_key_state_view_editable_int(
  self : BaseKeyListener,
  view : T0,
  content : T1,
  states : Int32,
) -> Unit {
  self
  .as_meta_key_key_listener()
  .clear_meta_key_state_view_editable_int(view, content, states)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn BaseKeyListener::clear_meta_key_state_long_int(
  self : BaseKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#getInputType()>
pub fn BaseKeyListener::input_type(self : BaseKeyListener) -> Int32 {
  self.as_key_listener().input_type()
}
