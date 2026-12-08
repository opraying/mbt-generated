///|
/// A class to encapsulate rating information used as content metadata.
/// Docs: <https://developer.android.com/reference/android/media/Rating>
/// java: android.media.Rating
pub struct Rating(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Rating with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Rating with fn from_jobject(obj) {
  Rating(obj)
}

///|
pub impl @JniRuntime.JavaObject for Rating with fn static_class_name() {
  Some(b"android/media/Rating")
}

///|
pub impl Eq for Rating with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Rating with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Rating with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Rating with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Rating with Eq::{equal, not_equal}

///|
pub extend Rating with Hash::{hash_combine, hash}

///|
pub extend Rating with Show::{output, to_string}

///|
pub impl @debug.Debug for Rating with fn to_repr(self) {
  @debug.Repr::opaque_("Rating", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Rating with @debug.Debug::{to_repr}

///|
pub(open) trait IsRating {
  fn as_rating(Self) -> Rating
}

///|
pub impl IsRating for Rating with fn as_rating(self) {
  self
}

///|
pub extend Rating with IsRating::{as_rating}

///|
pub impl @AndroidOs.IsParcelable for Rating with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Rating with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Rating with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Rating with @JavaLang.IsObject::{as_object}

///|
let f_rating__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/Rating", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/Rating;>;
/// Docs: <https://developer.android.com/reference/android/media/Rating#CREATOR>
pub fn Rating::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_rating__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#RATING_3_STARS>
pub const Rating_RATING_3_STARS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#RATING_4_STARS>
pub const Rating_RATING_4_STARS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#RATING_5_STARS>
pub const Rating_RATING_5_STARS : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#RATING_HEART>
pub const Rating_RATING_HEART : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#RATING_NONE>
pub const Rating_RATING_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#RATING_PERCENTAGE>
pub const Rating_RATING_PERCENTAGE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#RATING_THUMB_UP_DOWN>
pub const Rating_RATING_THUMB_UP_DOWN : Int32 = 2

///|
let m_rating__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#describeContents()>
pub fn Rating::describe_contents(self : Rating) -> Int32 {
  let value = m_rating__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_rating__has_heart : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"hasHeart", b"()Z", false,
)

///|
/// Return whether the rating is "heart selected".
/// Docs: <https://developer.android.com/reference/android/media/Rating#hasHeart()>
pub fn Rating::has_heart(self : Rating) -> Bool {
  let value = m_rating__has_heart.invoke_bool_0(self.0)
  value
}

///|
let m_rating__is_rated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"isRated", b"()Z", false,
)

///|
/// Return whether there is a rating value available.
/// Docs: <https://developer.android.com/reference/android/media/Rating#isRated()>
pub fn Rating::is_rated(self : Rating) -> Bool {
  let value = m_rating__is_rated.invoke_bool_0(self.0)
  value
}

///|
let m_rating__is_thumb_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"isThumbUp", b"()Z", false,
)

///|
/// Return whether the rating is "thumb up".
/// Docs: <https://developer.android.com/reference/android/media/Rating#isThumbUp()>
pub fn Rating::is_thumb_up(self : Rating) -> Bool {
  let value = m_rating__is_thumb_up.invoke_bool_0(self.0)
  value
}

///|
let m_rating__new_heart_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"newHeartRating", b"(Z)Landroid/media/Rating;", true,
)

///|
/// Return a Rating instance with a heart-based rating.
/// Docs: <https://developer.android.com/reference/android/media/Rating#newHeartRating(boolean)>
pub fn Rating::new_heart_rating(has_heart : Bool) -> Rating? {
  let args = m_rating__new_heart_rating.borrow_args(1)
  args.set_bool(0, has_heart)
  let value = m_rating__new_heart_rating.invoke_static_obj(args)
  m_rating__new_heart_rating.release_args()
  match value {
    None => None
    Some(obj) => Some(Rating::from_jobject(obj))
  }
}

///|
let m_rating__new_percentage_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"newPercentageRating", b"(F)Landroid/media/Rating;",
  true,
)

///|
/// Return a Rating instance with a percentage-based rating.
/// Docs: <https://developer.android.com/reference/android/media/Rating#newPercentageRating(float)>
pub fn Rating::new_percentage_rating(percent : Float) -> Rating? {
  let args = m_rating__new_percentage_rating.borrow_args(1)
  args.set_f32(0, percent)
  let value = m_rating__new_percentage_rating.invoke_static_obj(args)
  m_rating__new_percentage_rating.release_args()
  match value {
    None => None
    Some(obj) => Some(Rating::from_jobject(obj))
  }
}

///|
let m_rating__new_star_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"newStarRating", b"(IF)Landroid/media/Rating;", true,
)

///|
/// Return a Rating instance with a star-based rating.
/// Docs: <https://developer.android.com/reference/android/media/Rating#newStarRating(int,%20float)>
pub fn Rating::new_star_rating(
  star_rating_style : Int32,
  star_rating : Float,
) -> Rating? {
  let args = m_rating__new_star_rating.borrow_args(2)
  args.set_i32(0, star_rating_style)
  args.set_f32(1, star_rating)
  let value = m_rating__new_star_rating.invoke_static_obj(args)
  m_rating__new_star_rating.release_args()
  match value {
    None => None
    Some(obj) => Some(Rating::from_jobject(obj))
  }
}

///|
let m_rating__new_thumb_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"newThumbRating", b"(Z)Landroid/media/Rating;", true,
)

///|
/// Return a Rating instance with a thumb-based rating.
/// Docs: <https://developer.android.com/reference/android/media/Rating#newThumbRating(boolean)>
pub fn Rating::new_thumb_rating(thumb_is_up : Bool) -> Rating? {
  let args = m_rating__new_thumb_rating.borrow_args(1)
  args.set_bool(0, thumb_is_up)
  let value = m_rating__new_thumb_rating.invoke_static_obj(args)
  m_rating__new_thumb_rating.release_args()
  match value {
    None => None
    Some(obj) => Some(Rating::from_jobject(obj))
  }
}

///|
let m_rating__new_unrated_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"newUnratedRating", b"(I)Landroid/media/Rating;", true,
)

///|
/// Return a Rating instance with no rating.
/// Docs: <https://developer.android.com/reference/android/media/Rating#newUnratedRating(int)>
pub fn Rating::new_unrated_rating(rating_style : Int32) -> Rating? {
  let value = m_rating__new_unrated_rating.invoke_static_obj_i32(rating_style)
  match value {
    None => None
    Some(obj) => Some(Rating::from_jobject(obj))
  }
}

///|
let m_rating__percent_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"getPercentRating", b"()F", false,
)

///|
/// Return the percentage-based rating value.
/// Docs: <https://developer.android.com/reference/android/media/Rating#getPercentRating()>
pub fn Rating::percent_rating(self : Rating) -> Float {
  let value = m_rating__percent_rating.invoke_f32_0(self.0)
  value
}

///|
let m_rating__rating_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"getRatingStyle", b"()I", false,
)

///|
/// Return the rating style.
/// Docs: <https://developer.android.com/reference/android/media/Rating#getRatingStyle()>
pub fn Rating::rating_style(self : Rating) -> Int32 {
  let value = m_rating__rating_style.invoke_i32_0(self.0)
  value
}

///|
let m_rating__star_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"getStarRating", b"()F", false,
)

///|
/// Return the star-based rating value.
/// Docs: <https://developer.android.com/reference/android/media/Rating#getStarRating()>
pub fn Rating::star_rating(self : Rating) -> Float {
  let value = m_rating__star_rating.invoke_f32_0(self.0)
  value
}

///|
let m_rating__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#toString()>
pub fn Rating::to_string_(self : Rating) -> String? {
  let value = m_rating__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_rating__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Rating", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/Rating#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Rating::write_to_parcel(
  self : Rating,
  dest : T,
  flags : Int32,
) -> Unit {
  m_rating__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Rating::cast(obj : T) -> Rating? {
  @JniRuntime.cast(obj.as_jobject())
}
