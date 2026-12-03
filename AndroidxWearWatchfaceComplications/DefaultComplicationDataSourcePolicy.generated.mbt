/// java: androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy
/// shell: name only
pub struct DefaultComplicationDataSourcePolicy(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicy with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicy with from_jobject(obj) {
  DefaultComplicationDataSourcePolicy(obj)
}

pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicy with static_class_name() {
  Some(b"androidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy")
}

pub impl Eq for DefaultComplicationDataSourcePolicy with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DefaultComplicationDataSourcePolicy with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DefaultComplicationDataSourcePolicy with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DefaultComplicationDataSourcePolicy with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DefaultComplicationDataSourcePolicy with Eq::{equal, not_equal}

pub extend DefaultComplicationDataSourcePolicy with Hash::{hash_combine, hash}

pub extend DefaultComplicationDataSourcePolicy with Show::{output, to_string}

pub impl @debug.Debug for DefaultComplicationDataSourcePolicy with to_repr(self) {
  @debug.Repr::opaque_("DefaultComplicationDataSourcePolicy", @debug.Repr::literal(self.0.to_string()))
}

pub extend DefaultComplicationDataSourcePolicy with @debug.Debug::{to_repr}

pub(open) trait IsDefaultComplicationDataSourcePolicy {
  as_default_complication_data_source_policy(Self) -> DefaultComplicationDataSourcePolicy
}

pub impl IsDefaultComplicationDataSourcePolicy for DefaultComplicationDataSourcePolicy with as_default_complication_data_source_policy(self) {
  self
}

pub extend DefaultComplicationDataSourcePolicy with IsDefaultComplicationDataSourcePolicy::{as_default_complication_data_source_policy}

