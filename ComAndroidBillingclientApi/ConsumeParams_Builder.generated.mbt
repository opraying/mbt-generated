///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeParams.Builder>
/// java: com.android.billingclient.api.ConsumeParams$Builder
pub struct ConsumeParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ConsumeParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ConsumeParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ConsumeParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/ConsumeParams$Builder")
}

///|
pub impl Eq for ConsumeParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ConsumeParams_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ConsumeParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ConsumeParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ConsumeParams_Builder with Eq::{equal, not_equal}

///|
pub extend ConsumeParams_Builder with Hash::{hash_combine, hash}

///|
pub extend ConsumeParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ConsumeParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConsumeParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ConsumeParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsConsumeParams_Builder {
  fn as_consume_params_builder(Self) -> ConsumeParams_Builder
}

///|
pub impl IsConsumeParams_Builder for ConsumeParams_Builder with fn as_consume_params_builder(
  self,
) {
  self
}

///|
pub extend ConsumeParams_Builder with IsConsumeParams_Builder::{
  as_consume_params_builder,
}

///|
pub impl @JavaLang.IsObject for ConsumeParams_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ConsumeParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_consume_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ConsumeParams$Builder", b"build", b"()Lcom/android/billingclient/api/ConsumeParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeParams.Builder#build()>
pub fn ConsumeParams_Builder::build(
  self : ConsumeParams_Builder,
) -> ConsumeParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_consume_params_builder_build.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ConsumeParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsumeParams::from_jobject(obj)
  }
}

///|
let m_consume_params_builder_set_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ConsumeParams$Builder", b"setPurchaseToken", b"(Ljava/lang/String;)Lcom/android/billingclient/api/ConsumeParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeParams.Builder#setPurchaseToken(java.lang.String)>
pub fn ConsumeParams_Builder::set_purchase_token(
  self : ConsumeParams_Builder,
  purchase_token : String,
) -> ConsumeParams_Builder {
  let args = m_consume_params_builder_set_purchase_token.borrow_args(1)
  let held0 = match @JniRuntime.jstring(purchase_token) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_consume_params_builder_set_purchase_token.invoke_obj(
    self.obj,
    args,
  )
  m_consume_params_builder_set_purchase_token.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ConsumeParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsumeParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConsumeParams_Builder::cast(
  obj : T,
) -> ConsumeParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
