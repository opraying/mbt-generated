///|
/// Docs: <https://developer.android.com/reference/android/R.style>
/// java: android.R$style
pub struct R_style(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_style with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_style with fn from_jobject(obj) {
  R_style(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_style with fn static_class_name() {
  Some(b"android/R$style")
}

///|
pub impl Eq for R_style with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_style with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_style with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_style with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_style with Eq::{equal, not_equal}

///|
pub extend R_style with Hash::{hash_combine, hash}

///|
pub extend R_style with Show::{output, to_string}

///|
pub impl @debug.Debug for R_style with fn to_repr(self) {
  @debug.Repr::opaque_("R_style", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_style with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_style {
  fn as_r_style(Self) -> R_style
}

///|
pub impl IsR_style for R_style with fn as_r_style(self) {
  self
}

///|
pub extend R_style with IsR_style::{as_r_style}

///|
pub impl @JavaLang.IsObject for R_style with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_style with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Animation>
pub const R_style_Animation : Int32 = 16973824

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Activity>
pub const R_style_Animation_Activity : Int32 = 16973825

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Dialog>
pub const R_style_Animation_Dialog : Int32 = 16973826

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Animation_InputMethod>
pub const R_style_Animation_InputMethod : Int32 = 16973910

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Toast>
pub const R_style_Animation_Toast : Int32 = 16973828

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Translucent>
pub const R_style_Animation_Translucent : Int32 = 16973827

///|
/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_ButtonBar>
pub const R_style_DeviceDefault_ButtonBar : Int32 = 16974287

///|
/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_ButtonBar_AlertDialog>
pub const R_style_DeviceDefault_ButtonBar_AlertDialog : Int32 = 16974288

///|
/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_Light_ButtonBar>
pub const R_style_DeviceDefault_Light_ButtonBar : Int32 = 16974290

///|
/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_Light_ButtonBar_AlertDialog>
pub const R_style_DeviceDefault_Light_ButtonBar_AlertDialog : Int32 = 16974291

///|
/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_Light_SegmentedButton>
pub const R_style_DeviceDefault_Light_SegmentedButton : Int32 = 16974292

///|
/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_SegmentedButton>
pub const R_style_DeviceDefault_SegmentedButton : Int32 = 16974289

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Holo_ButtonBar>
pub const R_style_Holo_ButtonBar : Int32 = 16974053

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Holo_ButtonBar_AlertDialog>
pub const R_style_Holo_ButtonBar_AlertDialog : Int32 = 16974055

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Holo_Light_ButtonBar>
pub const R_style_Holo_Light_ButtonBar : Int32 = 16974054

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Holo_Light_ButtonBar_AlertDialog>
pub const R_style_Holo_Light_ButtonBar_AlertDialog : Int32 = 16974056

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Holo_Light_SegmentedButton>
pub const R_style_Holo_Light_SegmentedButton : Int32 = 16974058

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Holo_SegmentedButton>
pub const R_style_Holo_SegmentedButton : Int32 = 16974057

///|
/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton>
pub const R_style_MediaButton : Int32 = 16973879

///|
/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Ffwd>
pub const R_style_MediaButton_Ffwd : Int32 = 16973883

///|
/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Next>
pub const R_style_MediaButton_Next : Int32 = 16973881

///|
/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Pause>
pub const R_style_MediaButton_Pause : Int32 = 16973885

///|
/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Play>
pub const R_style_MediaButton_Play : Int32 = 16973882

///|
/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Previous>
pub const R_style_MediaButton_Previous : Int32 = 16973880

///|
/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Rew>
pub const R_style_MediaButton_Rew : Int32 = 16973884

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance>
pub const R_style_TextAppearance : Int32 = 16973886

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault>
pub const R_style_TextAppearance_DeviceDefault : Int32 = 16974253

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_DialogWindowTitle>
pub const R_style_TextAppearance_DeviceDefault_DialogWindowTitle : Int32 = 16974264

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Headline>
pub const R_style_TextAppearance_DeviceDefault_Headline : Int32 = 16974565

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Inverse : Int32 = 16974254

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Large>
pub const R_style_TextAppearance_DeviceDefault_Large : Int32 = 16974255

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Large_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Large_Inverse : Int32 = 16974256

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Medium>
pub const R_style_TextAppearance_DeviceDefault_Medium : Int32 = 16974257

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Medium_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Medium_Inverse : Int32 = 16974258

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_SearchResult_Subtitle>
pub const R_style_TextAppearance_DeviceDefault_SearchResult_Subtitle : Int32 = 16974262

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_SearchResult_Title>
pub const R_style_TextAppearance_DeviceDefault_SearchResult_Title : Int32 = 16974261

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Small>
pub const R_style_TextAppearance_DeviceDefault_Small : Int32 = 16974259

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Small_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Small_Inverse : Int32 = 16974260

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget>
pub const R_style_TextAppearance_DeviceDefault_Widget : Int32 = 16974265

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Menu>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Menu : Int32 = 16974286

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle : Int32 = 16974279

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle_Inverse : Int32 = 16974283

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Title>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Title : Int32 = 16974278

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Title_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Title_Inverse : Int32 = 16974282

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle : Int32 = 16974281

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle_Inverse : Int32 = 16974285

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Title>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Title : Int32 = 16974280

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Title_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Title_Inverse : Int32 = 16974284

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_Button>
pub const R_style_TextAppearance_DeviceDefault_Widget_Button : Int32 = 16974266

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_DropDownHint>
pub const R_style_TextAppearance_DeviceDefault_Widget_DropDownHint : Int32 = 16974271

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_DropDownItem>
pub const R_style_TextAppearance_DeviceDefault_Widget_DropDownItem : Int32 = 16974272

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_EditText>
pub const R_style_TextAppearance_DeviceDefault_Widget_EditText : Int32 = 16974274

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_IconMenu_Item>
pub const R_style_TextAppearance_DeviceDefault_Widget_IconMenu_Item : Int32 = 16974267

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_PopupMenu>
pub const R_style_TextAppearance_DeviceDefault_Widget_PopupMenu : Int32 = 16974275

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_DeviceDefault_Widget_PopupMenu_Large : Int32 = 16974276

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_DeviceDefault_Widget_PopupMenu_Small : Int32 = 16974277

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TabWidget>
pub const R_style_TextAppearance_DeviceDefault_Widget_TabWidget : Int32 = 16974268

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TextView>
pub const R_style_TextAppearance_DeviceDefault_Widget_TextView : Int32 = 16974269

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_DeviceDefault_Widget_TextView_PopupMenu : Int32 = 16974270

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_DeviceDefault_Widget_TextView_SpinnerItem : Int32 = 16974273

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_WindowTitle>
pub const R_style_TextAppearance_DeviceDefault_WindowTitle : Int32 = 16974263

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DialogWindowTitle>
pub const R_style_TextAppearance_DialogWindowTitle : Int32 = 16973889

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo>
pub const R_style_TextAppearance_Holo : Int32 = 16974075

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_DialogWindowTitle>
pub const R_style_TextAppearance_Holo_DialogWindowTitle : Int32 = 16974103

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Inverse>
pub const R_style_TextAppearance_Holo_Inverse : Int32 = 16974076

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Large>
pub const R_style_TextAppearance_Holo_Large : Int32 = 16974077

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Large_Inverse>
pub const R_style_TextAppearance_Holo_Large_Inverse : Int32 = 16974078

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Medium>
pub const R_style_TextAppearance_Holo_Medium : Int32 = 16974079

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Medium_Inverse>
pub const R_style_TextAppearance_Holo_Medium_Inverse : Int32 = 16974080

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_SearchResult_Subtitle>
pub const R_style_TextAppearance_Holo_SearchResult_Subtitle : Int32 = 16974084

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_SearchResult_Title>
pub const R_style_TextAppearance_Holo_SearchResult_Title : Int32 = 16974083

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Small>
pub const R_style_TextAppearance_Holo_Small : Int32 = 16974081

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Small_Inverse>
pub const R_style_TextAppearance_Holo_Small_Inverse : Int32 = 16974082

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget>
pub const R_style_TextAppearance_Holo_Widget : Int32 = 16974085

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Menu>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Menu : Int32 = 16974112

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Subtitle>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Subtitle : Int32 = 16974099

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Subtitle_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Subtitle_Inverse : Int32 = 16974109

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Title>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Title : Int32 = 16974098

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Title_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Title_Inverse : Int32 = 16974108

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Subtitle>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Subtitle : Int32 = 16974101

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Subtitle_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Subtitle_Inverse : Int32 = 16974111

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Title>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Title : Int32 = 16974100

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Title_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Title_Inverse : Int32 = 16974110

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_Button>
pub const R_style_TextAppearance_Holo_Widget_Button : Int32 = 16974086

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_DropDownHint>
pub const R_style_TextAppearance_Holo_Widget_DropDownHint : Int32 = 16974091

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_DropDownItem>
pub const R_style_TextAppearance_Holo_Widget_DropDownItem : Int32 = 16974092

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_EditText>
pub const R_style_TextAppearance_Holo_Widget_EditText : Int32 = 16974094

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_IconMenu_Item>
pub const R_style_TextAppearance_Holo_Widget_IconMenu_Item : Int32 = 16974087

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_PopupMenu>
pub const R_style_TextAppearance_Holo_Widget_PopupMenu : Int32 = 16974095

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_Holo_Widget_PopupMenu_Large : Int32 = 16974096

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_Holo_Widget_PopupMenu_Small : Int32 = 16974097

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TabWidget>
pub const R_style_TextAppearance_Holo_Widget_TabWidget : Int32 = 16974088

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TextView>
pub const R_style_TextAppearance_Holo_Widget_TextView : Int32 = 16974089

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_Holo_Widget_TextView_PopupMenu : Int32 = 16974090

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_Holo_Widget_TextView_SpinnerItem : Int32 = 16974093

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_WindowTitle>
pub const R_style_TextAppearance_Holo_WindowTitle : Int32 = 16974102

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Inverse>
pub const R_style_TextAppearance_Inverse : Int32 = 16973887

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Large>
pub const R_style_TextAppearance_Large : Int32 = 16973890

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Large_Inverse>
pub const R_style_TextAppearance_Large_Inverse : Int32 = 16973891

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material>
pub const R_style_TextAppearance_Material : Int32 = 16974317

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Body1>
pub const R_style_TextAppearance_Material_Body1 : Int32 = 16974320

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Body2>
pub const R_style_TextAppearance_Material_Body2 : Int32 = 16974319

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Button>
pub const R_style_TextAppearance_Material_Button : Int32 = 16974318

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Caption>
pub const R_style_TextAppearance_Material_Caption : Int32 = 16974321

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_DialogWindowTitle>
pub const R_style_TextAppearance_Material_DialogWindowTitle : Int32 = 16974322

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display1>
pub const R_style_TextAppearance_Material_Display1 : Int32 = 16974326

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display2>
pub const R_style_TextAppearance_Material_Display2 : Int32 = 16974325

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display3>
pub const R_style_TextAppearance_Material_Display3 : Int32 = 16974324

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display4>
pub const R_style_TextAppearance_Material_Display4 : Int32 = 16974323

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Headline>
pub const R_style_TextAppearance_Material_Headline : Int32 = 16974327

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Inverse>
pub const R_style_TextAppearance_Material_Inverse : Int32 = 16974328

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Large>
pub const R_style_TextAppearance_Material_Large : Int32 = 16974329

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Large_Inverse>
pub const R_style_TextAppearance_Material_Large_Inverse : Int32 = 16974330

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Medium>
pub const R_style_TextAppearance_Material_Medium : Int32 = 16974331

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Medium_Inverse>
pub const R_style_TextAppearance_Material_Medium_Inverse : Int32 = 16974332

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Menu>
pub const R_style_TextAppearance_Material_Menu : Int32 = 16974333

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification>
pub const R_style_TextAppearance_Material_Notification : Int32 = 16974334

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Emphasis>
pub const R_style_TextAppearance_Material_Notification_Emphasis : Int32 = 16974335

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Info>
pub const R_style_TextAppearance_Material_Notification_Info : Int32 = 16974336

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Line2>
pub const R_style_TextAppearance_Material_Notification_Line2 : Int32 = 16974337

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Time>
pub const R_style_TextAppearance_Material_Notification_Time : Int32 = 16974338

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Title>
pub const R_style_TextAppearance_Material_Notification_Title : Int32 = 16974339

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_SearchResult_Subtitle>
pub const R_style_TextAppearance_Material_SearchResult_Subtitle : Int32 = 16974340

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_SearchResult_Title>
pub const R_style_TextAppearance_Material_SearchResult_Title : Int32 = 16974341

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Small>
pub const R_style_TextAppearance_Material_Small : Int32 = 16974342

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Small_Inverse>
pub const R_style_TextAppearance_Material_Small_Inverse : Int32 = 16974343

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Subhead>
pub const R_style_TextAppearance_Material_Subhead : Int32 = 16974344

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Title>
pub const R_style_TextAppearance_Material_Title : Int32 = 16974345

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget>
pub const R_style_TextAppearance_Material_Widget : Int32 = 16974347

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Menu>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Menu : Int32 = 16974348

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Subtitle>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Subtitle : Int32 = 16974349

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Subtitle_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Subtitle_Inverse : Int32 = 16974350

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Title>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Title : Int32 = 16974351

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Title_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Title_Inverse : Int32 = 16974352

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Subtitle>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Subtitle : Int32 = 16974353

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Subtitle_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Subtitle_Inverse : Int32 = 16974354

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Title>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Title : Int32 = 16974355

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Title_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Title_Inverse : Int32 = 16974356

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button>
pub const R_style_TextAppearance_Material_Widget_Button : Int32 = 16974357

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button_Borderless_Colored>
pub const R_style_TextAppearance_Material_Widget_Button_Borderless_Colored : Int32 = 16974559

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button_Colored>
pub const R_style_TextAppearance_Material_Widget_Button_Colored : Int32 = 16974558

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button_Inverse>
pub const R_style_TextAppearance_Material_Widget_Button_Inverse : Int32 = 16974548

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_DropDownHint>
pub const R_style_TextAppearance_Material_Widget_DropDownHint : Int32 = 16974358

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_DropDownItem>
pub const R_style_TextAppearance_Material_Widget_DropDownItem : Int32 = 16974359

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_EditText>
pub const R_style_TextAppearance_Material_Widget_EditText : Int32 = 16974360

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_IconMenu_Item>
pub const R_style_TextAppearance_Material_Widget_IconMenu_Item : Int32 = 16974361

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_PopupMenu>
pub const R_style_TextAppearance_Material_Widget_PopupMenu : Int32 = 16974362

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_Material_Widget_PopupMenu_Large : Int32 = 16974363

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_Material_Widget_PopupMenu_Small : Int32 = 16974364

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TabWidget>
pub const R_style_TextAppearance_Material_Widget_TabWidget : Int32 = 16974365

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TextView>
pub const R_style_TextAppearance_Material_Widget_TextView : Int32 = 16974366

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_Material_Widget_TextView_PopupMenu : Int32 = 16974367

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_Material_Widget_TextView_SpinnerItem : Int32 = 16974368

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Toolbar_Subtitle>
pub const R_style_TextAppearance_Material_Widget_Toolbar_Subtitle : Int32 = 16974369

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Toolbar_Title>
pub const R_style_TextAppearance_Material_Widget_Toolbar_Title : Int32 = 16974370

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_WindowTitle>
pub const R_style_TextAppearance_Material_WindowTitle : Int32 = 16974346

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Medium>
pub const R_style_TextAppearance_Medium : Int32 = 16973892

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Medium_Inverse>
pub const R_style_TextAppearance_Medium_Inverse : Int32 = 16973893

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Small>
pub const R_style_TextAppearance_Small : Int32 = 16973894

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Small_Inverse>
pub const R_style_TextAppearance_Small_Inverse : Int32 = 16973895

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_EventContent>
pub const R_style_TextAppearance_StatusBar_EventContent : Int32 = 16973927

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_EventContent_Title>
pub const R_style_TextAppearance_StatusBar_EventContent_Title : Int32 = 16973928

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_Icon>
pub const R_style_TextAppearance_StatusBar_Icon : Int32 = 16973926

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_Title>
pub const R_style_TextAppearance_StatusBar_Title : Int32 = 16973925

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_SuggestionHighlight>
pub const R_style_TextAppearance_SuggestionHighlight : Int32 = 16974104

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Theme>
pub const R_style_TextAppearance_Theme : Int32 = 16973888

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Theme_Dialog>
pub const R_style_TextAppearance_Theme_Dialog : Int32 = 16973896

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget>
pub const R_style_TextAppearance_Widget : Int32 = 16973897

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_Button>
pub const R_style_TextAppearance_Widget_Button : Int32 = 16973898

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_DropDownHint>
pub const R_style_TextAppearance_Widget_DropDownHint : Int32 = 16973904

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_DropDownItem>
pub const R_style_TextAppearance_Widget_DropDownItem : Int32 = 16973905

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_EditText>
pub const R_style_TextAppearance_Widget_EditText : Int32 = 16973900

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_IconMenu_Item>
pub const R_style_TextAppearance_Widget_IconMenu_Item : Int32 = 16973899

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_Widget_PopupMenu_Large : Int32 = 16973952

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_Widget_PopupMenu_Small : Int32 = 16973953

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TabWidget>
pub const R_style_TextAppearance_Widget_TabWidget : Int32 = 16973901

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TextView>
pub const R_style_TextAppearance_Widget_TextView : Int32 = 16973902

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_Widget_TextView_PopupMenu : Int32 = 16973903

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_Widget_TextView_SpinnerItem : Int32 = 16973906

///|
/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_WindowTitle>
pub const R_style_TextAppearance_WindowTitle : Int32 = 16973907

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme>
pub const R_style_Theme : Int32 = 16973829

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay>
pub const R_style_ThemeOverlay : Int32 = 16974407

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_DeviceDefault_Accent_DayNight>
pub const R_style_ThemeOverlay_DeviceDefault_Accent_DayNight : Int32 = 16974564

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material>
pub const R_style_ThemeOverlay_Material : Int32 = 16974408

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_ActionBar>
pub const R_style_ThemeOverlay_Material_ActionBar : Int32 = 16974409

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dark>
pub const R_style_ThemeOverlay_Material_Dark : Int32 = 16974411

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dark_ActionBar>
pub const R_style_ThemeOverlay_Material_Dark_ActionBar : Int32 = 16974412

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dialog>
pub const R_style_ThemeOverlay_Material_Dialog : Int32 = 16974550

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dialog_Alert>
pub const R_style_ThemeOverlay_Material_Dialog_Alert : Int32 = 16974551

///|
/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Light>
pub const R_style_ThemeOverlay_Material_Light : Int32 = 16974410

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Black>
pub const R_style_Theme_Black : Int32 = 16973832

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Black_NoTitleBar>
pub const R_style_Theme_Black_NoTitleBar : Int32 = 16973833

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Black_NoTitleBar_Fullscreen>
pub const R_style_Theme_Black_NoTitleBar_Fullscreen : Int32 = 16973834

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault>
pub const R_style_Theme_DeviceDefault : Int32 = 16974120

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_DayNight>
pub const R_style_Theme_DeviceDefault_DayNight : Int32 = 16974563

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog>
pub const R_style_Theme_DeviceDefault_Dialog : Int32 = 16974126

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_DialogWhenLarge>
pub const R_style_Theme_DeviceDefault_DialogWhenLarge : Int32 = 16974134

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_DeviceDefault_DialogWhenLarge_NoActionBar : Int32 = 16974135

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_Alert>
pub const R_style_Theme_DeviceDefault_Dialog_Alert : Int32 = 16974545

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_MinWidth>
pub const R_style_Theme_DeviceDefault_Dialog_MinWidth : Int32 = 16974127

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_NoActionBar>
pub const R_style_Theme_DeviceDefault_Dialog_NoActionBar : Int32 = 16974128

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_DeviceDefault_Dialog_NoActionBar_MinWidth : Int32 = 16974129

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_InputMethod>
pub const R_style_Theme_DeviceDefault_InputMethod : Int32 = 16974142

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light>
pub const R_style_Theme_DeviceDefault_Light : Int32 = 16974123

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_DarkActionBar>
pub const R_style_Theme_DeviceDefault_Light_DarkActionBar : Int32 = 16974143

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog>
pub const R_style_Theme_DeviceDefault_Light_Dialog : Int32 = 16974130

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_DialogWhenLarge>
pub const R_style_Theme_DeviceDefault_Light_DialogWhenLarge : Int32 = 16974136

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_DeviceDefault_Light_DialogWhenLarge_NoActionBar : Int32 = 16974137

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_Alert>
pub const R_style_Theme_DeviceDefault_Light_Dialog_Alert : Int32 = 16974546

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_MinWidth>
pub const R_style_Theme_DeviceDefault_Light_Dialog_MinWidth : Int32 = 16974131

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_NoActionBar>
pub const R_style_Theme_DeviceDefault_Light_Dialog_NoActionBar : Int32 = 16974132

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_DeviceDefault_Light_Dialog_NoActionBar_MinWidth : Int32 = 16974133

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar : Int32 = 16974124

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar_Fullscreen>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar_Fullscreen : Int32 = 16974125

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar_Overscan>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar_Overscan : Int32 = 16974304

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar_TranslucentDecor>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar_TranslucentDecor : Int32 = 16974308

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Panel>
pub const R_style_Theme_DeviceDefault_Light_Panel : Int32 = 16974139

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar>
pub const R_style_Theme_DeviceDefault_NoActionBar : Int32 = 16974121

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar_Fullscreen>
pub const R_style_Theme_DeviceDefault_NoActionBar_Fullscreen : Int32 = 16974122

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar_Overscan>
pub const R_style_Theme_DeviceDefault_NoActionBar_Overscan : Int32 = 16974303

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar_TranslucentDecor>
pub const R_style_Theme_DeviceDefault_NoActionBar_TranslucentDecor : Int32 = 16974307

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Panel>
pub const R_style_Theme_DeviceDefault_Panel : Int32 = 16974138

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Settings>
pub const R_style_Theme_DeviceDefault_Settings : Int32 = 16974371

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Wallpaper>
pub const R_style_Theme_DeviceDefault_Wallpaper : Int32 = 16974140

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Wallpaper_NoTitleBar>
pub const R_style_Theme_DeviceDefault_Wallpaper_NoTitleBar : Int32 = 16974141

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Dialog>
pub const R_style_Theme_Dialog : Int32 = 16973835

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo>
pub const R_style_Theme_Holo : Int32 = 16973931

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog>
pub const R_style_Theme_Holo_Dialog : Int32 = 16973935

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_DialogWhenLarge>
pub const R_style_Theme_Holo_DialogWhenLarge : Int32 = 16973943

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Holo_DialogWhenLarge_NoActionBar : Int32 = 16973944

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog_MinWidth>
pub const R_style_Theme_Holo_Dialog_MinWidth : Int32 = 16973936

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog_NoActionBar>
pub const R_style_Theme_Holo_Dialog_NoActionBar : Int32 = 16973937

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Holo_Dialog_NoActionBar_MinWidth : Int32 = 16973938

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_InputMethod>
pub const R_style_Theme_Holo_InputMethod : Int32 = 16973951

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light>
pub const R_style_Theme_Holo_Light : Int32 = 16973934

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_DarkActionBar>
pub const R_style_Theme_Holo_Light_DarkActionBar : Int32 = 16974105

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog>
pub const R_style_Theme_Holo_Light_Dialog : Int32 = 16973939

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_DialogWhenLarge>
pub const R_style_Theme_Holo_Light_DialogWhenLarge : Int32 = 16973945

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Holo_Light_DialogWhenLarge_NoActionBar : Int32 = 16973946

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog_MinWidth>
pub const R_style_Theme_Holo_Light_Dialog_MinWidth : Int32 = 16973940

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog_NoActionBar>
pub const R_style_Theme_Holo_Light_Dialog_NoActionBar : Int32 = 16973941

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Holo_Light_Dialog_NoActionBar_MinWidth : Int32 = 16973942

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar>
pub const R_style_Theme_Holo_Light_NoActionBar : Int32 = 16974064

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar_Fullscreen>
pub const R_style_Theme_Holo_Light_NoActionBar_Fullscreen : Int32 = 16974065

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar_Overscan>
pub const R_style_Theme_Holo_Light_NoActionBar_Overscan : Int32 = 16974302

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Holo_Light_NoActionBar_TranslucentDecor : Int32 = 16974306

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Panel>
pub const R_style_Theme_Holo_Light_Panel : Int32 = 16973948

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar>
pub const R_style_Theme_Holo_NoActionBar : Int32 = 16973932

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar_Fullscreen>
pub const R_style_Theme_Holo_NoActionBar_Fullscreen : Int32 = 16973933

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar_Overscan>
pub const R_style_Theme_Holo_NoActionBar_Overscan : Int32 = 16974301

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Holo_NoActionBar_TranslucentDecor : Int32 = 16974305

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Panel>
pub const R_style_Theme_Holo_Panel : Int32 = 16973947

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Wallpaper>
pub const R_style_Theme_Holo_Wallpaper : Int32 = 16973949

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Wallpaper_NoTitleBar>
pub const R_style_Theme_Holo_Wallpaper_NoTitleBar : Int32 = 16973950

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_InputMethod>
pub const R_style_Theme_InputMethod : Int32 = 16973908

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light>
pub const R_style_Theme_Light : Int32 = 16973836

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_NoTitleBar>
pub const R_style_Theme_Light_NoTitleBar : Int32 = 16973837

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_NoTitleBar_Fullscreen>
pub const R_style_Theme_Light_NoTitleBar_Fullscreen : Int32 = 16973838

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_Panel>
pub const R_style_Theme_Light_Panel : Int32 = 16973914

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_WallpaperSettings>
pub const R_style_Theme_Light_WallpaperSettings : Int32 = 16973922

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material>
pub const R_style_Theme_Material : Int32 = 16974372

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog>
pub const R_style_Theme_Material_Dialog : Int32 = 16974373

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_DialogWhenLarge>
pub const R_style_Theme_Material_DialogWhenLarge : Int32 = 16974379

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Material_DialogWhenLarge_NoActionBar : Int32 = 16974380

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_Alert>
pub const R_style_Theme_Material_Dialog_Alert : Int32 = 16974374

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_MinWidth>
pub const R_style_Theme_Material_Dialog_MinWidth : Int32 = 16974375

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_NoActionBar>
pub const R_style_Theme_Material_Dialog_NoActionBar : Int32 = 16974376

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Material_Dialog_NoActionBar_MinWidth : Int32 = 16974377

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_Presentation>
pub const R_style_Theme_Material_Dialog_Presentation : Int32 = 16974378

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_InputMethod>
pub const R_style_Theme_Material_InputMethod : Int32 = 16974381

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light>
pub const R_style_Theme_Material_Light : Int32 = 16974391

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DarkActionBar>
pub const R_style_Theme_Material_Light_DarkActionBar : Int32 = 16974392

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog>
pub const R_style_Theme_Material_Light_Dialog : Int32 = 16974393

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DialogWhenLarge>
pub const R_style_Theme_Material_Light_DialogWhenLarge : Int32 = 16974399

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DialogWhenLarge_DarkActionBar>
pub const R_style_Theme_Material_Light_DialogWhenLarge_DarkActionBar : Int32 = 16974552

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Material_Light_DialogWhenLarge_NoActionBar : Int32 = 16974400

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_Alert>
pub const R_style_Theme_Material_Light_Dialog_Alert : Int32 = 16974394

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_MinWidth>
pub const R_style_Theme_Material_Light_Dialog_MinWidth : Int32 = 16974395

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_NoActionBar>
pub const R_style_Theme_Material_Light_Dialog_NoActionBar : Int32 = 16974396

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Material_Light_Dialog_NoActionBar_MinWidth : Int32 = 16974397

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_Presentation>
pub const R_style_Theme_Material_Light_Dialog_Presentation : Int32 = 16974398

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_LightStatusBar>
pub const R_style_Theme_Material_Light_LightStatusBar : Int32 = 16974549

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar>
pub const R_style_Theme_Material_Light_NoActionBar : Int32 = 16974401

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar_Fullscreen>
pub const R_style_Theme_Material_Light_NoActionBar_Fullscreen : Int32 = 16974402

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar_Overscan>
pub const R_style_Theme_Material_Light_NoActionBar_Overscan : Int32 = 16974403

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Material_Light_NoActionBar_TranslucentDecor : Int32 = 16974404

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Panel>
pub const R_style_Theme_Material_Light_Panel : Int32 = 16974405

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Voice>
pub const R_style_Theme_Material_Light_Voice : Int32 = 16974406

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar>
pub const R_style_Theme_Material_NoActionBar : Int32 = 16974382

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar_Fullscreen>
pub const R_style_Theme_Material_NoActionBar_Fullscreen : Int32 = 16974383

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar_Overscan>
pub const R_style_Theme_Material_NoActionBar_Overscan : Int32 = 16974384

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Material_NoActionBar_TranslucentDecor : Int32 = 16974385

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Panel>
pub const R_style_Theme_Material_Panel : Int32 = 16974386

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Settings>
pub const R_style_Theme_Material_Settings : Int32 = 16974387

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Voice>
pub const R_style_Theme_Material_Voice : Int32 = 16974388

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Wallpaper>
pub const R_style_Theme_Material_Wallpaper : Int32 = 16974389

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Wallpaper_NoTitleBar>
pub const R_style_Theme_Material_Wallpaper_NoTitleBar : Int32 = 16974390

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoDisplay>
pub const R_style_Theme_NoDisplay : Int32 = 16973909

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoTitleBar>
pub const R_style_Theme_NoTitleBar : Int32 = 16973830

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoTitleBar_Fullscreen>
pub const R_style_Theme_NoTitleBar_Fullscreen : Int32 = 16973831

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoTitleBar_OverlayActionModes>
pub const R_style_Theme_NoTitleBar_OverlayActionModes : Int32 = 16973930

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Panel>
pub const R_style_Theme_Panel : Int32 = 16973913

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Translucent>
pub const R_style_Theme_Translucent : Int32 = 16973839

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Translucent_NoTitleBar>
pub const R_style_Theme_Translucent_NoTitleBar : Int32 = 16973840

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Translucent_NoTitleBar_Fullscreen>
pub const R_style_Theme_Translucent_NoTitleBar_Fullscreen : Int32 = 16973841

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Wallpaper>
pub const R_style_Theme_Wallpaper : Int32 = 16973918

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_WallpaperSettings>
pub const R_style_Theme_WallpaperSettings : Int32 = 16973921

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Wallpaper_NoTitleBar>
pub const R_style_Theme_Wallpaper_NoTitleBar : Int32 = 16973919

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Wallpaper_NoTitleBar_Fullscreen>
pub const R_style_Theme_Wallpaper_NoTitleBar_Fullscreen : Int32 = 16973920

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Theme_WithActionBar>
pub const R_style_Theme_WithActionBar : Int32 = 16973929

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget>
pub const R_style_Widget : Int32 = 16973842

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_AbsListView>
pub const R_style_Widget_AbsListView : Int32 = 16973843

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar>
pub const R_style_Widget_ActionBar : Int32 = 16973954

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar_TabBar>
pub const R_style_Widget_ActionBar_TabBar : Int32 = 16974068

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar_TabText>
pub const R_style_Widget_ActionBar_TabText : Int32 = 16974067

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar_TabView>
pub const R_style_Widget_ActionBar_TabView : Int32 = 16974066

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionButton>
pub const R_style_Widget_ActionButton : Int32 = 16973956

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionButton_CloseMode>
pub const R_style_Widget_ActionButton_CloseMode : Int32 = 16973960

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionButton_Overflow>
pub const R_style_Widget_ActionButton_Overflow : Int32 = 16973959

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_AutoCompleteTextView>
pub const R_style_Widget_AutoCompleteTextView : Int32 = 16973863

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button>
pub const R_style_Widget_Button : Int32 = 16973844

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button_Inset>
pub const R_style_Widget_Button_Inset : Int32 = 16973845

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button_Small>
pub const R_style_Widget_Button_Small : Int32 = 16973846

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button_Toggle>
pub const R_style_Widget_Button_Toggle : Int32 = 16973847

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CalendarView>
pub const R_style_Widget_CalendarView : Int32 = 16974059

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton>
pub const R_style_Widget_CompoundButton : Int32 = 16973848

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton_CheckBox>
pub const R_style_Widget_CompoundButton_CheckBox : Int32 = 16973849

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton_RadioButton>
pub const R_style_Widget_CompoundButton_RadioButton : Int32 = 16973850

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton_Star>
pub const R_style_Widget_CompoundButton_Star : Int32 = 16973851

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DatePicker>
pub const R_style_Widget_DatePicker : Int32 = 16974062

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault>
pub const R_style_Widget_DeviceDefault : Int32 = 16974144

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar>
pub const R_style_Widget_DeviceDefault_ActionBar : Int32 = 16974187

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_Solid>
pub const R_style_Widget_DeviceDefault_ActionBar_Solid : Int32 = 16974195

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_TabBar>
pub const R_style_Widget_DeviceDefault_ActionBar_TabBar : Int32 = 16974194

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_TabText>
pub const R_style_Widget_DeviceDefault_ActionBar_TabText : Int32 = 16974193

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_TabView>
pub const R_style_Widget_DeviceDefault_ActionBar_TabView : Int32 = 16974192

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton>
pub const R_style_Widget_DeviceDefault_ActionButton : Int32 = 16974182

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton_CloseMode>
pub const R_style_Widget_DeviceDefault_ActionButton_CloseMode : Int32 = 16974186

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton_Overflow>
pub const R_style_Widget_DeviceDefault_ActionButton_Overflow : Int32 = 16974183

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton_TextButton>
pub const R_style_Widget_DeviceDefault_ActionButton_TextButton : Int32 = 16974184

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionMode>
pub const R_style_Widget_DeviceDefault_ActionMode : Int32 = 16974185

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_AutoCompleteTextView>
pub const R_style_Widget_DeviceDefault_AutoCompleteTextView : Int32 = 16974151

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button>
pub const R_style_Widget_DeviceDefault_Button : Int32 = 16974145

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Borderless>
pub const R_style_Widget_DeviceDefault_Button_Borderless : Int32 = 16974188

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Borderless_Colored>
pub const R_style_Widget_DeviceDefault_Button_Borderless_Colored : Int32 = 16974561

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Borderless_Small>
pub const R_style_Widget_DeviceDefault_Button_Borderless_Small : Int32 = 16974149

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Colored>
pub const R_style_Widget_DeviceDefault_Button_Colored : Int32 = 16974560

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Inset>
pub const R_style_Widget_DeviceDefault_Button_Inset : Int32 = 16974147

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Small>
pub const R_style_Widget_DeviceDefault_Button_Small : Int32 = 16974146

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Toggle>
pub const R_style_Widget_DeviceDefault_Button_Toggle : Int32 = 16974148

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CalendarView>
pub const R_style_Widget_DeviceDefault_CalendarView : Int32 = 16974190

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CheckedTextView>
pub const R_style_Widget_DeviceDefault_CheckedTextView : Int32 = 16974299

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CompoundButton_CheckBox>
pub const R_style_Widget_DeviceDefault_CompoundButton_CheckBox : Int32 = 16974152

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CompoundButton_RadioButton>
pub const R_style_Widget_DeviceDefault_CompoundButton_RadioButton : Int32 = 16974169

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CompoundButton_Star>
pub const R_style_Widget_DeviceDefault_CompoundButton_Star : Int32 = 16974173

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_DatePicker>
pub const R_style_Widget_DeviceDefault_DatePicker : Int32 = 16974191

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_DropDownItem>
pub const R_style_Widget_DeviceDefault_DropDownItem : Int32 = 16974177

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_DropDownItem_Spinner>
pub const R_style_Widget_DeviceDefault_DropDownItem_Spinner : Int32 = 16974178

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_EditText>
pub const R_style_Widget_DeviceDefault_EditText : Int32 = 16974154

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ExpandableListView>
pub const R_style_Widget_DeviceDefault_ExpandableListView : Int32 = 16974155

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_FastScroll>
pub const R_style_Widget_DeviceDefault_FastScroll : Int32 = 16974313

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_GridView>
pub const R_style_Widget_DeviceDefault_GridView : Int32 = 16974156

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_HorizontalScrollView>
pub const R_style_Widget_DeviceDefault_HorizontalScrollView : Int32 = 16974171

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ImageButton>
pub const R_style_Widget_DeviceDefault_ImageButton : Int32 = 16974157

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light>
pub const R_style_Widget_DeviceDefault_Light : Int32 = 16974196

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar>
pub const R_style_Widget_DeviceDefault_Light_ActionBar : Int32 = 16974243

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_Solid>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_Solid : Int32 = 16974247

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_Solid_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_Solid_Inverse : Int32 = 16974248

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabBar>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabBar : Int32 = 16974246

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabBar_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabBar_Inverse : Int32 = 16974249

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabText>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabText : Int32 = 16974245

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabText_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabText_Inverse : Int32 = 16974251

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabView>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabView : Int32 = 16974244

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabView_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabView_Inverse : Int32 = 16974250

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionButton>
pub const R_style_Widget_DeviceDefault_Light_ActionButton : Int32 = 16974239

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionButton_CloseMode>
pub const R_style_Widget_DeviceDefault_Light_ActionButton_CloseMode : Int32 = 16974242

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionButton_Overflow>
pub const R_style_Widget_DeviceDefault_Light_ActionButton_Overflow : Int32 = 16974240

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionMode>
pub const R_style_Widget_DeviceDefault_Light_ActionMode : Int32 = 16974241

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionMode_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionMode_Inverse : Int32 = 16974252

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_AutoCompleteTextView>
pub const R_style_Widget_DeviceDefault_Light_AutoCompleteTextView : Int32 = 16974203

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button>
pub const R_style_Widget_DeviceDefault_Light_Button : Int32 = 16974197

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Borderless_Small>
pub const R_style_Widget_DeviceDefault_Light_Button_Borderless_Small : Int32 = 16974201

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Inset>
pub const R_style_Widget_DeviceDefault_Light_Button_Inset : Int32 = 16974199

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Small>
pub const R_style_Widget_DeviceDefault_Light_Button_Small : Int32 = 16974198

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Toggle>
pub const R_style_Widget_DeviceDefault_Light_Button_Toggle : Int32 = 16974200

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CalendarView>
pub const R_style_Widget_DeviceDefault_Light_CalendarView : Int32 = 16974238

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CheckedTextView>
pub const R_style_Widget_DeviceDefault_Light_CheckedTextView : Int32 = 16974300

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CompoundButton_CheckBox>
pub const R_style_Widget_DeviceDefault_Light_CompoundButton_CheckBox : Int32 = 16974204

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CompoundButton_RadioButton>
pub const R_style_Widget_DeviceDefault_Light_CompoundButton_RadioButton : Int32 = 16974224

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CompoundButton_Star>
pub const R_style_Widget_DeviceDefault_Light_CompoundButton_Star : Int32 = 16974228

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_DropDownItem>
pub const R_style_Widget_DeviceDefault_Light_DropDownItem : Int32 = 16974232

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_DropDownItem_Spinner>
pub const R_style_Widget_DeviceDefault_Light_DropDownItem_Spinner : Int32 = 16974233

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_EditText>
pub const R_style_Widget_DeviceDefault_Light_EditText : Int32 = 16974206

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ExpandableListView>
pub const R_style_Widget_DeviceDefault_Light_ExpandableListView : Int32 = 16974207

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_FastScroll>
pub const R_style_Widget_DeviceDefault_Light_FastScroll : Int32 = 16974315

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_GridView>
pub const R_style_Widget_DeviceDefault_Light_GridView : Int32 = 16974208

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_HorizontalScrollView>
pub const R_style_Widget_DeviceDefault_Light_HorizontalScrollView : Int32 = 16974226

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ImageButton>
pub const R_style_Widget_DeviceDefault_Light_ImageButton : Int32 = 16974209

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ListPopupWindow>
pub const R_style_Widget_DeviceDefault_Light_ListPopupWindow : Int32 = 16974235

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ListView>
pub const R_style_Widget_DeviceDefault_Light_ListView : Int32 = 16974210

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ListView_DropDown>
pub const R_style_Widget_DeviceDefault_Light_ListView_DropDown : Int32 = 16974205

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_MediaRouteButton>
pub const R_style_Widget_DeviceDefault_Light_MediaRouteButton : Int32 = 16974296

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_PopupMenu>
pub const R_style_Widget_DeviceDefault_Light_PopupMenu : Int32 = 16974236

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_PopupWindow>
pub const R_style_Widget_DeviceDefault_Light_PopupWindow : Int32 = 16974211

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar : Int32 = 16974212

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Horizontal>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Horizontal : Int32 = 16974213

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Inverse : Int32 = 16974217

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Large>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Large : Int32 = 16974216

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Large_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Large_Inverse : Int32 = 16974219

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Small>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Small : Int32 = 16974214

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Small_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Small_Inverse : Int32 = 16974218

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Small_Title>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Small_Title : Int32 = 16974215

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_RatingBar>
pub const R_style_Widget_DeviceDefault_Light_RatingBar : Int32 = 16974221

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_RatingBar_Indicator>
pub const R_style_Widget_DeviceDefault_Light_RatingBar_Indicator : Int32 = 16974222

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_RatingBar_Small>
pub const R_style_Widget_DeviceDefault_Light_RatingBar_Small : Int32 = 16974223

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ScrollView>
pub const R_style_Widget_DeviceDefault_Light_ScrollView : Int32 = 16974225

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_SeekBar>
pub const R_style_Widget_DeviceDefault_Light_SeekBar : Int32 = 16974220

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Spinner>
pub const R_style_Widget_DeviceDefault_Light_Spinner : Int32 = 16974227

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_StackView>
pub const R_style_Widget_DeviceDefault_Light_StackView : Int32 = 16974316

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Tab>
pub const R_style_Widget_DeviceDefault_Light_Tab : Int32 = 16974237

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_TabWidget>
pub const R_style_Widget_DeviceDefault_Light_TabWidget : Int32 = 16974229

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_TextView>
pub const R_style_Widget_DeviceDefault_Light_TextView : Int32 = 16974202

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_TextView_SpinnerItem>
pub const R_style_Widget_DeviceDefault_Light_TextView_SpinnerItem : Int32 = 16974234

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_WebTextView>
pub const R_style_Widget_DeviceDefault_Light_WebTextView : Int32 = 16974230

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_WebView>
pub const R_style_Widget_DeviceDefault_Light_WebView : Int32 = 16974231

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ListPopupWindow>
pub const R_style_Widget_DeviceDefault_ListPopupWindow : Int32 = 16974180

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ListView>
pub const R_style_Widget_DeviceDefault_ListView : Int32 = 16974158

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ListView_DropDown>
pub const R_style_Widget_DeviceDefault_ListView_DropDown : Int32 = 16974153

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_MediaRouteButton>
pub const R_style_Widget_DeviceDefault_MediaRouteButton : Int32 = 16974295

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_PopupMenu>
pub const R_style_Widget_DeviceDefault_PopupMenu : Int32 = 16974181

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_PopupWindow>
pub const R_style_Widget_DeviceDefault_PopupWindow : Int32 = 16974159

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar>
pub const R_style_Widget_DeviceDefault_ProgressBar : Int32 = 16974160

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Horizontal>
pub const R_style_Widget_DeviceDefault_ProgressBar_Horizontal : Int32 = 16974161

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Large>
pub const R_style_Widget_DeviceDefault_ProgressBar_Large : Int32 = 16974164

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Small>
pub const R_style_Widget_DeviceDefault_ProgressBar_Small : Int32 = 16974162

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Small_Title>
pub const R_style_Widget_DeviceDefault_ProgressBar_Small_Title : Int32 = 16974163

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_RatingBar>
pub const R_style_Widget_DeviceDefault_RatingBar : Int32 = 16974166

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_RatingBar_Indicator>
pub const R_style_Widget_DeviceDefault_RatingBar_Indicator : Int32 = 16974167

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_RatingBar_Small>
pub const R_style_Widget_DeviceDefault_RatingBar_Small : Int32 = 16974168

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ScrollView>
pub const R_style_Widget_DeviceDefault_ScrollView : Int32 = 16974170

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_SeekBar>
pub const R_style_Widget_DeviceDefault_SeekBar : Int32 = 16974165

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Spinner>
pub const R_style_Widget_DeviceDefault_Spinner : Int32 = 16974172

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_StackView>
pub const R_style_Widget_DeviceDefault_StackView : Int32 = 16974314

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Tab>
pub const R_style_Widget_DeviceDefault_Tab : Int32 = 16974189

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_TabWidget>
pub const R_style_Widget_DeviceDefault_TabWidget : Int32 = 16974174

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_TextView>
pub const R_style_Widget_DeviceDefault_TextView : Int32 = 16974150

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_TextView_SpinnerItem>
pub const R_style_Widget_DeviceDefault_TextView_SpinnerItem : Int32 = 16974179

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_WebTextView>
pub const R_style_Widget_DeviceDefault_WebTextView : Int32 = 16974175

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_WebView>
pub const R_style_Widget_DeviceDefault_WebView : Int32 = 16974176

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DropDownItem>
pub const R_style_Widget_DropDownItem : Int32 = 16973867

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DropDownItem_Spinner>
pub const R_style_Widget_DropDownItem_Spinner : Int32 = 16973868

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_EditText>
pub const R_style_Widget_EditText : Int32 = 16973859

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ExpandableListView>
pub const R_style_Widget_ExpandableListView : Int32 = 16973860

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_FastScroll>
pub const R_style_Widget_FastScroll : Int32 = 16974309

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_FragmentBreadCrumbs>
pub const R_style_Widget_FragmentBreadCrumbs : Int32 = 16973961

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Gallery>
pub const R_style_Widget_Gallery : Int32 = 16973877

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_GridView>
pub const R_style_Widget_GridView : Int32 = 16973874

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo>
pub const R_style_Widget_Holo : Int32 = 16973962

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar>
pub const R_style_Widget_Holo_ActionBar : Int32 = 16974004

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_Solid>
pub const R_style_Widget_Holo_ActionBar_Solid : Int32 = 16974113

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_TabBar>
pub const R_style_Widget_Holo_ActionBar_TabBar : Int32 = 16974071

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_TabText>
pub const R_style_Widget_Holo_ActionBar_TabText : Int32 = 16974070

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_TabView>
pub const R_style_Widget_Holo_ActionBar_TabView : Int32 = 16974069

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton>
pub const R_style_Widget_Holo_ActionButton : Int32 = 16973999

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton_CloseMode>
pub const R_style_Widget_Holo_ActionButton_CloseMode : Int32 = 16974003

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton_Overflow>
pub const R_style_Widget_Holo_ActionButton_Overflow : Int32 = 16974000

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton_TextButton>
pub const R_style_Widget_Holo_ActionButton_TextButton : Int32 = 16974001

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionMode>
pub const R_style_Widget_Holo_ActionMode : Int32 = 16974002

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_AutoCompleteTextView>
pub const R_style_Widget_Holo_AutoCompleteTextView : Int32 = 16973968

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button>
pub const R_style_Widget_Holo_Button : Int32 = 16973963

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Borderless>
pub const R_style_Widget_Holo_Button_Borderless : Int32 = 16974050

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Borderless_Small>
pub const R_style_Widget_Holo_Button_Borderless_Small : Int32 = 16974106

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Inset>
pub const R_style_Widget_Holo_Button_Inset : Int32 = 16973965

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Small>
pub const R_style_Widget_Holo_Button_Small : Int32 = 16973964

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Toggle>
pub const R_style_Widget_Holo_Button_Toggle : Int32 = 16973966

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CalendarView>
pub const R_style_Widget_Holo_CalendarView : Int32 = 16974060

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CheckedTextView>
pub const R_style_Widget_Holo_CheckedTextView : Int32 = 16974297

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CompoundButton_CheckBox>
pub const R_style_Widget_Holo_CompoundButton_CheckBox : Int32 = 16973969

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CompoundButton_RadioButton>
pub const R_style_Widget_Holo_CompoundButton_RadioButton : Int32 = 16973986

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CompoundButton_Star>
pub const R_style_Widget_Holo_CompoundButton_Star : Int32 = 16973990

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_DatePicker>
pub const R_style_Widget_Holo_DatePicker : Int32 = 16974063

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_DropDownItem>
pub const R_style_Widget_Holo_DropDownItem : Int32 = 16973994

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_DropDownItem_Spinner>
pub const R_style_Widget_Holo_DropDownItem_Spinner : Int32 = 16973995

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_EditText>
pub const R_style_Widget_Holo_EditText : Int32 = 16973971

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ExpandableListView>
pub const R_style_Widget_Holo_ExpandableListView : Int32 = 16973972

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_GridView>
pub const R_style_Widget_Holo_GridView : Int32 = 16973973

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_HorizontalScrollView>
pub const R_style_Widget_Holo_HorizontalScrollView : Int32 = 16973988

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ImageButton>
pub const R_style_Widget_Holo_ImageButton : Int32 = 16973974

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light>
pub const R_style_Widget_Holo_Light : Int32 = 16974005

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar>
pub const R_style_Widget_Holo_Light_ActionBar : Int32 = 16974049

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_Solid>
pub const R_style_Widget_Holo_Light_ActionBar_Solid : Int32 = 16974114

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_Solid_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_Solid_Inverse : Int32 = 16974115

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabBar>
pub const R_style_Widget_Holo_Light_ActionBar_TabBar : Int32 = 16974074

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabBar_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_TabBar_Inverse : Int32 = 16974116

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabText>
pub const R_style_Widget_Holo_Light_ActionBar_TabText : Int32 = 16974073

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabText_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_TabText_Inverse : Int32 = 16974118

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabView>
pub const R_style_Widget_Holo_Light_ActionBar_TabView : Int32 = 16974072

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabView_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_TabView_Inverse : Int32 = 16974117

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionButton>
pub const R_style_Widget_Holo_Light_ActionButton : Int32 = 16974045

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionButton_CloseMode>
pub const R_style_Widget_Holo_Light_ActionButton_CloseMode : Int32 = 16974048

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionButton_Overflow>
pub const R_style_Widget_Holo_Light_ActionButton_Overflow : Int32 = 16974046

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionMode>
pub const R_style_Widget_Holo_Light_ActionMode : Int32 = 16974047

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionMode_Inverse>
pub const R_style_Widget_Holo_Light_ActionMode_Inverse : Int32 = 16974119

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_AutoCompleteTextView>
pub const R_style_Widget_Holo_Light_AutoCompleteTextView : Int32 = 16974011

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button>
pub const R_style_Widget_Holo_Light_Button : Int32 = 16974006

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Borderless_Small>
pub const R_style_Widget_Holo_Light_Button_Borderless_Small : Int32 = 16974107

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Inset>
pub const R_style_Widget_Holo_Light_Button_Inset : Int32 = 16974008

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Small>
pub const R_style_Widget_Holo_Light_Button_Small : Int32 = 16974007

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Toggle>
pub const R_style_Widget_Holo_Light_Button_Toggle : Int32 = 16974009

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CalendarView>
pub const R_style_Widget_Holo_Light_CalendarView : Int32 = 16974061

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CheckedTextView>
pub const R_style_Widget_Holo_Light_CheckedTextView : Int32 = 16974298

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CompoundButton_CheckBox>
pub const R_style_Widget_Holo_Light_CompoundButton_CheckBox : Int32 = 16974012

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CompoundButton_RadioButton>
pub const R_style_Widget_Holo_Light_CompoundButton_RadioButton : Int32 = 16974032

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CompoundButton_Star>
pub const R_style_Widget_Holo_Light_CompoundButton_Star : Int32 = 16974036

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_DropDownItem>
pub const R_style_Widget_Holo_Light_DropDownItem : Int32 = 16974040

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_DropDownItem_Spinner>
pub const R_style_Widget_Holo_Light_DropDownItem_Spinner : Int32 = 16974041

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_EditText>
pub const R_style_Widget_Holo_Light_EditText : Int32 = 16974014

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ExpandableListView>
pub const R_style_Widget_Holo_Light_ExpandableListView : Int32 = 16974015

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_GridView>
pub const R_style_Widget_Holo_Light_GridView : Int32 = 16974016

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_HorizontalScrollView>
pub const R_style_Widget_Holo_Light_HorizontalScrollView : Int32 = 16974034

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ImageButton>
pub const R_style_Widget_Holo_Light_ImageButton : Int32 = 16974017

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ListPopupWindow>
pub const R_style_Widget_Holo_Light_ListPopupWindow : Int32 = 16974043

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ListView>
pub const R_style_Widget_Holo_Light_ListView : Int32 = 16974018

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ListView_DropDown>
pub const R_style_Widget_Holo_Light_ListView_DropDown : Int32 = 16974013

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_MediaRouteButton>
pub const R_style_Widget_Holo_Light_MediaRouteButton : Int32 = 16974294

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_PopupMenu>
pub const R_style_Widget_Holo_Light_PopupMenu : Int32 = 16974044

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_PopupWindow>
pub const R_style_Widget_Holo_Light_PopupWindow : Int32 = 16974019

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar>
pub const R_style_Widget_Holo_Light_ProgressBar : Int32 = 16974020

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Horizontal>
pub const R_style_Widget_Holo_Light_ProgressBar_Horizontal : Int32 = 16974021

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Inverse>
pub const R_style_Widget_Holo_Light_ProgressBar_Inverse : Int32 = 16974025

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Large>
pub const R_style_Widget_Holo_Light_ProgressBar_Large : Int32 = 16974024

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Large_Inverse>
pub const R_style_Widget_Holo_Light_ProgressBar_Large_Inverse : Int32 = 16974027

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Small>
pub const R_style_Widget_Holo_Light_ProgressBar_Small : Int32 = 16974022

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Small_Inverse>
pub const R_style_Widget_Holo_Light_ProgressBar_Small_Inverse : Int32 = 16974026

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Small_Title>
pub const R_style_Widget_Holo_Light_ProgressBar_Small_Title : Int32 = 16974023

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_RatingBar>
pub const R_style_Widget_Holo_Light_RatingBar : Int32 = 16974029

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_RatingBar_Indicator>
pub const R_style_Widget_Holo_Light_RatingBar_Indicator : Int32 = 16974030

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_RatingBar_Small>
pub const R_style_Widget_Holo_Light_RatingBar_Small : Int32 = 16974031

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ScrollView>
pub const R_style_Widget_Holo_Light_ScrollView : Int32 = 16974033

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_SeekBar>
pub const R_style_Widget_Holo_Light_SeekBar : Int32 = 16974028

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Spinner>
pub const R_style_Widget_Holo_Light_Spinner : Int32 = 16974035

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Tab>
pub const R_style_Widget_Holo_Light_Tab : Int32 = 16974052

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_TabWidget>
pub const R_style_Widget_Holo_Light_TabWidget : Int32 = 16974037

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_TextView>
pub const R_style_Widget_Holo_Light_TextView : Int32 = 16974010

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_TextView_SpinnerItem>
pub const R_style_Widget_Holo_Light_TextView_SpinnerItem : Int32 = 16974042

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_WebTextView>
pub const R_style_Widget_Holo_Light_WebTextView : Int32 = 16974038

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_WebView>
pub const R_style_Widget_Holo_Light_WebView : Int32 = 16974039

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ListPopupWindow>
pub const R_style_Widget_Holo_ListPopupWindow : Int32 = 16973997

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ListView>
pub const R_style_Widget_Holo_ListView : Int32 = 16973975

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ListView_DropDown>
pub const R_style_Widget_Holo_ListView_DropDown : Int32 = 16973970

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_MediaRouteButton>
pub const R_style_Widget_Holo_MediaRouteButton : Int32 = 16974293

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_PopupMenu>
pub const R_style_Widget_Holo_PopupMenu : Int32 = 16973998

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_PopupWindow>
pub const R_style_Widget_Holo_PopupWindow : Int32 = 16973976

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar>
pub const R_style_Widget_Holo_ProgressBar : Int32 = 16973977

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Horizontal>
pub const R_style_Widget_Holo_ProgressBar_Horizontal : Int32 = 16973978

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Large>
pub const R_style_Widget_Holo_ProgressBar_Large : Int32 = 16973981

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Small>
pub const R_style_Widget_Holo_ProgressBar_Small : Int32 = 16973979

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Small_Title>
pub const R_style_Widget_Holo_ProgressBar_Small_Title : Int32 = 16973980

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_RatingBar>
pub const R_style_Widget_Holo_RatingBar : Int32 = 16973983

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_RatingBar_Indicator>
pub const R_style_Widget_Holo_RatingBar_Indicator : Int32 = 16973984

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_RatingBar_Small>
pub const R_style_Widget_Holo_RatingBar_Small : Int32 = 16973985

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ScrollView>
pub const R_style_Widget_Holo_ScrollView : Int32 = 16973987

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_SeekBar>
pub const R_style_Widget_Holo_SeekBar : Int32 = 16973982

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Spinner>
pub const R_style_Widget_Holo_Spinner : Int32 = 16973989

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Tab>
pub const R_style_Widget_Holo_Tab : Int32 = 16974051

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_TabWidget>
pub const R_style_Widget_Holo_TabWidget : Int32 = 16973991

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_TextView>
pub const R_style_Widget_Holo_TextView : Int32 = 16973967

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_TextView_SpinnerItem>
pub const R_style_Widget_Holo_TextView_SpinnerItem : Int32 = 16973996

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_WebTextView>
pub const R_style_Widget_Holo_WebTextView : Int32 = 16973992

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_WebView>
pub const R_style_Widget_Holo_WebView : Int32 = 16973993

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ImageButton>
pub const R_style_Widget_ImageButton : Int32 = 16973862

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ImageWell>
pub const R_style_Widget_ImageWell : Int32 = 16973861

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_KeyboardView>
pub const R_style_Widget_KeyboardView : Int32 = 16973911

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListPopupWindow>
pub const R_style_Widget_ListPopupWindow : Int32 = 16973957

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView>
pub const R_style_Widget_ListView : Int32 = 16973870

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView_DropDown>
pub const R_style_Widget_ListView_DropDown : Int32 = 16973872

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView_Menu>
pub const R_style_Widget_ListView_Menu : Int32 = 16973873

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView_White>
pub const R_style_Widget_ListView_White : Int32 = 16973871

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material>
pub const R_style_Widget_Material : Int32 = 16974413

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar>
pub const R_style_Widget_Material_ActionBar : Int32 = 16974414

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_Solid>
pub const R_style_Widget_Material_ActionBar_Solid : Int32 = 16974415

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_TabBar>
pub const R_style_Widget_Material_ActionBar_TabBar : Int32 = 16974416

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_TabText>
pub const R_style_Widget_Material_ActionBar_TabText : Int32 = 16974417

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_TabView>
pub const R_style_Widget_Material_ActionBar_TabView : Int32 = 16974418

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionButton>
pub const R_style_Widget_Material_ActionButton : Int32 = 16974419

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionButton_CloseMode>
pub const R_style_Widget_Material_ActionButton_CloseMode : Int32 = 16974420

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionButton_Overflow>
pub const R_style_Widget_Material_ActionButton_Overflow : Int32 = 16974421

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionMode>
pub const R_style_Widget_Material_ActionMode : Int32 = 16974422

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_AutoCompleteTextView>
pub const R_style_Widget_Material_AutoCompleteTextView : Int32 = 16974423

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button>
pub const R_style_Widget_Material_Button : Int32 = 16974424

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ButtonBar>
pub const R_style_Widget_Material_ButtonBar : Int32 = 16974431

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ButtonBar_AlertDialog>
pub const R_style_Widget_Material_ButtonBar_AlertDialog : Int32 = 16974432

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Borderless>
pub const R_style_Widget_Material_Button_Borderless : Int32 = 16974425

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Borderless_Colored>
pub const R_style_Widget_Material_Button_Borderless_Colored : Int32 = 16974426

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Borderless_Small>
pub const R_style_Widget_Material_Button_Borderless_Small : Int32 = 16974427

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Colored>
pub const R_style_Widget_Material_Button_Colored : Int32 = 16974547

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Inset>
pub const R_style_Widget_Material_Button_Inset : Int32 = 16974428

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Small>
pub const R_style_Widget_Material_Button_Small : Int32 = 16974429

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Toggle>
pub const R_style_Widget_Material_Button_Toggle : Int32 = 16974430

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CalendarView>
pub const R_style_Widget_Material_CalendarView : Int32 = 16974433

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CheckedTextView>
pub const R_style_Widget_Material_CheckedTextView : Int32 = 16974434

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_CheckBox>
pub const R_style_Widget_Material_CompoundButton_CheckBox : Int32 = 16974435

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_RadioButton>
pub const R_style_Widget_Material_CompoundButton_RadioButton : Int32 = 16974436

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_Star>
pub const R_style_Widget_Material_CompoundButton_Star : Int32 = 16974437

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_Switch>
pub const R_style_Widget_Material_CompoundButton_Switch : Int32 = 16974554

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_DatePicker>
pub const R_style_Widget_Material_DatePicker : Int32 = 16974438

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_DropDownItem>
pub const R_style_Widget_Material_DropDownItem : Int32 = 16974439

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_DropDownItem_Spinner>
pub const R_style_Widget_Material_DropDownItem_Spinner : Int32 = 16974440

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_EditText>
pub const R_style_Widget_Material_EditText : Int32 = 16974441

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ExpandableListView>
pub const R_style_Widget_Material_ExpandableListView : Int32 = 16974442

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_FastScroll>
pub const R_style_Widget_Material_FastScroll : Int32 = 16974443

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_GridView>
pub const R_style_Widget_Material_GridView : Int32 = 16974444

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_HorizontalScrollView>
pub const R_style_Widget_Material_HorizontalScrollView : Int32 = 16974445

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ImageButton>
pub const R_style_Widget_Material_ImageButton : Int32 = 16974446

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light>
pub const R_style_Widget_Material_Light : Int32 = 16974478

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar>
pub const R_style_Widget_Material_Light_ActionBar : Int32 = 16974479

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_Solid>
pub const R_style_Widget_Material_Light_ActionBar_Solid : Int32 = 16974480

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_TabBar>
pub const R_style_Widget_Material_Light_ActionBar_TabBar : Int32 = 16974481

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_TabText>
pub const R_style_Widget_Material_Light_ActionBar_TabText : Int32 = 16974482

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_TabView>
pub const R_style_Widget_Material_Light_ActionBar_TabView : Int32 = 16974483

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionButton>
pub const R_style_Widget_Material_Light_ActionButton : Int32 = 16974484

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionButton_CloseMode>
pub const R_style_Widget_Material_Light_ActionButton_CloseMode : Int32 = 16974485

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionButton_Overflow>
pub const R_style_Widget_Material_Light_ActionButton_Overflow : Int32 = 16974486

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionMode>
pub const R_style_Widget_Material_Light_ActionMode : Int32 = 16974487

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_AutoCompleteTextView>
pub const R_style_Widget_Material_Light_AutoCompleteTextView : Int32 = 16974488

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button>
pub const R_style_Widget_Material_Light_Button : Int32 = 16974489

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ButtonBar>
pub const R_style_Widget_Material_Light_ButtonBar : Int32 = 16974496

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ButtonBar_AlertDialog>
pub const R_style_Widget_Material_Light_ButtonBar_AlertDialog : Int32 = 16974497

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Borderless>
pub const R_style_Widget_Material_Light_Button_Borderless : Int32 = 16974490

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Borderless_Colored>
pub const R_style_Widget_Material_Light_Button_Borderless_Colored : Int32 = 16974491

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Borderless_Small>
pub const R_style_Widget_Material_Light_Button_Borderless_Small : Int32 = 16974492

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Inset>
pub const R_style_Widget_Material_Light_Button_Inset : Int32 = 16974493

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Small>
pub const R_style_Widget_Material_Light_Button_Small : Int32 = 16974494

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Toggle>
pub const R_style_Widget_Material_Light_Button_Toggle : Int32 = 16974495

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CalendarView>
pub const R_style_Widget_Material_Light_CalendarView : Int32 = 16974498

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CheckedTextView>
pub const R_style_Widget_Material_Light_CheckedTextView : Int32 = 16974499

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_CheckBox>
pub const R_style_Widget_Material_Light_CompoundButton_CheckBox : Int32 = 16974500

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_RadioButton>
pub const R_style_Widget_Material_Light_CompoundButton_RadioButton : Int32 = 16974501

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_Star>
pub const R_style_Widget_Material_Light_CompoundButton_Star : Int32 = 16974502

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_Switch>
pub const R_style_Widget_Material_Light_CompoundButton_Switch : Int32 = 16974555

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_DatePicker>
pub const R_style_Widget_Material_Light_DatePicker : Int32 = 16974503

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_DropDownItem>
pub const R_style_Widget_Material_Light_DropDownItem : Int32 = 16974504

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_DropDownItem_Spinner>
pub const R_style_Widget_Material_Light_DropDownItem_Spinner : Int32 = 16974505

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_EditText>
pub const R_style_Widget_Material_Light_EditText : Int32 = 16974506

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ExpandableListView>
pub const R_style_Widget_Material_Light_ExpandableListView : Int32 = 16974507

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_FastScroll>
pub const R_style_Widget_Material_Light_FastScroll : Int32 = 16974508

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_GridView>
pub const R_style_Widget_Material_Light_GridView : Int32 = 16974509

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_HorizontalScrollView>
pub const R_style_Widget_Material_Light_HorizontalScrollView : Int32 = 16974510

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ImageButton>
pub const R_style_Widget_Material_Light_ImageButton : Int32 = 16974511

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ListPopupWindow>
pub const R_style_Widget_Material_Light_ListPopupWindow : Int32 = 16974512

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ListView>
pub const R_style_Widget_Material_Light_ListView : Int32 = 16974513

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ListView_DropDown>
pub const R_style_Widget_Material_Light_ListView_DropDown : Int32 = 16974514

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_MediaRouteButton>
pub const R_style_Widget_Material_Light_MediaRouteButton : Int32 = 16974515

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_NumberPicker>
pub const R_style_Widget_Material_Light_NumberPicker : Int32 = 16974557

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_PopupMenu>
pub const R_style_Widget_Material_Light_PopupMenu : Int32 = 16974516

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_PopupMenu_Overflow>
pub const R_style_Widget_Material_Light_PopupMenu_Overflow : Int32 = 16974517

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_PopupWindow>
pub const R_style_Widget_Material_Light_PopupWindow : Int32 = 16974518

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar>
pub const R_style_Widget_Material_Light_ProgressBar : Int32 = 16974519

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Horizontal>
pub const R_style_Widget_Material_Light_ProgressBar_Horizontal : Int32 = 16974520

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Inverse>
pub const R_style_Widget_Material_Light_ProgressBar_Inverse : Int32 = 16974521

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Large>
pub const R_style_Widget_Material_Light_ProgressBar_Large : Int32 = 16974522

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Large_Inverse>
pub const R_style_Widget_Material_Light_ProgressBar_Large_Inverse : Int32 = 16974523

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Small>
pub const R_style_Widget_Material_Light_ProgressBar_Small : Int32 = 16974524

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Small_Inverse>
pub const R_style_Widget_Material_Light_ProgressBar_Small_Inverse : Int32 = 16974525

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Small_Title>
pub const R_style_Widget_Material_Light_ProgressBar_Small_Title : Int32 = 16974526

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_RatingBar>
pub const R_style_Widget_Material_Light_RatingBar : Int32 = 16974527

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_RatingBar_Indicator>
pub const R_style_Widget_Material_Light_RatingBar_Indicator : Int32 = 16974528

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_RatingBar_Small>
pub const R_style_Widget_Material_Light_RatingBar_Small : Int32 = 16974529

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ScrollView>
pub const R_style_Widget_Material_Light_ScrollView : Int32 = 16974530

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_SearchView>
pub const R_style_Widget_Material_Light_SearchView : Int32 = 16974531

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_SeekBar>
pub const R_style_Widget_Material_Light_SeekBar : Int32 = 16974532

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_SegmentedButton>
pub const R_style_Widget_Material_Light_SegmentedButton : Int32 = 16974533

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Spinner>
pub const R_style_Widget_Material_Light_Spinner : Int32 = 16974535

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Spinner_Underlined>
pub const R_style_Widget_Material_Light_Spinner_Underlined : Int32 = 16974536

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_StackView>
pub const R_style_Widget_Material_Light_StackView : Int32 = 16974534

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Tab>
pub const R_style_Widget_Material_Light_Tab : Int32 = 16974537

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TabWidget>
pub const R_style_Widget_Material_Light_TabWidget : Int32 = 16974538

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TextView>
pub const R_style_Widget_Material_Light_TextView : Int32 = 16974539

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TextView_SpinnerItem>
pub const R_style_Widget_Material_Light_TextView_SpinnerItem : Int32 = 16974540

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TimePicker>
pub const R_style_Widget_Material_Light_TimePicker : Int32 = 16974541

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_WebTextView>
pub const R_style_Widget_Material_Light_WebTextView : Int32 = 16974542

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_WebView>
pub const R_style_Widget_Material_Light_WebView : Int32 = 16974543

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ListPopupWindow>
pub const R_style_Widget_Material_ListPopupWindow : Int32 = 16974447

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ListView>
pub const R_style_Widget_Material_ListView : Int32 = 16974448

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ListView_DropDown>
pub const R_style_Widget_Material_ListView_DropDown : Int32 = 16974449

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_MediaRouteButton>
pub const R_style_Widget_Material_MediaRouteButton : Int32 = 16974450

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_NumberPicker>
pub const R_style_Widget_Material_NumberPicker : Int32 = 16974556

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_PopupMenu>
pub const R_style_Widget_Material_PopupMenu : Int32 = 16974451

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_PopupMenu_Overflow>
pub const R_style_Widget_Material_PopupMenu_Overflow : Int32 = 16974452

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_PopupWindow>
pub const R_style_Widget_Material_PopupWindow : Int32 = 16974453

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar>
pub const R_style_Widget_Material_ProgressBar : Int32 = 16974454

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Horizontal>
pub const R_style_Widget_Material_ProgressBar_Horizontal : Int32 = 16974455

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Large>
pub const R_style_Widget_Material_ProgressBar_Large : Int32 = 16974456

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Small>
pub const R_style_Widget_Material_ProgressBar_Small : Int32 = 16974457

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Small_Title>
pub const R_style_Widget_Material_ProgressBar_Small_Title : Int32 = 16974458

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_RatingBar>
pub const R_style_Widget_Material_RatingBar : Int32 = 16974459

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_RatingBar_Indicator>
pub const R_style_Widget_Material_RatingBar_Indicator : Int32 = 16974460

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_RatingBar_Small>
pub const R_style_Widget_Material_RatingBar_Small : Int32 = 16974461

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ScrollView>
pub const R_style_Widget_Material_ScrollView : Int32 = 16974462

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SearchView>
pub const R_style_Widget_Material_SearchView : Int32 = 16974463

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SeekBar>
pub const R_style_Widget_Material_SeekBar : Int32 = 16974464

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SeekBar_Discrete>
pub const R_style_Widget_Material_SeekBar_Discrete : Int32 = 16974553

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SegmentedButton>
pub const R_style_Widget_Material_SegmentedButton : Int32 = 16974465

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Spinner>
pub const R_style_Widget_Material_Spinner : Int32 = 16974467

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Spinner_Underlined>
pub const R_style_Widget_Material_Spinner_Underlined : Int32 = 16974468

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_StackView>
pub const R_style_Widget_Material_StackView : Int32 = 16974466

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Tab>
pub const R_style_Widget_Material_Tab : Int32 = 16974469

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TabWidget>
pub const R_style_Widget_Material_TabWidget : Int32 = 16974470

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TextView>
pub const R_style_Widget_Material_TextView : Int32 = 16974471

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TextView_SpinnerItem>
pub const R_style_Widget_Material_TextView_SpinnerItem : Int32 = 16974472

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TimePicker>
pub const R_style_Widget_Material_TimePicker : Int32 = 16974473

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Toolbar>
pub const R_style_Widget_Material_Toolbar : Int32 = 16974474

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Toolbar_Button_Navigation>
pub const R_style_Widget_Material_Toolbar_Button_Navigation : Int32 = 16974475

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_WebTextView>
pub const R_style_Widget_Material_WebTextView : Int32 = 16974476

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_WebView>
pub const R_style_Widget_Material_WebView : Int32 = 16974477

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_PopupMenu>
pub const R_style_Widget_PopupMenu : Int32 = 16973958

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_PopupWindow>
pub const R_style_Widget_PopupWindow : Int32 = 16973878

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar>
pub const R_style_Widget_ProgressBar : Int32 = 16973852

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Horizontal>
pub const R_style_Widget_ProgressBar_Horizontal : Int32 = 16973855

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Inverse>
pub const R_style_Widget_ProgressBar_Inverse : Int32 = 16973915

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Large>
pub const R_style_Widget_ProgressBar_Large : Int32 = 16973853

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Large_Inverse>
pub const R_style_Widget_ProgressBar_Large_Inverse : Int32 = 16973916

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Small>
pub const R_style_Widget_ProgressBar_Small : Int32 = 16973854

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Small_Inverse>
pub const R_style_Widget_ProgressBar_Small_Inverse : Int32 = 16973917

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_RatingBar>
pub const R_style_Widget_RatingBar : Int32 = 16973857

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ScrollView>
pub const R_style_Widget_ScrollView : Int32 = 16973869

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_SeekBar>
pub const R_style_Widget_SeekBar : Int32 = 16973856

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Spinner>
pub const R_style_Widget_Spinner : Int32 = 16973864

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Spinner_DropDown>
pub const R_style_Widget_Spinner_DropDown : Int32 = 16973955

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_StackView>
pub const R_style_Widget_StackView : Int32 = 16974310

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TabWidget>
pub const R_style_Widget_TabWidget : Int32 = 16973876

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TextView>
pub const R_style_Widget_TextView : Int32 = 16973858

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TextView_PopupMenu>
pub const R_style_Widget_TextView_PopupMenu : Int32 = 16973865

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TextView_SpinnerItem>
pub const R_style_Widget_TextView_SpinnerItem : Int32 = 16973866

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Toolbar>
pub const R_style_Widget_Toolbar : Int32 = 16974311

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Toolbar_Button_Navigation>
pub const R_style_Widget_Toolbar_Button_Navigation : Int32 = 16974312

///|
/// Docs: <https://developer.android.com/reference/android/R.style#Widget_WebView>
pub const R_style_Widget_WebView : Int32 = 16973875

///|
let m_r_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$style", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.style#style()>
pub fn R_style::new() -> R_style {
  let made = m_r_style__new.invoke_new_0()
  match made {
    Some(obj) => R_style::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_style::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_style::cast(obj : T) -> R_style? {
  @JniRuntime.cast(obj.as_jobject())
}
