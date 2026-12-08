///|
/// java: androidx.cardview.widget.CardView
/// shell: name only
pub struct CardView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CardView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CardView with fn from_jobject(obj) {
  CardView(obj)
}

///|
pub impl @JniRuntime.JavaObject for CardView with fn static_class_name() {
  Some(b"androidx/cardview/widget/CardView")
}

///|
pub impl Eq for CardView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CardView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CardView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CardView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CardView with Eq::{equal, not_equal}

///|
pub extend CardView with Hash::{hash_combine, hash}

///|
pub extend CardView with Show::{output, to_string}

///|
pub impl @debug.Debug for CardView with fn to_repr(self) {
  @debug.Repr::opaque_("CardView", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CardView with @debug.Debug::{to_repr}

///|
pub(open) trait IsCardView {
  fn as_card_view(Self) -> CardView
}

///|
pub impl IsCardView for CardView with fn as_card_view(self) {
  self
}

///|
pub extend CardView with IsCardView::{as_card_view}
