///|
/// Callback interface for discovering when a send operation has completed.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent.OnFinished>
/// java: android.app.PendingIntent$OnFinished
pub struct PendingIntent_OnFinished(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PendingIntent_OnFinished with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PendingIntent_OnFinished with fn from_jobject(
  obj,
) {
  PendingIntent_OnFinished(obj)
}

///|
pub impl @JniRuntime.JavaObject for PendingIntent_OnFinished with fn static_class_name() {
  Some(b"android/app/PendingIntent$OnFinished")
}

///|
pub impl Eq for PendingIntent_OnFinished with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PendingIntent_OnFinished with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PendingIntent_OnFinished with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PendingIntent_OnFinished with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PendingIntent_OnFinished with Eq::{equal, not_equal}

///|
pub extend PendingIntent_OnFinished with Hash::{hash_combine, hash}

///|
pub extend PendingIntent_OnFinished with Show::{output, to_string}

///|
pub impl @debug.Debug for PendingIntent_OnFinished with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PendingIntent_OnFinished",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PendingIntent_OnFinished with @debug.Debug::{to_repr}

///|
pub(open) trait IsPendingIntent_OnFinished {
  fn as_pending_intent_on_finished(Self) -> PendingIntent_OnFinished
}

///|
pub impl IsPendingIntent_OnFinished for PendingIntent_OnFinished with fn as_pending_intent_on_finished(
  self,
) {
  self
}

///|
pub extend PendingIntent_OnFinished with IsPendingIntent_OnFinished::{
  as_pending_intent_on_finished,
}

///|
pub impl @JavaLang.IsObject for PendingIntent_OnFinished with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PendingIntent_OnFinished with @JavaLang.IsObject::{as_object}

///|
let m_pending_intent_on_finished__on_send_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent$OnFinished", b"onSendFinished", b"(Landroid/app/PendingIntent;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when a send operation as completed.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent.OnFinished#onSendFinished(android.app.PendingIntent,%20android.content.Intent,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsPendingIntent,
  T1 : @AndroidContent.IsIntent,
  T4 : @AndroidOs.IsBundle,
] PendingIntent_OnFinished::on_send_finished(
  self : PendingIntent_OnFinished,
  pending_intent : T0,
  intent : T1,
  result_code : Int32,
  result_data : String,
  result_extras : T4,
) -> Unit {
  let args = m_pending_intent_on_finished__on_send_finished.borrow_args(5)
  let held0 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, result_code)
  args.set_string(3, result_data)
  let held4 = result_extras.as_bundle().as_jobject()
  args.set_obj(4, held4)
  m_pending_intent_on_finished__on_send_finished.invoke_void(self.0, args)
  args.drop_locals()
  m_pending_intent_on_finished__on_send_finished.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] PendingIntent_OnFinished::cast(
  obj : T,
) -> PendingIntent_OnFinished? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.PendingIntent$OnFinished.onSendFinished`.
pub fn PendingIntent_OnFinished::implement(
  on_send_finished : (
    PendingIntent?,
    @AndroidContent.Intent?,
    Int32,
    String?,
    @AndroidOs.Bundle?,
  ) -> Unit raise?,
) -> PendingIntent_OnFinished raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/PendingIntent$OnFinished"],
    (__sig, __args) => {
      if __sig ==
        "onSendFinished(Landroid/app/PendingIntent;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;)V" &&
        __args.length() >= 5 {
        let __a0 : PendingIntent? = match __args[0] {
          None => None
          Some(obj) => Some(PendingIntent::from_jobject(obj))
        }
        let __a1 : @AndroidContent.Intent? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 : String? = match __args[3] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a4 : @AndroidOs.Bundle? = match __args[4] {
          None => None
          Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
        }
        on_send_finished(__a0, __a1, __a2, __a3, __a4)
        None
      } else {
        None
      }
    },
  )
  PendingIntent_OnFinished::from_jobject(__proxy)
}
