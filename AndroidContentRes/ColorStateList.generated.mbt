///|
/// Lets you map `android.view.View` state sets to colors.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList>
/// java: android.content.res.ColorStateList
pub struct ColorStateList(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorStateList with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorStateList with fn from_jobject(obj) {
  ColorStateList(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorStateList with fn static_class_name() {
  Some(b"android/content/res/ColorStateList")
}

///|
pub impl Eq for ColorStateList with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorStateList with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorStateList with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorStateList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorStateList with Eq::{equal, not_equal}

///|
pub extend ColorStateList with Hash::{hash_combine, hash}

///|
pub extend ColorStateList with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorStateList with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorStateList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorStateList with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorStateList {
  fn as_color_state_list(Self) -> ColorStateList
}

///|
pub impl IsColorStateList for ColorStateList with fn as_color_state_list(self) {
  self
}

///|
pub extend ColorStateList with IsColorStateList::{as_color_state_list}

///|
pub impl @AndroidOs.IsParcelable for ColorStateList with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ColorStateList with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ColorStateList with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorStateList with @JavaLang.IsObject::{as_object}

///|
let f_color_state_list__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/ColorStateList", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/res/ColorStateList;>;
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#CREATOR>
pub fn ColorStateList::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_color_state_list__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_color_state_list__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"getChangingConfigurations", b"()I", false,
)

///|
/// Returns a mask of the configuration parameters for which this color state list may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#getChangingConfigurations()>
pub fn ColorStateList::changing_configurations(self : ColorStateList) -> Int32 {
  let value = m_color_state_list__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_color_state_list__create_from_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"createFromXml", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Creates a ColorStateList from an XML document.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#createFromXml(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser)>
pub fn[T0 : IsResources, T1 : @OrgXmlpullV1.IsXmlPullParser] ColorStateList::create_from_xml(
  r : T0,
  parser : T1,
) -> ColorStateList raise @JniRuntime.JniError {
  let args = m_color_state_list__create_from_xml.borrow_args(2)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_state_list__create_from_xml.invoke_static_obj(args)
  m_color_state_list__create_from_xml.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorStateList::from_jobject(obj)
  }
}

///|
let m_color_state_list__create_from_xml_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"createFromXml", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Creates a ColorStateList from an XML document using given a set of `Resources` and a `Theme`.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#createFromXml(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : IsResources_Theme,
] ColorStateList::create_from_xml_theme(
  r : T0,
  parser : T1,
  theme : T2?,
) -> ColorStateList raise @JniRuntime.JniError {
  let args = m_color_state_list__create_from_xml_theme.borrow_args(3)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_color_state_list__create_from_xml_theme.invoke_static_obj(args)
  m_color_state_list__create_from_xml_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorStateList::from_jobject(obj)
  }
}

///|
let m_color_state_list__default_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"getDefaultColor", b"()I", false,
)

///|
/// Return the default color in this `ColorStateList`.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#getDefaultColor()>
pub fn ColorStateList::default_color(self : ColorStateList) -> Int32 {
  let value = m_color_state_list__default_color.invoke_i32_0(self.0)
  value
}

///|
let m_color_state_list__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#describeContents()>
pub fn ColorStateList::describe_contents(self : ColorStateList) -> Int32 {
  let value = m_color_state_list__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_color_state_list__get_color_for_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"getColorForState", b"([II)I", false,
)

///|
/// Return the color associated with the given set of `android.view.View` states.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#getColorForState(int[],%20int)>
pub fn ColorStateList::get_color_for_state(
  self : ColorStateList,
  state_set : @JniRuntime.JIntArray?,
  default_color : Int32,
) -> Int32 {
  let held0 = match state_set {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_color_state_list__get_color_for_state.invoke_i32_obj_i32(
    self.0,
    held0,
    default_color,
  )
  value
}

///|
let m_color_state_list__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"isOpaque", b"()Z", false,
)

///|
/// Indicates whether this color state list is opaque, which means that every color returned from `#getColorForState(int[], int)` has an alpha value of 255.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#isOpaque()>
pub fn ColorStateList::is_opaque(self : ColorStateList) -> Bool {
  let value = m_color_state_list__is_opaque.invoke_bool_0(self.0)
  value
}

///|
let m_color_state_list__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"isStateful", b"()Z", false,
)

///|
/// Indicates whether this color state list contains at least one state spec and the first spec is not empty (e.g.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#isStateful()>
pub fn ColorStateList::is_stateful(self : ColorStateList) -> Bool {
  let value = m_color_state_list__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_color_state_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"<init>", b"([[I[I)V", false,
)

///|
/// Creates a ColorStateList that returns the specified mapping from states to colors.
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#ColorStateList(int[][],%20int[])>
pub fn ColorStateList::new(
  states : @JniRuntime.JObjectArray[@JniRuntime.JIntArray],
  colors : @JniRuntime.JIntArray,
) -> ColorStateList {
  let args = m_color_state_list__new.borrow_args(2)
  let held0 = states.as_jobject()
  args.set_obj(0, held0)
  let held1 = colors.as_jobject()
  args.set_obj(1, held1)
  let made = m_color_state_list__new.invoke_new(args)
  m_color_state_list__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ColorStateList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_state_list__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#toString()>
pub fn ColorStateList::to_string_(self : ColorStateList) -> String? {
  let value = m_color_state_list__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_color_state_list__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"valueOf", b"(I)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#valueOf(int)>
pub fn ColorStateList::value_of(color : Int32) -> ColorStateList {
  let value = m_color_state_list__value_of.invoke_static_obj_i32(color)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorStateList::from_jobject(obj)
  }
}

///|
let m_color_state_list__with_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"withAlpha", b"(I)Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Creates a new ColorStateList that has the same states and colors as this one but where each color has the specified alpha value (0-255).
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#withAlpha(int)>
pub fn ColorStateList::with_alpha(
  self : ColorStateList,
  alpha : Int32,
) -> ColorStateList {
  let value = m_color_state_list__with_alpha.invoke_obj_i32(self.0, alpha)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorStateList::from_jobject(obj)
  }
}

///|
let m_color_state_list__with_l_star : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"withLStar", b"(F)Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Creates a new ColorStateList that has the same states and colors as this one but where each color has the specified perceived luminosity value (0-100).
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#withLStar(float)>
pub fn ColorStateList::with_l_star(
  self : ColorStateList,
  l_star : Float,
) -> ColorStateList raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_color_state_list__with_l_star.borrow_args(1)
  args.set_f32(0, l_star)
  let value = m_color_state_list__with_l_star.invoke_obj(self.0, args)
  m_color_state_list__with_l_star.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorStateList::from_jobject(obj)
  }
}

///|
pub fn ColorStateList::with_l_star_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_color_state_list__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ColorStateList", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ColorStateList#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ColorStateList::write_to_parcel(
  self : ColorStateList,
  dest : T,
  flags : Int32,
) -> Unit {
  m_color_state_list__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorStateList::cast(
  obj : T,
) -> ColorStateList? {
  @JniRuntime.cast(obj.as_jobject())
}
