///|
/// A callback that notifies clients when the rating has been changed.
/// Docs: <https://developer.android.com/reference/android/widget/RatingBar.OnRatingBarChangeListener>
/// java: android.widget.RatingBar$OnRatingBarChangeListener
pub struct RatingBar_OnRatingBarChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RatingBar_OnRatingBarChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RatingBar_OnRatingBarChangeListener with fn from_jobject(
  obj,
) {
  RatingBar_OnRatingBarChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RatingBar_OnRatingBarChangeListener with fn static_class_name() {
  Some(b"android/widget/RatingBar$OnRatingBarChangeListener")
}

///|
pub impl Eq for RatingBar_OnRatingBarChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RatingBar_OnRatingBarChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RatingBar_OnRatingBarChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RatingBar_OnRatingBarChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RatingBar_OnRatingBarChangeListener with Eq::{equal, not_equal}

///|
pub extend RatingBar_OnRatingBarChangeListener with Hash::{hash_combine, hash}

///|
pub extend RatingBar_OnRatingBarChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RatingBar_OnRatingBarChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RatingBar_OnRatingBarChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RatingBar_OnRatingBarChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRatingBar_OnRatingBarChangeListener {
  fn as_rating_bar_on_rating_bar_change_listener(Self) -> RatingBar_OnRatingBarChangeListener
}

///|
pub impl IsRatingBar_OnRatingBarChangeListener for RatingBar_OnRatingBarChangeListener with fn as_rating_bar_on_rating_bar_change_listener(
  self,
) {
  self
}

///|
pub extend RatingBar_OnRatingBarChangeListener with IsRatingBar_OnRatingBarChangeListener::{
  as_rating_bar_on_rating_bar_change_listener,
}

///|
pub impl @JavaLang.IsObject for RatingBar_OnRatingBarChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RatingBar_OnRatingBarChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_rating_bar_on_rating_bar_change_listener__on_rating_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RatingBar$OnRatingBarChangeListener", b"onRatingChanged", b"(Landroid/widget/RatingBar;FZ)V",
  false,
)

///|
/// Notification that the rating has changed.
/// Docs: <https://developer.android.com/reference/android/widget/RatingBar.OnRatingBarChangeListener#onRatingChanged(android.widget.RatingBar,%20float,%20boolean)>
pub fn[T : IsRatingBar] RatingBar_OnRatingBarChangeListener::on_rating_changed(
  self : RatingBar_OnRatingBarChangeListener,
  rating_bar : T,
  rating : Float,
  from_user : Bool,
) -> Unit {
  let args = m_rating_bar_on_rating_bar_change_listener__on_rating_changed.borrow_args(
    3,
  )
  let held0 = rating_bar.as_rating_bar().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, rating)
  args.set_bool(2, from_user)
  m_rating_bar_on_rating_bar_change_listener__on_rating_changed.invoke_void(
    self.0,
    args,
  )
  m_rating_bar_on_rating_bar_change_listener__on_rating_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] RatingBar_OnRatingBarChangeListener::cast(
  obj : T,
) -> RatingBar_OnRatingBarChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.RatingBar$OnRatingBarChangeListener.onRatingChanged`.
pub fn RatingBar_OnRatingBarChangeListener::implement(
  on_rating_changed : (RatingBar?, Float, Bool) -> Unit raise?,
) -> RatingBar_OnRatingBarChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/RatingBar$OnRatingBarChangeListener"],
    (__sig, __args) => {
      if __sig == "onRatingChanged(Landroid/widget/RatingBar;FZ)V" &&
        __args.length() >= 3 {
        let __a0 : RatingBar? = match __args[0] {
          None => None
          Some(obj) => Some(RatingBar::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_float(__args[1])
        let __a2 = @JniRuntime.unbox_bool(__args[2])
        on_rating_changed(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  RatingBar_OnRatingBarChangeListener::from_jobject(__proxy)
}
