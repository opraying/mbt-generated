///|
/// Interface definition for a callback to be invoked when an action is performed on the editor.
/// Docs: <https://developer.android.com/reference/android/widget/TextView.OnEditorActionListener>
/// java: android.widget.TextView$OnEditorActionListener
pub struct TextView_OnEditorActionListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextView_OnEditorActionListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextView_OnEditorActionListener with fn from_jobject(
  obj,
) {
  TextView_OnEditorActionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextView_OnEditorActionListener with fn static_class_name() {
  Some(b"android/widget/TextView$OnEditorActionListener")
}

///|
pub impl Eq for TextView_OnEditorActionListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextView_OnEditorActionListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextView_OnEditorActionListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextView_OnEditorActionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextView_OnEditorActionListener with Eq::{equal, not_equal}

///|
pub extend TextView_OnEditorActionListener with Hash::{hash_combine, hash}

///|
pub extend TextView_OnEditorActionListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TextView_OnEditorActionListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextView_OnEditorActionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextView_OnEditorActionListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextView_OnEditorActionListener {
  fn as_text_view_on_editor_action_listener(Self) -> TextView_OnEditorActionListener
}

///|
pub impl IsTextView_OnEditorActionListener for TextView_OnEditorActionListener with fn as_text_view_on_editor_action_listener(
  self,
) {
  self
}

///|
pub extend TextView_OnEditorActionListener with IsTextView_OnEditorActionListener::{
  as_text_view_on_editor_action_listener,
}

///|
pub impl @JavaLang.IsObject for TextView_OnEditorActionListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextView_OnEditorActionListener with @JavaLang.IsObject::{as_object}

///|
let m_text_view_on_editor_action_listener__on_editor_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView$OnEditorActionListener", b"onEditorAction", b"(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when an action is being performed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView.OnEditorActionListener#onEditorAction(android.widget.TextView,%20int,%20android.view.KeyEvent)>
pub fn[T0 : IsTextView, T2 : @AndroidView.IsKeyEvent] TextView_OnEditorActionListener::on_editor_action(
  self : TextView_OnEditorActionListener,
  v : T0,
  action_id : Int32,
  event : T2,
) -> Bool {
  let args = m_text_view_on_editor_action_listener__on_editor_action.borrow_args(
    3,
  )
  let held0 = v.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action_id)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_text_view_on_editor_action_listener__on_editor_action.invoke_bool(
    self.0,
    args,
  )
  m_text_view_on_editor_action_listener__on_editor_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TextView_OnEditorActionListener::cast(
  obj : T,
) -> TextView_OnEditorActionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.TextView$OnEditorActionListener.onEditorAction`.
pub fn TextView_OnEditorActionListener::implement(
  on_editor_action : (TextView?, Int32, @AndroidView.KeyEvent?) -> Bool raise?,
) -> TextView_OnEditorActionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/TextView$OnEditorActionListener"],
    (__sig, __args) => {
      if __sig ==
        "onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z" &&
        __args.length() >= 3 {
        let __a0 : TextView? = match __args[0] {
          None => None
          Some(obj) => Some(TextView::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 : @AndroidView.KeyEvent? = match __args[2] {
          None => None
          Some(obj) => Some(@AndroidView.KeyEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_editor_action(__a0, __a1, __a2)))
      } else {
        None
      }
    },
  )
  TextView_OnEditorActionListener::from_jobject(__proxy)
}
