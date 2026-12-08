///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient>
/// java: com.android.billingclient.api.BillingClient
pub struct BillingClient {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClient with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClient with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClient with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient")
}

///|
pub impl Eq for BillingClient with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClient with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClient with Eq::{equal, not_equal}

///|
pub extend BillingClient with Hash::{hash_combine, hash}

///|
pub extend BillingClient with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingClient",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClient {
  fn as_billing_client(Self) -> BillingClient
}

///|
pub impl IsBillingClient for BillingClient with fn as_billing_client(self) {
  self
}

///|
pub extend BillingClient with IsBillingClient::{as_billing_client}

///|
pub impl @JavaLang.IsObject for BillingClient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClient with @JavaLang.IsObject::{as_object}

///|
let m_billing_client_acknowledge_purchase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"acknowledgePurchase", b"(Lcom/android/billingclient/api/AcknowledgePurchaseParams;Lcom/android/billingclient/api/AcknowledgePurchaseResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#acknowledgePurchase(com.android.billingclient.api.AcknowledgePurchaseParams,%20com.android.billingclient.api.AcknowledgePurchaseResponseListener)>
pub fn[
  T0 : IsAcknowledgePurchaseParams,
  T1 : IsAcknowledgePurchaseResponseListener,
] BillingClient::acknowledge_purchase(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_billing_client_acknowledge_purchase.borrow_args(2)
  let held0 = arg0.as_acknowledge_purchase_params().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_acknowledge_purchase_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_acknowledge_purchase.invoke_void(self.obj, args)
  m_billing_client_acknowledge_purchase.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_consume_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"consumeAsync", b"(Lcom/android/billingclient/api/ConsumeParams;Lcom/android/billingclient/api/ConsumeResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#consumeAsync(com.android.billingclient.api.ConsumeParams,%20com.android.billingclient.api.ConsumeResponseListener)>
pub fn[T0 : IsConsumeParams, T1 : IsConsumeResponseListener] BillingClient::consume_async(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_billing_client_consume_async.borrow_args(2)
  let held0 = arg0.as_consume_params().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_consume_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_consume_async.invoke_void(self.obj, args)
  m_billing_client_consume_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_create_alternative_billing_only_reporting_details_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"createAlternativeBillingOnlyReportingDetailsAsync",
  b"(Lcom/android/billingclient/api/AlternativeBillingOnlyReportingDetailsListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#createAlternativeBillingOnlyReportingDetailsAsync(com.android.billingclient.api.AlternativeBillingOnlyReportingDetailsListener)>
pub fn[T : IsAlternativeBillingOnlyReportingDetailsListener] BillingClient::create_alternative_billing_only_reporting_details_async(
  self : BillingClient,
  arg0 : T,
) -> Unit {
  let args = m_billing_client_create_alternative_billing_only_reporting_details_async.borrow_args(
    1,
  )
  let held0 = arg0
    .as_alternative_billing_only_reporting_details_listener()
    .as_jobject()
  args.set_obj(0, held0)
  m_billing_client_create_alternative_billing_only_reporting_details_async.invoke_void(
    self.obj,
    args,
  )
  m_billing_client_create_alternative_billing_only_reporting_details_async.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_billing_client_create_external_offer_reporting_details_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"createExternalOfferReportingDetailsAsync",
  b"(Lcom/android/billingclient/api/ExternalOfferReportingDetailsListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#createExternalOfferReportingDetailsAsync(com.android.billingclient.api.ExternalOfferReportingDetailsListener)>
pub fn[T : IsExternalOfferReportingDetailsListener] BillingClient::create_external_offer_reporting_details_async(
  self : BillingClient,
  arg0 : T,
) -> Unit {
  let args = m_billing_client_create_external_offer_reporting_details_async.borrow_args(
    1,
  )
  let held0 = arg0.as_external_offer_reporting_details_listener().as_jobject()
  args.set_obj(0, held0)
  m_billing_client_create_external_offer_reporting_details_async.invoke_void(
    self.obj,
    args,
  )
  m_billing_client_create_external_offer_reporting_details_async.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_billing_client_end_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"endConnection", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#endConnection()>
pub fn BillingClient::end_connection(self : BillingClient) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_billing_client_end_connection.invoke_void(self.obj, args)
}

///|
let m_billing_client_get_billing_config_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"getBillingConfigAsync", b"(Lcom/android/billingclient/api/GetBillingConfigParams;Lcom/android/billingclient/api/BillingConfigResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#getBillingConfigAsync(com.android.billingclient.api.GetBillingConfigParams,%20com.android.billingclient.api.BillingConfigResponseListener)>
pub fn[T0 : IsGetBillingConfigParams, T1 : IsBillingConfigResponseListener] BillingClient::get_billing_config_async(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_billing_client_get_billing_config_async.borrow_args(2)
  let held0 = arg0.as_get_billing_config_params().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_billing_config_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_get_billing_config_async.invoke_void(self.obj, args)
  m_billing_client_get_billing_config_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"getConnectionState", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#getConnectionState()>
pub fn BillingClient::get_connection_state(self : BillingClient) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_client_get_connection_state.invoke_i32(self.obj, args)
  value
}

///|
let m_billing_client_is_alternative_billing_only_available_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"isAlternativeBillingOnlyAvailableAsync",
  b"(Lcom/android/billingclient/api/AlternativeBillingOnlyAvailabilityListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#isAlternativeBillingOnlyAvailableAsync(com.android.billingclient.api.AlternativeBillingOnlyAvailabilityListener)>
pub fn[T : IsAlternativeBillingOnlyAvailabilityListener] BillingClient::is_alternative_billing_only_available_async(
  self : BillingClient,
  arg0 : T,
) -> Unit {
  let args = m_billing_client_is_alternative_billing_only_available_async.borrow_args(
    1,
  )
  let held0 = arg0
    .as_alternative_billing_only_availability_listener()
    .as_jobject()
  args.set_obj(0, held0)
  m_billing_client_is_alternative_billing_only_available_async.invoke_void(
    self.obj,
    args,
  )
  m_billing_client_is_alternative_billing_only_available_async.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_billing_client_is_external_offer_available_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"isExternalOfferAvailableAsync",
  b"(Lcom/android/billingclient/api/ExternalOfferAvailabilityListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#isExternalOfferAvailableAsync(com.android.billingclient.api.ExternalOfferAvailabilityListener)>
pub fn[T : IsExternalOfferAvailabilityListener] BillingClient::is_external_offer_available_async(
  self : BillingClient,
  arg0 : T,
) -> Unit {
  let args = m_billing_client_is_external_offer_available_async.borrow_args(1)
  let held0 = arg0.as_external_offer_availability_listener().as_jobject()
  args.set_obj(0, held0)
  m_billing_client_is_external_offer_available_async.invoke_void(self.obj, args)
  m_billing_client_is_external_offer_available_async.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_billing_client_is_feature_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"isFeatureSupported", b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#isFeatureSupported(java.lang.String)>
pub fn BillingClient::is_feature_supported(
  self : BillingClient,
  name : String,
) -> BillingResult {
  let args = m_billing_client_is_feature_supported.borrow_args(1)
  let held0 = match @JniRuntime.jstring(name) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_client_is_feature_supported.invoke_obj(self.obj, args)
  m_billing_client_is_feature_supported.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult::from_jobject(obj)
  }
}

///|
let m_billing_client_is_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"isReady", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#isReady()>
pub fn BillingClient::is_ready(self : BillingClient) -> Bool {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_client_is_ready.invoke_bool(self.obj, args)
  value
}

///|
let m_billing_client_launch_billing_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"launchBillingFlow", b"(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#launchBillingFlow(android.app.Activity,%20com.android.billingclient.api.BillingFlowParams)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : IsBillingFlowParams] BillingClient::launch_billing_flow(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> BillingResult {
  let args = m_billing_client_launch_billing_flow.borrow_args(2)
  let held0 = arg0.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_billing_flow_params().as_jobject()
  args.set_obj(1, held1)
  let value = m_billing_client_launch_billing_flow.invoke_obj(self.obj, args)
  m_billing_client_launch_billing_flow.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult::from_jobject(obj)
  }
}

///|
let m_billing_client_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#BillingClient()>
pub fn BillingClient::new() -> BillingClient {
  let args = @JniRuntime.Args::make(0)
  let made = m_billing_client_new.invoke_new(args)
  match made {
    Some(obj) => BillingClient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BillingClient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_billing_client_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"newBuilder", b"(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#newBuilder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] BillingClient::new_builder(
  context : T,
) -> BillingClient_Builder {
  let args = m_billing_client_new_builder.borrow_args(1)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_client_new_builder.invoke_static_obj(args)
  m_billing_client_new_builder.release_args()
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
let m_billing_client_query_product_details_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"queryProductDetailsAsync", b"(Lcom/android/billingclient/api/QueryProductDetailsParams;Lcom/android/billingclient/api/ProductDetailsResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#queryProductDetailsAsync(com.android.billingclient.api.QueryProductDetailsParams,%20com.android.billingclient.api.ProductDetailsResponseListener)>
pub fn[T0 : IsQueryProductDetailsParams, T1 : IsProductDetailsResponseListener] BillingClient::query_product_details_async(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_billing_client_query_product_details_async.borrow_args(2)
  let held0 = arg0.as_query_product_details_params().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_product_details_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_query_product_details_async.invoke_void(self.obj, args)
  m_billing_client_query_product_details_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_query_purchase_history_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"queryPurchaseHistoryAsync", b"(Lcom/android/billingclient/api/QueryPurchaseHistoryParams;Lcom/android/billingclient/api/PurchaseHistoryResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#queryPurchaseHistoryAsync(com.android.billingclient.api.QueryPurchaseHistoryParams,%20com.android.billingclient.api.PurchaseHistoryResponseListener)>
pub fn[
  T0 : IsQueryPurchaseHistoryParams,
  T1 : IsPurchaseHistoryResponseListener,
] BillingClient::query_purchase_history_async(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_billing_client_query_purchase_history_async.borrow_args(2)
  let held0 = arg0.as_query_purchase_history_params().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_purchase_history_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_query_purchase_history_async.invoke_void(self.obj, args)
  m_billing_client_query_purchase_history_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_query_purchase_history_async_string_purchase_history_response_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"queryPurchaseHistoryAsync", b"(Ljava/lang/String;Lcom/android/billingclient/api/PurchaseHistoryResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#queryPurchaseHistoryAsync(java.lang.String,%20com.android.billingclient.api.PurchaseHistoryResponseListener)>
pub fn[T : IsPurchaseHistoryResponseListener] BillingClient::query_purchase_history_async_string_purchase_history_response_listener(
  self : BillingClient,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_billing_client_query_purchase_history_async_string_purchase_history_response_listener.borrow_args(
    2,
  )
  let held0 = match @JniRuntime.jstring(arg0) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let held1 = arg1.as_purchase_history_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_query_purchase_history_async_string_purchase_history_response_listener.invoke_void(
    self.obj,
    args,
  )
  m_billing_client_query_purchase_history_async_string_purchase_history_response_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_query_purchases_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"queryPurchasesAsync", b"(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#queryPurchasesAsync(com.android.billingclient.api.QueryPurchasesParams,%20com.android.billingclient.api.PurchasesResponseListener)>
pub fn[T0 : IsQueryPurchasesParams, T1 : IsPurchasesResponseListener] BillingClient::query_purchases_async(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_billing_client_query_purchases_async.borrow_args(2)
  let held0 = arg0.as_query_purchases_params().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_purchases_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_query_purchases_async.invoke_void(self.obj, args)
  m_billing_client_query_purchases_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_query_purchases_async_string_purchases_response_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"queryPurchasesAsync", b"(Ljava/lang/String;Lcom/android/billingclient/api/PurchasesResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#queryPurchasesAsync(java.lang.String,%20com.android.billingclient.api.PurchasesResponseListener)>
pub fn[T : IsPurchasesResponseListener] BillingClient::query_purchases_async_string_purchases_response_listener(
  self : BillingClient,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_billing_client_query_purchases_async_string_purchases_response_listener.borrow_args(
    2,
  )
  let held0 = match @JniRuntime.jstring(arg0) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let held1 = arg1.as_purchases_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_query_purchases_async_string_purchases_response_listener.invoke_void(
    self.obj,
    args,
  )
  m_billing_client_query_purchases_async_string_purchases_response_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_query_sku_details_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"querySkuDetailsAsync", b"(Lcom/android/billingclient/api/SkuDetailsParams;Lcom/android/billingclient/api/SkuDetailsResponseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#querySkuDetailsAsync(com.android.billingclient.api.SkuDetailsParams,%20com.android.billingclient.api.SkuDetailsResponseListener)>
pub fn[T0 : IsSkuDetailsParams, T1 : IsSkuDetailsResponseListener] BillingClient::query_sku_details_async(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_billing_client_query_sku_details_async.borrow_args(2)
  let held0 = arg0.as_sku_details_params().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_sku_details_response_listener().as_jobject()
  args.set_obj(1, held1)
  m_billing_client_query_sku_details_async.invoke_void(self.obj, args)
  m_billing_client_query_sku_details_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_billing_client_show_alternative_billing_only_information_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"showAlternativeBillingOnlyInformationDialog",
  b"(Landroid/app/Activity;Lcom/android/billingclient/api/AlternativeBillingOnlyInformationDialogListener;)Lcom/android/billingclient/api/BillingResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#showAlternativeBillingOnlyInformationDialog(android.app.Activity,%20com.android.billingclient.api.AlternativeBillingOnlyInformationDialogListener)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : IsAlternativeBillingOnlyInformationDialogListener,
] BillingClient::show_alternative_billing_only_information_dialog(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> BillingResult {
  let args = m_billing_client_show_alternative_billing_only_information_dialog.borrow_args(
    2,
  )
  let held0 = arg0.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1
    .as_alternative_billing_only_information_dialog_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_billing_client_show_alternative_billing_only_information_dialog.invoke_obj(
    self.obj,
    args,
  )
  m_billing_client_show_alternative_billing_only_information_dialog.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult::from_jobject(obj)
  }
}

///|
let m_billing_client_show_external_offer_information_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"showExternalOfferInformationDialog",
  b"(Landroid/app/Activity;Lcom/android/billingclient/api/ExternalOfferInformationDialogListener;)Lcom/android/billingclient/api/BillingResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#showExternalOfferInformationDialog(android.app.Activity,%20com.android.billingclient.api.ExternalOfferInformationDialogListener)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : IsExternalOfferInformationDialogListener,
] BillingClient::show_external_offer_information_dialog(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
) -> BillingResult {
  let args = m_billing_client_show_external_offer_information_dialog.borrow_args(
    2,
  )
  let held0 = arg0.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_external_offer_information_dialog_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_billing_client_show_external_offer_information_dialog.invoke_obj(
    self.obj,
    args,
  )
  m_billing_client_show_external_offer_information_dialog.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult::from_jobject(obj)
  }
}

///|
let m_billing_client_show_in_app_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"showInAppMessages", b"(Landroid/app/Activity;Lcom/android/billingclient/api/InAppMessageParams;Lcom/android/billingclient/api/InAppMessageResponseListener;)Lcom/android/billingclient/api/BillingResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#showInAppMessages(android.app.Activity,%20com.android.billingclient.api.InAppMessageParams,%20com.android.billingclient.api.InAppMessageResponseListener)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : IsInAppMessageParams,
  T2 : IsInAppMessageResponseListener,
] BillingClient::show_in_app_messages(
  self : BillingClient,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> BillingResult {
  let args = m_billing_client_show_in_app_messages.borrow_args(3)
  let held0 = arg0.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_in_app_message_params().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_in_app_message_response_listener().as_jobject()
  args.set_obj(2, held2)
  let value = m_billing_client_show_in_app_messages.invoke_obj(self.obj, args)
  m_billing_client_show_in_app_messages.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult::from_jobject(obj)
  }
}

///|
let m_billing_client_start_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClient", b"startConnection", b"(Lcom/android/billingclient/api/BillingClientStateListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient#startConnection(com.android.billingclient.api.BillingClientStateListener)>
pub fn[T : IsBillingClientStateListener] BillingClient::start_connection(
  self : BillingClient,
  arg0 : T,
) -> Unit {
  let args = m_billing_client_start_connection.borrow_args(1)
  let held0 = arg0.as_billing_client_state_listener().as_jobject()
  args.set_obj(0, held0)
  m_billing_client_start_connection.invoke_void(self.obj, args)
  m_billing_client_start_connection.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingClient::cast(
  obj : T,
) -> BillingClient? {
  @JniRuntime.cast(obj.as_jobject())
}
