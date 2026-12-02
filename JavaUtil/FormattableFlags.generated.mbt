/// FormattableFlags are passed to the `Formattable#formatTo` Formattable.formatTo()} method and modify the output format for Formattable Formattables}.
/// Docs: <https://developer.android.com/reference/java/util/FormattableFlags>
/// java: java.util.FormattableFlags
pub struct FormattableFlags(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FormattableFlags with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FormattableFlags with from_jobject(obj) {
  FormattableFlags(obj)
}

pub impl @JniRuntime.JavaObject for FormattableFlags with static_class_name() {
  Some(b"java/util/FormattableFlags")
}

pub impl Eq for FormattableFlags with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FormattableFlags with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FormattableFlags with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FormattableFlags with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FormattableFlags with Eq::{equal, not_equal}

pub extend FormattableFlags with Hash::{hash_combine, hash}

pub extend FormattableFlags with Show::{output, to_string}

pub impl @debug.Debug for FormattableFlags with to_repr(self) {
  @debug.Repr::opaque_("FormattableFlags", @debug.Repr::literal(self.0.to_string()))
}

pub extend FormattableFlags with @debug.Debug::{to_repr}

pub(open) trait IsFormattableFlags {
  as_formattable_flags(Self) -> FormattableFlags
}

pub impl IsFormattableFlags for FormattableFlags with as_formattable_flags(self) {
  self
}

pub extend FormattableFlags with IsFormattableFlags::{as_formattable_flags}

pub impl @JavaLang.IsObject for FormattableFlags with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend FormattableFlags with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/java/util/FormattableFlags#ALTERNATE>
pub const FormattableFlags_ALTERNATE : Int = 4

/// Docs: <https://developer.android.com/reference/java/util/FormattableFlags#LEFT_JUSTIFY>
pub const FormattableFlags_LEFT_JUSTIFY : Int = 1

/// Docs: <https://developer.android.com/reference/java/util/FormattableFlags#UPPERCASE>
pub const FormattableFlags_UPPERCASE : Int = 2

pub fn[T : @JniRuntime.JavaObject] FormattableFlags::cast(obj : T) -> FormattableFlags? {
  @JniRuntime.cast(obj.as_jobject())
}

