///|
/// A callback that notifies clients when the progress level has been changed.
/// Docs: <https://developer.android.com/reference/android/widget/SeekBar.OnSeekBarChangeListener>
/// java: android.widget.SeekBar$OnSeekBarChangeListener
pub struct SeekBar_OnSeekBarChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SeekBar_OnSeekBarChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SeekBar_OnSeekBarChangeListener with fn from_jobject(
  obj,
) {
  SeekBar_OnSeekBarChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SeekBar_OnSeekBarChangeListener with fn static_class_name() {
  Some(b"android/widget/SeekBar$OnSeekBarChangeListener")
}

///|
pub impl Eq for SeekBar_OnSeekBarChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SeekBar_OnSeekBarChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SeekBar_OnSeekBarChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SeekBar_OnSeekBarChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SeekBar_OnSeekBarChangeListener with Eq::{equal, not_equal}

///|
pub extend SeekBar_OnSeekBarChangeListener with Hash::{hash_combine, hash}

///|
pub extend SeekBar_OnSeekBarChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SeekBar_OnSeekBarChangeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SeekBar_OnSeekBarChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SeekBar_OnSeekBarChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSeekBar_OnSeekBarChangeListener {
  fn as_seek_bar_on_seek_bar_change_listener(Self) -> SeekBar_OnSeekBarChangeListener
}

///|
pub impl IsSeekBar_OnSeekBarChangeListener for SeekBar_OnSeekBarChangeListener with fn as_seek_bar_on_seek_bar_change_listener(
  self,
) {
  self
}

///|
pub extend SeekBar_OnSeekBarChangeListener with IsSeekBar_OnSeekBarChangeListener::{
  as_seek_bar_on_seek_bar_change_listener,
}

///|
pub impl @JavaLang.IsObject for SeekBar_OnSeekBarChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SeekBar_OnSeekBarChangeListener with @JavaLang.IsObject::{as_object}

///|
let m_seek_bar_on_seek_bar_change_listener__on_progress_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SeekBar$OnSeekBarChangeListener", b"onProgressChanged", b"(Landroid/widget/SeekBar;IZ)V",
  false,
)

///|
/// Notification that the progress level has changed.
/// Docs: <https://developer.android.com/reference/android/widget/SeekBar.OnSeekBarChangeListener#onProgressChanged(android.widget.SeekBar,%20int,%20boolean)>
pub fn[T : IsSeekBar] SeekBar_OnSeekBarChangeListener::on_progress_changed(
  self : SeekBar_OnSeekBarChangeListener,
  seek_bar : T,
  progress : Int32,
  from_user : Bool,
) -> Unit {
  let args = m_seek_bar_on_seek_bar_change_listener__on_progress_changed.borrow_args(
    3,
  )
  let held0 = seek_bar.as_seek_bar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, progress)
  args.set_bool(2, from_user)
  m_seek_bar_on_seek_bar_change_listener__on_progress_changed.invoke_void(
    self.0,
    args,
  )
  m_seek_bar_on_seek_bar_change_listener__on_progress_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_seek_bar_on_seek_bar_change_listener__on_start_tracking_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SeekBar$OnSeekBarChangeListener", b"onStartTrackingTouch", b"(Landroid/widget/SeekBar;)V",
  false,
)

///|
/// Notification that the user has started a touch gesture.
/// Docs: <https://developer.android.com/reference/android/widget/SeekBar.OnSeekBarChangeListener#onStartTrackingTouch(android.widget.SeekBar)>
pub fn[T : IsSeekBar] SeekBar_OnSeekBarChangeListener::on_start_tracking_touch(
  self : SeekBar_OnSeekBarChangeListener,
  seek_bar : T,
) -> Unit {
  m_seek_bar_on_seek_bar_change_listener__on_start_tracking_touch.invoke_void_obj(
    self.0,
    seek_bar.as_seek_bar().as_jobject(),
  )
}

///|
let m_seek_bar_on_seek_bar_change_listener__on_stop_tracking_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SeekBar$OnSeekBarChangeListener", b"onStopTrackingTouch", b"(Landroid/widget/SeekBar;)V",
  false,
)

///|
/// Notification that the user has finished a touch gesture.
/// Docs: <https://developer.android.com/reference/android/widget/SeekBar.OnSeekBarChangeListener#onStopTrackingTouch(android.widget.SeekBar)>
pub fn[T : IsSeekBar] SeekBar_OnSeekBarChangeListener::on_stop_tracking_touch(
  self : SeekBar_OnSeekBarChangeListener,
  seek_bar : T,
) -> Unit {
  m_seek_bar_on_seek_bar_change_listener__on_stop_tracking_touch.invoke_void_obj(
    self.0,
    seek_bar.as_seek_bar().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SeekBar_OnSeekBarChangeListener::cast(
  obj : T,
) -> SeekBar_OnSeekBarChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.SeekBar$OnSeekBarChangeListener`.
pub fn SeekBar_OnSeekBarChangeListener::implement(
  on_progress_changed? : (SeekBar?, Int32, Bool) -> Unit raise?,
  on_start_tracking_touch? : (SeekBar?) -> Unit raise?,
  on_stop_tracking_touch? : (SeekBar?) -> Unit raise?,
) -> SeekBar_OnSeekBarChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/SeekBar$OnSeekBarChangeListener"],
    (__sig, __args) => {
      if __sig == "onProgressChanged(Landroid/widget/SeekBar;IZ)V" &&
        __args.length() >= 3 {
        match on_progress_changed {
          None => None
          Some(__cb) => {
            let __a0 : SeekBar? = match __args[0] {
              None => None
              Some(obj) => Some(SeekBar::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_bool(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig == "onStartTrackingTouch(Landroid/widget/SeekBar;)V" &&
        __args.length() >= 1 {
        match on_start_tracking_touch {
          None => None
          Some(__cb) => {
            let __a0 : SeekBar? = match __args[0] {
              None => None
              Some(obj) => Some(SeekBar::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onStopTrackingTouch(Landroid/widget/SeekBar;)V" &&
        __args.length() >= 1 {
        match on_stop_tracking_touch {
          None => None
          Some(__cb) => {
            let __a0 : SeekBar? = match __args[0] {
              None => None
              Some(obj) => Some(SeekBar::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  SeekBar_OnSeekBarChangeListener::from_jobject(__proxy)
}
