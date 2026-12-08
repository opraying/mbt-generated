///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder>
/// java: com.android.billingclient.api.BillingClient$Builder
pub struct BillingClient_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient$Builder")
}

///|
pub impl Eq for BillingClient_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClient_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClient_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClient_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClient_Builder with Eq::{equal, not_equal}

///|
pub extend BillingClient_Builder with Hash::{hash_combine, hash}

///|
pub extend BillingClient_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClient_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingClient_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClient_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClient_Builder {
  fn as_billing_client_builder(Self) -> BillingClient_Builder
}

///|
pub impl IsBillingClient_Builder for BillingClient_Builder with fn as_billing_client_builder(
  self,
) {
  self
}

///|
pub extend BillingClient_Builder with IsBillingClient_Builder::{
  as_billing_client_builder,
}

///|
pub impl @JavaLang.IsObject for BillingClient_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClient_Builder with @JavaLang.IsObject::{as_object}

///|
let m_billing_client_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient$Builder", b"build", b"()Lcom/android/billingclient/api/BillingClient;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder#build()>
pub fn BillingClient_Builder::build(
  self : BillingClient_Builder,
) -> BillingClient {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_client_builder_build.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingClient::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingClient::from_jobject(obj)
  }
}

///|
let m_billing_client_builder_enable_alternative_billing_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient$Builder", b"enableAlternativeBillingOnly",
  b"()Lcom/android/billingclient/api/BillingClient$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder#enableAlternativeBillingOnly()>
pub fn BillingClient_Builder::enable_alternative_billing_only(
  self : BillingClient_Builder,
) -> BillingClient_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_client_builder_enable_alternative_billing_only.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingClient_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingClient_Builder::from_jobject(obj)
  }
}

///|
let m_billing_client_builder_enable_external_offer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient$Builder", b"enableExternalOffer",
  b"()Lcom/android/billingclient/api/BillingClient$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder#enableExternalOffer()>
pub fn BillingClient_Builder::enable_external_offer(
  self : BillingClient_Builder,
) -> BillingClient_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_client_builder_enable_external_offer.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingClient_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingClient_Builder::from_jobject(obj)
  }
}

///|
let m_billing_client_builder_enable_pending_purchases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient$Builder", b"enablePendingPurchases",
  b"()Lcom/android/billingclient/api/BillingClient$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder#enablePendingPurchases()>
pub fn BillingClient_Builder::enable_pending_purchases(
  self : BillingClient_Builder,
) -> BillingClient_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_client_builder_enable_pending_purchases.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingClient_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingClient_Builder::from_jobject(obj)
  }
}

///|
let m_billing_client_builder_enable_pending_purchases_pending_purchases_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient$Builder", b"enablePendingPurchases",
  b"(Lcom/android/billingclient/api/PendingPurchasesParams;)Lcom/android/billingclient/api/BillingClient$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder#enablePendingPurchases(com.android.billingclient.api.PendingPurchasesParams)>
pub fn[T : IsPendingPurchasesParams] BillingClient_Builder::enable_pending_purchases_pending_purchases_params(
  self : BillingClient_Builder,
  pending_purchases_params : T,
) -> BillingClient_Builder {
  let args = m_billing_client_builder_enable_pending_purchases_pending_purchases_params.borrow_args(
    1,
  )
  let held0 = pending_purchases_params
    .as_pending_purchases_params()
    .as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_client_builder_enable_pending_purchases_pending_purchases_params.invoke_obj(
    self.obj,
    args,
  )
  m_billing_client_builder_enable_pending_purchases_pending_purchases_params.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingClient_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingClient_Builder::from_jobject(obj)
  }
}

///|
let m_billing_client_builder_enable_user_choice_billing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient$Builder", b"enableUserChoiceBilling",
  b"(Lcom/android/billingclient/api/UserChoiceBillingListener;)Lcom/android/billingclient/api/BillingClient$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder#enableUserChoiceBilling(com.android.billingclient.api.UserChoiceBillingListener)>
pub fn[T : IsUserChoiceBillingListener] BillingClient_Builder::enable_user_choice_billing(
  self : BillingClient_Builder,
  user_choice_billing_listener : T,
) -> BillingClient_Builder {
  let args = m_billing_client_builder_enable_user_choice_billing.borrow_args(1)
  let held0 = user_choice_billing_listener
    .as_user_choice_billing_listener()
    .as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_client_builder_enable_user_choice_billing.invoke_obj(
    self.obj,
    args,
  )
  m_billing_client_builder_enable_user_choice_billing.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingClient_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingClient_Builder::from_jobject(obj)
  }
}

///|
let m_billing_client_builder_set_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient$Builder", b"setListener", b"(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.Builder#setListener(com.android.billingclient.api.PurchasesUpdatedListener)>
pub fn[T : IsPurchasesUpdatedListener] BillingClient_Builder::set_listener(
  self : BillingClient_Builder,
  listener : T,
) -> BillingClient_Builder {
  let args = m_billing_client_builder_set_listener.borrow_args(1)
  let held0 = listener.as_purchases_updated_listener().as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_client_builder_set_listener.invoke_obj(self.obj, args)
  m_billing_client_builder_set_listener.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingClient_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingClient_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingClient_Builder::cast(
  obj : T,
) -> BillingClient_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
