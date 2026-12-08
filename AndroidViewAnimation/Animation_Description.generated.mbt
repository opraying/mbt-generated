///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.Description>
/// java: android.view.animation.Animation$Description
pub struct Animation_Description(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animation_Description with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animation_Description with fn from_jobject(
  obj,
) {
  Animation_Description(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animation_Description with fn static_class_name() {
  Some(b"android/view/animation/Animation$Description")
}

///|
pub impl Eq for Animation_Description with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animation_Description with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animation_Description with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animation_Description with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animation_Description with Eq::{equal, not_equal}

///|
pub extend Animation_Description with Hash::{hash_combine, hash}

///|
pub extend Animation_Description with Show::{output, to_string}

///|
pub impl @debug.Debug for Animation_Description with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Animation_Description",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Animation_Description with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimation_Description {
  fn as_animation_description(Self) -> Animation_Description
}

///|
pub impl IsAnimation_Description for Animation_Description with fn as_animation_description(
  self,
) {
  self
}

///|
pub extend Animation_Description with IsAnimation_Description::{
  as_animation_description,
}

///|
pub impl @JavaLang.IsObject for Animation_Description with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animation_Description with @JavaLang.IsObject::{as_object}

///|
let f_animation_description__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/Animation$Description", b"type", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.Description#type>
pub fn Animation_Description::get_type(self : Animation_Description) -> Int32 {
  f_animation_description__type.get_i32(self.0)
}

///|
pub fn Animation_Description::set_type(
  self : Animation_Description,
  value : Int32,
) -> Unit {
  f_animation_description__type.set_i32(self.0, value)
}

///|
let f_animation_description__value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/Animation$Description", b"value", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.Description#value>
pub fn Animation_Description::get_value(self : Animation_Description) -> Float {
  f_animation_description__value.get_f32(self.0)
}

///|
pub fn Animation_Description::set_value(
  self : Animation_Description,
  value : Float,
) -> Unit {
  f_animation_description__value.set_f32(self.0, value)
}

///|
let m_animation_description__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation$Description", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.Description#Description()>
pub fn Animation_Description::new() -> Animation_Description {
  let made = m_animation_description__new.invoke_new_0()
  match made {
    Some(obj) => Animation_Description::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Animation_Description::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Animation_Description::cast(
  obj : T,
) -> Animation_Description? {
  @JniRuntime.cast(obj.as_jobject())
}
