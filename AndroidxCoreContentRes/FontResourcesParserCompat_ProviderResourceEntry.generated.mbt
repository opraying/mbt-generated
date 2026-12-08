///|
/// java: androidx.core.content.res.FontResourcesParserCompat$ProviderResourceEntry
/// shell: name only
pub struct FontResourcesParserCompat_ProviderResourceEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_ProviderResourceEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_ProviderResourceEntry with fn from_jobject(
  obj,
) {
  FontResourcesParserCompat_ProviderResourceEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_ProviderResourceEntry with fn static_class_name() {
  Some(
    b"androidx/core/content/res/FontResourcesParserCompat$ProviderResourceEntry",
  )
}

///|
pub impl Eq for FontResourcesParserCompat_ProviderResourceEntry with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FontResourcesParserCompat_ProviderResourceEntry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontResourcesParserCompat_ProviderResourceEntry with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontResourcesParserCompat_ProviderResourceEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontResourcesParserCompat_ProviderResourceEntry with Eq::{
  equal,
  not_equal,
}

///|
pub extend FontResourcesParserCompat_ProviderResourceEntry with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FontResourcesParserCompat_ProviderResourceEntry with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FontResourcesParserCompat_ProviderResourceEntry with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FontResourcesParserCompat_ProviderResourceEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontResourcesParserCompat_ProviderResourceEntry with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFontResourcesParserCompat_ProviderResourceEntry {
  fn as_font_resources_parser_compat_provider_resource_entry(Self) -> FontResourcesParserCompat_ProviderResourceEntry
}

///|
pub impl IsFontResourcesParserCompat_ProviderResourceEntry for FontResourcesParserCompat_ProviderResourceEntry with fn as_font_resources_parser_compat_provider_resource_entry(
  self,
) {
  self
}

///|
pub extend FontResourcesParserCompat_ProviderResourceEntry with IsFontResourcesParserCompat_ProviderResourceEntry::{
  as_font_resources_parser_compat_provider_resource_entry,
}

///|
pub impl IsFontResourcesParserCompat_FamilyResourceEntry for FontResourcesParserCompat_ProviderResourceEntry with fn as_font_resources_parser_compat_family_resource_entry(
  self,
) {
  FontResourcesParserCompat_FamilyResourceEntry::from_jobject(self.0)
}

///|
pub extend FontResourcesParserCompat_ProviderResourceEntry with IsFontResourcesParserCompat_FamilyResourceEntry::{
  as_font_resources_parser_compat_family_resource_entry,
}
