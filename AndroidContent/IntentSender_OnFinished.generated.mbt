///|
/// Callback interface for discovering when a send operation has completed.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender.OnFinished>
/// java: android.content.IntentSender$OnFinished
pub struct IntentSender_OnFinished(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSender_OnFinished with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSender_OnFinished with fn from_jobject(
  obj,
) {
  IntentSender_OnFinished(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSender_OnFinished with fn static_class_name() {
  Some(b"android/content/IntentSender$OnFinished")
}

///|
pub impl Eq for IntentSender_OnFinished with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSender_OnFinished with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSender_OnFinished with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSender_OnFinished with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSender_OnFinished with Eq::{equal, not_equal}

///|
pub extend IntentSender_OnFinished with Hash::{hash_combine, hash}

///|
pub extend IntentSender_OnFinished with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSender_OnFinished with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentSender_OnFinished",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentSender_OnFinished with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSender_OnFinished {
  fn as_intent_sender_on_finished(Self) -> IntentSender_OnFinished
}

///|
pub impl IsIntentSender_OnFinished for IntentSender_OnFinished with fn as_intent_sender_on_finished(
  self,
) {
  self
}

///|
pub extend IntentSender_OnFinished with IsIntentSender_OnFinished::{
  as_intent_sender_on_finished,
}

///|
pub impl @JavaLang.IsObject for IntentSender_OnFinished with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSender_OnFinished with @JavaLang.IsObject::{as_object}

///|
let m_intent_sender_on_finished__on_send_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender$OnFinished", b"onSendFinished", b"(Landroid/content/IntentSender;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when a send operation as completed.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender.OnFinished#onSendFinished(android.content.IntentSender,%20android.content.Intent,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsIntentSender, T1 : IsIntent, T4 : @AndroidOs.IsBundle] IntentSender_OnFinished::on_send_finished(
  self : IntentSender_OnFinished,
  intent_sender : T0,
  intent : T1,
  result_code : Int32,
  result_data : String,
  result_extras : T4,
) -> Unit {
  let args = m_intent_sender_on_finished__on_send_finished.borrow_args(5)
  let held0 = intent_sender.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, result_code)
  args.set_string(3, result_data)
  let held4 = result_extras.as_bundle().as_jobject()
  args.set_obj(4, held4)
  m_intent_sender_on_finished__on_send_finished.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_sender_on_finished__on_send_finished.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSender_OnFinished::cast(
  obj : T,
) -> IntentSender_OnFinished? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.IntentSender$OnFinished.onSendFinished`.
pub fn IntentSender_OnFinished::implement(
  on_send_finished : (
    IntentSender?,
    Intent?,
    Int32,
    String?,
    @AndroidOs.Bundle?,
  ) -> Unit raise?,
) -> IntentSender_OnFinished raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/IntentSender$OnFinished"],
    (__sig, __args) => {
      if __sig ==
        "onSendFinished(Landroid/content/IntentSender;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;)V" &&
        __args.length() >= 5 {
        let __a0 : IntentSender? = match __args[0] {
          None => None
          Some(obj) => Some(IntentSender::from_jobject(obj))
        }
        let __a1 : Intent? = match __args[1] {
          None => None
          Some(obj) => Some(Intent::from_jobject(obj))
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
  IntentSender_OnFinished::from_jobject(__proxy)
}
