///|
/// Interface definition for a callback to be invoked when the checked radio button changed in this group.
/// Docs: <https://developer.android.com/reference/android/widget/RadioGroup.OnCheckedChangeListener>
/// java: android.widget.RadioGroup$OnCheckedChangeListener
pub struct RadioGroup_OnCheckedChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RadioGroup_OnCheckedChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RadioGroup_OnCheckedChangeListener with fn from_jobject(
  obj,
) {
  RadioGroup_OnCheckedChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RadioGroup_OnCheckedChangeListener with fn static_class_name() {
  Some(b"android/widget/RadioGroup$OnCheckedChangeListener")
}

///|
pub impl Eq for RadioGroup_OnCheckedChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RadioGroup_OnCheckedChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RadioGroup_OnCheckedChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RadioGroup_OnCheckedChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RadioGroup_OnCheckedChangeListener with Eq::{equal, not_equal}

///|
pub extend RadioGroup_OnCheckedChangeListener with Hash::{hash_combine, hash}

///|
pub extend RadioGroup_OnCheckedChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RadioGroup_OnCheckedChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RadioGroup_OnCheckedChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RadioGroup_OnCheckedChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRadioGroup_OnCheckedChangeListener {
  fn as_radio_group_on_checked_change_listener(Self) -> RadioGroup_OnCheckedChangeListener
}

///|
pub impl IsRadioGroup_OnCheckedChangeListener for RadioGroup_OnCheckedChangeListener with fn as_radio_group_on_checked_change_listener(
  self,
) {
  self
}

///|
pub extend RadioGroup_OnCheckedChangeListener with IsRadioGroup_OnCheckedChangeListener::{
  as_radio_group_on_checked_change_listener,
}

///|
pub impl @JavaLang.IsObject for RadioGroup_OnCheckedChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RadioGroup_OnCheckedChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_radio_group_on_checked_change_listener__on_checked_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RadioGroup$OnCheckedChangeListener", b"onCheckedChanged", b"(Landroid/widget/RadioGroup;I)V",
  false,
)

///|
/// Called when the checked radio button has changed.
/// Docs: <https://developer.android.com/reference/android/widget/RadioGroup.OnCheckedChangeListener#onCheckedChanged(android.widget.RadioGroup,%20int)>
pub fn[T : IsRadioGroup] RadioGroup_OnCheckedChangeListener::on_checked_changed(
  self : RadioGroup_OnCheckedChangeListener,
  group : T,
  checked_id : Int32,
) -> Unit {
  m_radio_group_on_checked_change_listener__on_checked_changed.invoke_void_obj_i32(
    self.0,
    group.as_radio_group().as_jobject(),
    checked_id,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RadioGroup_OnCheckedChangeListener::cast(
  obj : T,
) -> RadioGroup_OnCheckedChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.RadioGroup$OnCheckedChangeListener.onCheckedChanged`.
pub fn RadioGroup_OnCheckedChangeListener::implement(
  on_checked_changed : (RadioGroup?, Int32) -> Unit raise?,
) -> RadioGroup_OnCheckedChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/RadioGroup$OnCheckedChangeListener"],
    (__sig, __args) => {
      if __sig == "onCheckedChanged(Landroid/widget/RadioGroup;I)V" &&
        __args.length() >= 2 {
        let __a0 : RadioGroup? = match __args[0] {
          None => None
          Some(obj) => Some(RadioGroup::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_checked_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  RadioGroup_OnCheckedChangeListener::from_jobject(__proxy)
}
