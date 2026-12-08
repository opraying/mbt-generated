///|
/// Interface to listen for changes of the current value.
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.OnValueChangeListener>
/// java: android.widget.NumberPicker$OnValueChangeListener
pub struct NumberPicker_OnValueChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberPicker_OnValueChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberPicker_OnValueChangeListener with fn from_jobject(
  obj,
) {
  NumberPicker_OnValueChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberPicker_OnValueChangeListener with fn static_class_name() {
  Some(b"android/widget/NumberPicker$OnValueChangeListener")
}

///|
pub impl Eq for NumberPicker_OnValueChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberPicker_OnValueChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberPicker_OnValueChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberPicker_OnValueChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberPicker_OnValueChangeListener with Eq::{equal, not_equal}

///|
pub extend NumberPicker_OnValueChangeListener with Hash::{hash_combine, hash}

///|
pub extend NumberPicker_OnValueChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberPicker_OnValueChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NumberPicker_OnValueChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberPicker_OnValueChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberPicker_OnValueChangeListener {
  fn as_number_picker_on_value_change_listener(Self) -> NumberPicker_OnValueChangeListener
}

///|
pub impl IsNumberPicker_OnValueChangeListener for NumberPicker_OnValueChangeListener with fn as_number_picker_on_value_change_listener(
  self,
) {
  self
}

///|
pub extend NumberPicker_OnValueChangeListener with IsNumberPicker_OnValueChangeListener::{
  as_number_picker_on_value_change_listener,
}

///|
pub impl @JavaLang.IsObject for NumberPicker_OnValueChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberPicker_OnValueChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_number_picker_on_value_change_listener__on_value_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/NumberPicker$OnValueChangeListener", b"onValueChange", b"(Landroid/widget/NumberPicker;II)V",
  false,
)

///|
/// Called upon a change of the current value.
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.OnValueChangeListener#onValueChange(android.widget.NumberPicker,%20int,%20int)>
pub fn[T : IsNumberPicker] NumberPicker_OnValueChangeListener::on_value_change(
  self : NumberPicker_OnValueChangeListener,
  picker : T,
  old_val : Int32,
  new_val : Int32,
) -> Unit {
  m_number_picker_on_value_change_listener__on_value_change.invoke_void_obj_i32_i32(
    self.0,
    picker.as_number_picker().as_jobject(),
    old_val,
    new_val,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberPicker_OnValueChangeListener::cast(
  obj : T,
) -> NumberPicker_OnValueChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.NumberPicker$OnValueChangeListener.onValueChange`.
pub fn NumberPicker_OnValueChangeListener::implement(
  on_value_change : (NumberPicker?, Int32, Int32) -> Unit raise?,
) -> NumberPicker_OnValueChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/NumberPicker$OnValueChangeListener"],
    (__sig, __args) => {
      if __sig == "onValueChange(Landroid/widget/NumberPicker;II)V" &&
        __args.length() >= 3 {
        let __a0 : NumberPicker? = match __args[0] {
          None => None
          Some(obj) => Some(NumberPicker::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_value_change(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  NumberPicker_OnValueChangeListener::from_jobject(__proxy)
}
