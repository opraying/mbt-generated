///|
/// java: androidx.core.provider.FontsContractCompat$FontInfo
/// shell: name only
pub struct FontsContractCompat_FontInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontsContractCompat_FontInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontsContractCompat_FontInfo with fn from_jobject(
  obj,
) {
  FontsContractCompat_FontInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontsContractCompat_FontInfo with fn static_class_name() {
  Some(b"androidx/core/provider/FontsContractCompat$FontInfo")
}

///|
pub impl Eq for FontsContractCompat_FontInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontsContractCompat_FontInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontsContractCompat_FontInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontsContractCompat_FontInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontsContractCompat_FontInfo with Eq::{equal, not_equal}

///|
pub extend FontsContractCompat_FontInfo with Hash::{hash_combine, hash}

///|
pub extend FontsContractCompat_FontInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for FontsContractCompat_FontInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontsContractCompat_FontInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontsContractCompat_FontInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontsContractCompat_FontInfo {
  fn as_fonts_contract_compat_font_info(Self) -> FontsContractCompat_FontInfo
}

///|
pub impl IsFontsContractCompat_FontInfo for FontsContractCompat_FontInfo with fn as_fonts_contract_compat_font_info(
  self,
) {
  self
}

///|
pub extend FontsContractCompat_FontInfo with IsFontsContractCompat_FontInfo::{
  as_fonts_contract_compat_font_info,
}
