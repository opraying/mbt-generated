/// signature: Landroidx/activity/result/contract/ActivityResultContract<Ljava/lang/Void;Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickContact>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickContact
pub struct ActivityResultContracts_PickContact(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickContact with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickContact with from_jobject(obj) {
  ActivityResultContracts_PickContact(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickContact with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$PickContact")
}

pub impl Eq for ActivityResultContracts_PickContact with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_PickContact with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_PickContact with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_PickContact with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_PickContact with Eq::{equal, not_equal}

pub extend ActivityResultContracts_PickContact with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_PickContact with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_PickContact with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_PickContact", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_PickContact with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_PickContact {
  as_activity_result_contracts_pick_contact(Self) -> ActivityResultContracts_PickContact
}

pub impl IsActivityResultContracts_PickContact for ActivityResultContracts_PickContact with as_activity_result_contracts_pick_contact(self) {
  self
}

pub extend ActivityResultContracts_PickContact with IsActivityResultContracts_PickContact::{as_activity_result_contracts_pick_contact}

pub impl IsActivityResultContract for ActivityResultContracts_PickContact with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_PickContact with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_PickContact with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_PickContact with @JavaLang.IsObject::{as_object}

let m_activity_result_contracts_pick_contact__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickContact", b"createIntent", b"(Landroid/content/Context;Ljava/lang/Void;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickContact#createIntent(android.content.Context,%20java.lang.Void)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsVoid] ActivityResultContracts_PickContact::create_intent(self : ActivityResultContracts_PickContact, context : T0, input : T1?) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_pick_contact__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match input {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_void().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_pick_contact__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_pick_contact__create_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

let m_activity_result_contracts_pick_contact__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickContact", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickContact#PickContact()>
pub fn ActivityResultContracts_PickContact::new() -> ActivityResultContracts_PickContact {
  let made = m_activity_result_contracts_pick_contact__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_PickContact::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickContact::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_pick_contact__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickContact", b"parseResult", b"(ILandroid/content/Intent;)Landroid/net/Uri;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickContact#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_PickContact::parse_result(self : ActivityResultContracts_PickContact, result_code : Int, intent : T?) -> @AndroidNet.Uri? {
  let args = m_activity_result_contracts_pick_contact__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_pick_contact__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_pick_contact__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickContact::cast(obj : T) -> ActivityResultContracts_PickContact? {
  @JniRuntime.cast(obj.as_jobject())
}

/// signature: (Landroid/content/Context;TI;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<TO;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract#getSynchronousResult(android.content.Context,%20java.lang.Object)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsVoid] ActivityResultContracts_PickContact::get_synchronous_result(self : ActivityResultContracts_PickContact, context : T0, input : T1) -> ActivityResultContract_SynchronousResult[@AndroidNet.Uri]? {
  let super_ : ActivityResultContract[@JavaLang.Void, @AndroidNet.Uri] = ActivityResultContract::from_jobject(self.0)
  super_.get_synchronous_result(context, input.as_void())
}

