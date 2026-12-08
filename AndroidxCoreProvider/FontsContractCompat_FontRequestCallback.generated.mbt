///|
/// java: androidx.core.provider.FontsContractCompat$FontRequestCallback
/// shell: name only
pub struct FontsContractCompat_FontRequestCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontsContractCompat_FontRequestCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontsContractCompat_FontRequestCallback with fn from_jobject(
  obj,
) {
  FontsContractCompat_FontRequestCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontsContractCompat_FontRequestCallback with fn static_class_name() {
  Some(b"androidx/core/provider/FontsContractCompat$FontRequestCallback")
}

///|
pub impl Eq for FontsContractCompat_FontRequestCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FontsContractCompat_FontRequestCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontsContractCompat_FontRequestCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontsContractCompat_FontRequestCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontsContractCompat_FontRequestCallback with Eq::{equal, not_equal}

///|
pub extend FontsContractCompat_FontRequestCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FontsContractCompat_FontRequestCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FontsContractCompat_FontRequestCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FontsContractCompat_FontRequestCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontsContractCompat_FontRequestCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontsContractCompat_FontRequestCallback {
  fn as_fonts_contract_compat_font_request_callback(Self) -> FontsContractCompat_FontRequestCallback
}

///|
pub impl IsFontsContractCompat_FontRequestCallback for FontsContractCompat_FontRequestCallback with fn as_fonts_contract_compat_font_request_callback(
  self,
) {
  self
}

///|
pub extend FontsContractCompat_FontRequestCallback with IsFontsContractCompat_FontRequestCallback::{
  as_fonts_contract_compat_font_request_callback,
}
