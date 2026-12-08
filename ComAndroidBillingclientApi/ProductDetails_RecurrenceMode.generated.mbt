///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.RecurrenceMode>
/// java: com.android.billingclient.api.ProductDetails$RecurrenceMode
pub struct ProductDetails_RecurrenceMode {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_RecurrenceMode with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_RecurrenceMode with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_RecurrenceMode with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProductDetails$RecurrenceMode")
}

///|
pub impl Eq for ProductDetails_RecurrenceMode with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetails_RecurrenceMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetails_RecurrenceMode with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetails_RecurrenceMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetails_RecurrenceMode with Eq::{equal, not_equal}

///|
pub extend ProductDetails_RecurrenceMode with Hash::{hash_combine, hash}

///|
pub extend ProductDetails_RecurrenceMode with Show::{output, to_string}

///|
pub impl @debug.Debug for ProductDetails_RecurrenceMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProductDetails_RecurrenceMode",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetails_RecurrenceMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsProductDetails_RecurrenceMode {
  fn as_product_details_recurrence_mode(Self) -> ProductDetails_RecurrenceMode
}

///|
pub impl IsProductDetails_RecurrenceMode for ProductDetails_RecurrenceMode with fn as_product_details_recurrence_mode(
  self,
) {
  self
}

///|
pub extend ProductDetails_RecurrenceMode with IsProductDetails_RecurrenceMode::{
  as_product_details_recurrence_mode,
}

///|
pub impl @JavaLang.IsObject for ProductDetails_RecurrenceMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetails_RecurrenceMode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ProductDetails_RecurrenceMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend ProductDetails_RecurrenceMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.RecurrenceMode#FINITE_RECURRING>
pub const ProductDetails_RecurrenceMode_FINITE_RECURRING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.RecurrenceMode#INFINITE_RECURRING>
pub const ProductDetails_RecurrenceMode_INFINITE_RECURRING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.RecurrenceMode#NON_RECURRING>
pub const ProductDetails_RecurrenceMode_NON_RECURRING : Int32 = 3

///|
pub fn[T : @JniRuntime.JavaObject] ProductDetails_RecurrenceMode::cast(
  obj : T,
) -> ProductDetails_RecurrenceMode? {
  @JniRuntime.cast(obj.as_jobject())
}
