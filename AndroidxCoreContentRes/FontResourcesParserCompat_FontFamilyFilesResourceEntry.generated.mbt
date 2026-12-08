///|
/// java: androidx.core.content.res.FontResourcesParserCompat$FontFamilyFilesResourceEntry
/// shell: name only
pub struct FontResourcesParserCompat_FontFamilyFilesResourceEntry(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn from_jobject(
  obj,
) {
  FontResourcesParserCompat_FontFamilyFilesResourceEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn static_class_name() {
  Some(
    b"androidx/core/content/res/FontResourcesParserCompat$FontFamilyFilesResourceEntry",
  )
}

///|
pub impl Eq for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontResourcesParserCompat_FontFamilyFilesResourceEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontResourcesParserCompat_FontFamilyFilesResourceEntry with Eq::{
  equal,
  not_equal,
}

///|
pub extend FontResourcesParserCompat_FontFamilyFilesResourceEntry with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FontResourcesParserCompat_FontFamilyFilesResourceEntry with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FontResourcesParserCompat_FontFamilyFilesResourceEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontResourcesParserCompat_FontFamilyFilesResourceEntry with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFontResourcesParserCompat_FontFamilyFilesResourceEntry {
  fn as_font_resources_parser_compat_font_family_files_resource_entry(Self) -> FontResourcesParserCompat_FontFamilyFilesResourceEntry
}

///|
pub impl IsFontResourcesParserCompat_FontFamilyFilesResourceEntry for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn as_font_resources_parser_compat_font_family_files_resource_entry(
  self,
) {
  self
}

///|
pub extend FontResourcesParserCompat_FontFamilyFilesResourceEntry with IsFontResourcesParserCompat_FontFamilyFilesResourceEntry::{
  as_font_resources_parser_compat_font_family_files_resource_entry,
}

///|
pub impl IsFontResourcesParserCompat_FamilyResourceEntry for FontResourcesParserCompat_FontFamilyFilesResourceEntry with fn as_font_resources_parser_compat_family_resource_entry(
  self,
) {
  FontResourcesParserCompat_FamilyResourceEntry::from_jobject(self.0)
}

///|
pub extend FontResourcesParserCompat_FontFamilyFilesResourceEntry with IsFontResourcesParserCompat_FamilyResourceEntry::{
  as_font_resources_parser_compat_family_resource_entry,
}
