/// java: androidx.cardview.widget.CardView
/// shell: name only
pub struct CardView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CardView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CardView with from_jobject(obj) {
  CardView(obj)
}

pub impl @JniRuntime.JavaObject for CardView with static_class_name() {
  Some(b"androidx/cardview/widget/CardView")
}

pub impl Eq for CardView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CardView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CardView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CardView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CardView with Eq::{equal, not_equal}

pub extend CardView with Hash::{hash_combine, hash}

pub extend CardView with Show::{output, to_string}

pub impl @debug.Debug for CardView with to_repr(self) {
  @debug.Repr::opaque_("CardView", @debug.Repr::literal(self.0.to_string()))
}

pub extend CardView with @debug.Debug::{to_repr}

pub(open) trait IsCardView {
  as_card_view(Self) -> CardView
}

pub impl IsCardView for CardView with as_card_view(self) {
  self
}

pub extend CardView with IsCardView::{as_card_view}

