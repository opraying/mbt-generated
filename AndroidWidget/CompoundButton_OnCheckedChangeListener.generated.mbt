///|
/// Interface definition for a callback to be invoked when the checked state of a compound button changed.
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton.OnCheckedChangeListener>
/// java: android.widget.CompoundButton$OnCheckedChangeListener
pub struct CompoundButton_OnCheckedChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CompoundButton_OnCheckedChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CompoundButton_OnCheckedChangeListener with fn from_jobject(
  obj,
) {
  CompoundButton_OnCheckedChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for CompoundButton_OnCheckedChangeListener with fn static_class_name() {
  Some(b"android/widget/CompoundButton$OnCheckedChangeListener")
}

///|
pub impl Eq for CompoundButton_OnCheckedChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CompoundButton_OnCheckedChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CompoundButton_OnCheckedChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CompoundButton_OnCheckedChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CompoundButton_OnCheckedChangeListener with Eq::{equal, not_equal}

///|
pub extend CompoundButton_OnCheckedChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CompoundButton_OnCheckedChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for CompoundButton_OnCheckedChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CompoundButton_OnCheckedChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CompoundButton_OnCheckedChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompoundButton_OnCheckedChangeListener {
  fn as_compound_button_on_checked_change_listener(Self) -> CompoundButton_OnCheckedChangeListener
}

///|
pub impl IsCompoundButton_OnCheckedChangeListener for CompoundButton_OnCheckedChangeListener with fn as_compound_button_on_checked_change_listener(
  self,
) {
  self
}

///|
pub extend CompoundButton_OnCheckedChangeListener with IsCompoundButton_OnCheckedChangeListener::{
  as_compound_button_on_checked_change_listener,
}

///|
pub impl @JavaLang.IsObject for CompoundButton_OnCheckedChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CompoundButton_OnCheckedChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_compound_button_on_checked_change_listener__on_checked_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CompoundButton$OnCheckedChangeListener", b"onCheckedChanged",
  b"(Landroid/widget/CompoundButton;Z)V", false,
)

///|
/// Called when the checked state of a compound button has changed.
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton.OnCheckedChangeListener#onCheckedChanged(android.widget.CompoundButton,%20boolean)>
pub fn[T : IsCompoundButton] CompoundButton_OnCheckedChangeListener::on_checked_changed(
  self : CompoundButton_OnCheckedChangeListener,
  button_view : T,
  is_checked : Bool,
) -> Unit {
  let args = m_compound_button_on_checked_change_listener__on_checked_changed.borrow_args(
    2,
  )
  let held0 = button_view.as_compound_button().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_checked)
  m_compound_button_on_checked_change_listener__on_checked_changed.invoke_void(
    self.0,
    args,
  )
  m_compound_button_on_checked_change_listener__on_checked_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CompoundButton_OnCheckedChangeListener::cast(
  obj : T,
) -> CompoundButton_OnCheckedChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.CompoundButton$OnCheckedChangeListener.onCheckedChanged`.
pub fn CompoundButton_OnCheckedChangeListener::implement(
  on_checked_changed : (CompoundButton?, Bool) -> Unit raise?,
) -> CompoundButton_OnCheckedChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/CompoundButton$OnCheckedChangeListener"],
    (__sig, __args) => {
      if __sig == "onCheckedChanged(Landroid/widget/CompoundButton;Z)V" &&
        __args.length() >= 2 {
        let __a0 : CompoundButton? = match __args[0] {
          None => None
          Some(obj) => Some(CompoundButton::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_bool(__args[1])
        on_checked_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  CompoundButton_OnCheckedChangeListener::from_jobject(__proxy)
}
