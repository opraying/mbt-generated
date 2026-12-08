///|
/// Defines non standard Attributes
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute>
/// java: androidx.constraintlayout.widget.ConstraintAttribute
pub struct ConstraintAttribute(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintAttribute with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintAttribute with fn from_jobject(
  obj,
) {
  ConstraintAttribute(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintAttribute with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintAttribute")
}

///|
pub impl Eq for ConstraintAttribute with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintAttribute with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintAttribute with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintAttribute with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintAttribute with Eq::{equal, not_equal}

///|
pub extend ConstraintAttribute with Hash::{hash_combine, hash}

///|
pub extend ConstraintAttribute with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintAttribute with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintAttribute",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintAttribute with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintAttribute {
  fn as_constraint_attribute(Self) -> ConstraintAttribute
}

///|
pub impl IsConstraintAttribute for ConstraintAttribute with fn as_constraint_attribute(
  self,
) {
  self
}

///|
pub extend ConstraintAttribute with IsConstraintAttribute::{
  as_constraint_attribute,
}

///|
pub impl @JavaLang.IsObject for ConstraintAttribute with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintAttribute with @JavaLang.IsObject::{as_object}

///|
let m_constraint_attribute__apply_custom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"applyCustom", b"(Landroid/view/View;)V",
  false,
)

///|
/// Apply custom attributes to the view
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#applyCustom(android.view.View)>
pub fn[T : @AndroidView.IsView] ConstraintAttribute::apply_custom(
  self : ConstraintAttribute,
  view : T,
) -> Unit {
  m_constraint_attribute__apply_custom.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_constraint_attribute__color_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getColorValue", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getColorValue()>
pub fn ConstraintAttribute::color_value(self : ConstraintAttribute) -> Int32 {
  let value = m_constraint_attribute__color_value.invoke_i32_0(self.0)
  value
}

///|
let m_constraint_attribute__diff : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"diff", b"(Landroidx/constraintlayout/widget/ConstraintAttribute;)Z",
  false,
)

///|
/// test if the two attributes are different
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#diff(androidx.constraintlayout.widget.ConstraintAttribute)>
pub fn[T : IsConstraintAttribute] ConstraintAttribute::diff(
  self : ConstraintAttribute,
  constraint_attribute : T,
) -> Bool {
  let value = m_constraint_attribute__diff.invoke_bool_obj(
    self.0,
    constraint_attribute.as_constraint_attribute().as_jobject(),
  )
  value
}

///|
let m_constraint_attribute__extract_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"extractAttributes",
  b"(Ljava/util/HashMap;Landroid/view/View;)Ljava/util/HashMap;", true,
)

///|
/// extract attributes from the view
/// signature: (Ljava/util/HashMap<Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute;>;Landroid/view/View;)Ljava/util/HashMap<Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute;>;
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#extractAttributes(java.util.HashMap,%20android.view.View)>
pub fn[T0 : @JavaUtil.IsHashMap, T1 : @AndroidView.IsView] ConstraintAttribute::extract_attributes(
  base : T0,
  view : T1,
) -> @JavaUtil.HashMap[@JavaLang.JString, ConstraintAttribute]? {
  let args = m_constraint_attribute__extract_attributes.borrow_args(2)
  let held0 = base.as_hash_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_constraint_attribute__extract_attributes.invoke_static_obj(args)
  m_constraint_attribute__extract_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.HashMap::from_jobject(obj))
  }
}

///|
let m_constraint_attribute__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getFloatValue", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getFloatValue()>
pub fn ConstraintAttribute::float_value(self : ConstraintAttribute) -> Float {
  let value = m_constraint_attribute__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_constraint_attribute__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getType", b"()Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getType()>
pub fn ConstraintAttribute::get_type(
  self : ConstraintAttribute,
) -> ConstraintAttribute_AttributeType? {
  let value = m_constraint_attribute__get_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ConstraintAttribute_AttributeType::from_jobject(obj))
  }
}

///|
let m_constraint_attribute__get_values_to_interpolate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getValuesToInterpolate",
  b"([F)V", false,
)

///|
/// populate the float array with colors it will fill 4 values
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getValuesToInterpolate(float[])>
pub fn ConstraintAttribute::get_values_to_interpolate(
  self : ConstraintAttribute,
  ret : @JniRuntime.JFloatArray,
) -> Unit {
  m_constraint_attribute__get_values_to_interpolate.invoke_void_obj(
    self.0,
    ret.as_jobject(),
  )
}

///|
let m_constraint_attribute__integer_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getIntegerValue", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getIntegerValue()>
pub fn ConstraintAttribute::integer_value(self : ConstraintAttribute) -> Int32 {
  let value = m_constraint_attribute__integer_value.invoke_i32_0(self.0)
  value
}

///|
let m_constraint_attribute__is_boolean_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"isBooleanValue", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#isBooleanValue()>
pub fn ConstraintAttribute::is_boolean_value(
  self : ConstraintAttribute,
) -> Bool {
  let value = m_constraint_attribute__is_boolean_value.invoke_bool_0(self.0)
  value
}

///|
let m_constraint_attribute__is_continuous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"isContinuous", b"()Z",
  false,
)

///|
/// Continuous types are interpolated they are fired only at
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#isContinuous()>
pub fn ConstraintAttribute::is_continuous(self : ConstraintAttribute) -> Bool {
  let value = m_constraint_attribute__is_continuous.invoke_bool_0(self.0)
  value
}

///|
let m_constraint_attribute__is_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"isMethod", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#isMethod()>
pub fn ConstraintAttribute::is_method(self : ConstraintAttribute) -> Bool {
  let value = m_constraint_attribute__is_method.invoke_bool_0(self.0)
  value
}

///|
let m_constraint_attribute__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getName()>
pub fn ConstraintAttribute::name(self : ConstraintAttribute) -> String? {
  let value = m_constraint_attribute__name.invoke_string_0(self.0)
  value
}

///|
let m_constraint_attribute__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"<init>", b"(Landroidx/constraintlayout/widget/ConstraintAttribute;Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#ConstraintAttribute(androidx.constraintlayout.widget.ConstraintAttribute,%20java.lang.Object)>
pub fn[T0 : IsConstraintAttribute, T1 : @JavaLang.IsObject] ConstraintAttribute::new(
  source : T0,
  value : T1,
) -> ConstraintAttribute {
  let args = m_constraint_attribute__new.borrow_args(2)
  let held0 = source.as_constraint_attribute().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let made = m_constraint_attribute__new.invoke_new(args)
  m_constraint_attribute__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ConstraintAttribute::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_attribute__new_string_attribute_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"<init>", b"(Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#ConstraintAttribute(java.lang.String,%20androidx.constraintlayout.widget.ConstraintAttribute.AttributeType)>
pub fn[T : IsConstraintAttribute_AttributeType] ConstraintAttribute::new_string_attribute_type(
  name : String,
  attribute_type : T,
) -> ConstraintAttribute {
  let args = m_constraint_attribute__new_string_attribute_type.borrow_args(2)
  args.set_string(0, name)
  let held1 = attribute_type
    .as_constraint_attribute_attribute_type()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_constraint_attribute__new_string_attribute_type.invoke_new(args)
  args.drop_locals()
  m_constraint_attribute__new_string_attribute_type.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ConstraintAttribute::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_attribute__new_string_attribute_type_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"<init>", b"(Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;Ljava/lang/Object;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#ConstraintAttribute(java.lang.String,%20androidx.constraintlayout.widget.ConstraintAttribute.AttributeType,%20java.lang.Object,%20boolean)>
pub fn[T1 : IsConstraintAttribute_AttributeType, T2 : @JavaLang.IsObject] ConstraintAttribute::new_string_attribute_type_object_bool(
  name : String,
  attribute_type : T1,
  value : T2,
  method_ : Bool,
) -> ConstraintAttribute {
  let args = m_constraint_attribute__new_string_attribute_type_object_bool.borrow_args(
    4,
  )
  args.set_string(0, name)
  let held1 = attribute_type
    .as_constraint_attribute_attribute_type()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = value.as_object().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, method_)
  let made = m_constraint_attribute__new_string_attribute_type_object_bool.invoke_new(
    args,
  )
  args.drop_locals()
  m_constraint_attribute__new_string_attribute_type_object_bool.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ConstraintAttribute::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_attribute__number_of_interpolated_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"numberOfInterpolatedValues",
  b"()I", false,
)

///|
/// The number of interpolation values that need to be interpolated Typically 1 but 3 for colors.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#numberOfInterpolatedValues()>
pub fn ConstraintAttribute::number_of_interpolated_values(
  self : ConstraintAttribute,
) -> Int32 {
  let value = m_constraint_attribute__number_of_interpolated_values.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_constraint_attribute__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"parse", b"(Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/HashMap;)V",
  true,
)

///|
/// parse Custom attributes and fill Custom
/// signature: (Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/HashMap<Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute;>;)V
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#parse(android.content.Context,%20org.xmlpull.v1.XmlPullParser,%20java.util.HashMap)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @JavaUtil.IsHashMap,
] ConstraintAttribute::parse(
  context : T0,
  parser : T1,
  custom : T2,
) -> Unit {
  let args = m_constraint_attribute__parse.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = custom.as_hash_map().as_jobject()
  args.set_obj(2, held2)
  m_constraint_attribute__parse.invoke_static_void(args)
  m_constraint_attribute__parse.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_constraint_attribute__set_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"setAttributes", b"(Landroid/view/View;Ljava/util/HashMap;)V",
  true,
)

///|
/// set attributes from map on to the view
/// signature: (Landroid/view/View;Ljava/util/HashMap<Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute;>;)V
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#setAttributes(android.view.View,%20java.util.HashMap)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaUtil.IsHashMap] ConstraintAttribute::set_attributes(
  view : T0,
  map : T1,
) -> Unit {
  let args = m_constraint_attribute__set_attributes.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = map.as_hash_map().as_jobject()
  args.set_obj(1, held1)
  m_constraint_attribute__set_attributes.invoke_static_void(args)
  m_constraint_attribute__set_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_constraint_attribute__set_color_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"setColorValue", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#setColorValue(int)>
pub fn ConstraintAttribute::set_color_value(
  self : ConstraintAttribute,
  value : Int32,
) -> Unit {
  m_constraint_attribute__set_color_value.invoke_void_i32(self.0, value)
}

///|
let m_constraint_attribute__set_float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"setFloatValue", b"(F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#setFloatValue(float)>
pub fn ConstraintAttribute::set_float_value(
  self : ConstraintAttribute,
  value : Float,
) -> Unit {
  m_constraint_attribute__set_float_value.invoke_void_f32(self.0, value)
}

///|
let m_constraint_attribute__set_int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"setIntValue", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#setIntValue(int)>
pub fn ConstraintAttribute::set_int_value(
  self : ConstraintAttribute,
  value : Int32,
) -> Unit {
  m_constraint_attribute__set_int_value.invoke_void_i32(self.0, value)
}

///|
let m_constraint_attribute__set_string_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"setStringValue", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#setStringValue(java.lang.String)>
pub fn ConstraintAttribute::set_string_value(
  self : ConstraintAttribute,
  value : String,
) -> Unit {
  let args = m_constraint_attribute__set_string_value.borrow_args(1)
  args.set_string(0, value)
  m_constraint_attribute__set_string_value.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_attribute__set_string_value.release_args()
}

///|
let m_constraint_attribute__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"setValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// set the value based on casting the object
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#setValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConstraintAttribute::set_value(
  self : ConstraintAttribute,
  value : T,
) -> Unit {
  m_constraint_attribute__set_value.invoke_void_obj(
    self.0,
    value.as_object().as_jobject(),
  )
}

///|
let m_constraint_attribute__set_value_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"setValue", b"([F)V",
  false,
)

///|
/// setValue based on the values in the array
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#setValue(float[])>
pub fn ConstraintAttribute::set_value_array_float(
  self : ConstraintAttribute,
  value : @JniRuntime.JFloatArray,
) -> Unit {
  m_constraint_attribute__set_value_array_float.invoke_void_obj(
    self.0,
    value.as_jobject(),
  )
}

///|
let m_constraint_attribute__string_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getStringValue", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getStringValue()>
pub fn ConstraintAttribute::string_value(self : ConstraintAttribute) -> String? {
  let value = m_constraint_attribute__string_value.invoke_string_0(self.0)
  value
}

///|
let m_constraint_attribute__value_to_interpolate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute", b"getValueToInterpolate",
  b"()F", false,
)

///|
/// Transforms value to a float for the purpose of interpolation
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute#getValueToInterpolate()>
pub fn ConstraintAttribute::value_to_interpolate(
  self : ConstraintAttribute,
) -> Float {
  let value = m_constraint_attribute__value_to_interpolate.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintAttribute::cast(
  obj : T,
) -> ConstraintAttribute? {
  @JniRuntime.cast(obj.as_jobject())
}
