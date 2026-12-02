/// java: androidx.core.content.res.FontResourcesParserCompat$FamilyResourceEntry
/// shell: name only
pub struct FontResourcesParserCompat_FamilyResourceEntry(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_FamilyResourceEntry with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_FamilyResourceEntry with from_jobject(obj) {
  FontResourcesParserCompat_FamilyResourceEntry(obj)
}

pub impl @JniRuntime.JavaObject for FontResourcesParserCompat_FamilyResourceEntry with static_class_name() {
  Some(b"androidx/core/content/res/FontResourcesParserCompat$FamilyResourceEntry")
}

pub impl Eq for FontResourcesParserCompat_FamilyResourceEntry with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FontResourcesParserCompat_FamilyResourceEntry with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FontResourcesParserCompat_FamilyResourceEntry with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FontResourcesParserCompat_FamilyResourceEntry with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FontResourcesParserCompat_FamilyResourceEntry with Eq::{equal, not_equal}

pub extend FontResourcesParserCompat_FamilyResourceEntry with Hash::{hash_combine, hash}

pub extend FontResourcesParserCompat_FamilyResourceEntry with Show::{output, to_string}

pub impl @debug.Debug for FontResourcesParserCompat_FamilyResourceEntry with to_repr(self) {
  @debug.Repr::opaque_("FontResourcesParserCompat_FamilyResourceEntry", @debug.Repr::literal(self.0.to_string()))
}

pub extend FontResourcesParserCompat_FamilyResourceEntry with @debug.Debug::{to_repr}

pub(open) trait IsFontResourcesParserCompat_FamilyResourceEntry {
  as_font_resources_parser_compat_family_resource_entry(Self) -> FontResourcesParserCompat_FamilyResourceEntry
}

pub impl IsFontResourcesParserCompat_FamilyResourceEntry for FontResourcesParserCompat_FamilyResourceEntry with as_font_resources_parser_compat_family_resource_entry(self) {
  self
}

pub extend FontResourcesParserCompat_FamilyResourceEntry with IsFontResourcesParserCompat_FamilyResourceEntry::{as_font_resources_parser_compat_family_resource_entry}

