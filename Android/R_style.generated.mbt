/// Docs: <https://developer.android.com/reference/android/R.style>
/// java: android.R$style
pub struct R_style(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for R_style with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for R_style with from_jobject(obj) {
  R_style(obj)
}

pub impl @JniRuntime.JavaObject for R_style with static_class_name() {
  Some(b"android/R$style")
}

pub impl Eq for R_style with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for R_style with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for R_style with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend R_style with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend R_style with Eq::{equal, not_equal}

pub extend R_style with Hash::{hash_combine, hash}

pub extend R_style with Show::{output, to_string}

pub impl @debug.Debug for R_style with to_repr(self) {
  @debug.Repr::opaque_("R_style", @debug.Repr::literal(self.0.to_string()))
}

pub extend R_style with @debug.Debug::{to_repr}

pub(open) trait IsR_style {
  as_r_style(Self) -> R_style
}

pub impl IsR_style for R_style with as_r_style(self) {
  self
}

pub extend R_style with IsR_style::{as_r_style}

pub impl @JavaLang.IsObject for R_style with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend R_style with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/R.style#Animation>
pub const R_style_Animation : Int = 16973824

/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Activity>
pub const R_style_Animation_Activity : Int = 16973825

/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Dialog>
pub const R_style_Animation_Dialog : Int = 16973826

/// Docs: <https://developer.android.com/reference/android/R.style#Animation_InputMethod>
pub const R_style_Animation_InputMethod : Int = 16973910

/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Toast>
pub const R_style_Animation_Toast : Int = 16973828

/// Docs: <https://developer.android.com/reference/android/R.style#Animation_Translucent>
pub const R_style_Animation_Translucent : Int = 16973827

/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_ButtonBar>
pub const R_style_DeviceDefault_ButtonBar : Int = 16974287

/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_ButtonBar_AlertDialog>
pub const R_style_DeviceDefault_ButtonBar_AlertDialog : Int = 16974288

/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_Light_ButtonBar>
pub const R_style_DeviceDefault_Light_ButtonBar : Int = 16974290

/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_Light_ButtonBar_AlertDialog>
pub const R_style_DeviceDefault_Light_ButtonBar_AlertDialog : Int = 16974291

/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_Light_SegmentedButton>
pub const R_style_DeviceDefault_Light_SegmentedButton : Int = 16974292

/// Docs: <https://developer.android.com/reference/android/R.style#DeviceDefault_SegmentedButton>
pub const R_style_DeviceDefault_SegmentedButton : Int = 16974289

/// Docs: <https://developer.android.com/reference/android/R.style#Holo_ButtonBar>
pub const R_style_Holo_ButtonBar : Int = 16974053

/// Docs: <https://developer.android.com/reference/android/R.style#Holo_ButtonBar_AlertDialog>
pub const R_style_Holo_ButtonBar_AlertDialog : Int = 16974055

/// Docs: <https://developer.android.com/reference/android/R.style#Holo_Light_ButtonBar>
pub const R_style_Holo_Light_ButtonBar : Int = 16974054

/// Docs: <https://developer.android.com/reference/android/R.style#Holo_Light_ButtonBar_AlertDialog>
pub const R_style_Holo_Light_ButtonBar_AlertDialog : Int = 16974056

/// Docs: <https://developer.android.com/reference/android/R.style#Holo_Light_SegmentedButton>
pub const R_style_Holo_Light_SegmentedButton : Int = 16974058

/// Docs: <https://developer.android.com/reference/android/R.style#Holo_SegmentedButton>
pub const R_style_Holo_SegmentedButton : Int = 16974057

/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton>
pub const R_style_MediaButton : Int = 16973879

/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Ffwd>
pub const R_style_MediaButton_Ffwd : Int = 16973883

/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Next>
pub const R_style_MediaButton_Next : Int = 16973881

/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Pause>
pub const R_style_MediaButton_Pause : Int = 16973885

/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Play>
pub const R_style_MediaButton_Play : Int = 16973882

/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Previous>
pub const R_style_MediaButton_Previous : Int = 16973880

/// Docs: <https://developer.android.com/reference/android/R.style#MediaButton_Rew>
pub const R_style_MediaButton_Rew : Int = 16973884

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance>
pub const R_style_TextAppearance : Int = 16973886

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault>
pub const R_style_TextAppearance_DeviceDefault : Int = 16974253

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_DialogWindowTitle>
pub const R_style_TextAppearance_DeviceDefault_DialogWindowTitle : Int = 16974264

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Headline>
pub const R_style_TextAppearance_DeviceDefault_Headline : Int = 16974565

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Inverse : Int = 16974254

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Large>
pub const R_style_TextAppearance_DeviceDefault_Large : Int = 16974255

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Large_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Large_Inverse : Int = 16974256

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Medium>
pub const R_style_TextAppearance_DeviceDefault_Medium : Int = 16974257

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Medium_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Medium_Inverse : Int = 16974258

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_SearchResult_Subtitle>
pub const R_style_TextAppearance_DeviceDefault_SearchResult_Subtitle : Int = 16974262

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_SearchResult_Title>
pub const R_style_TextAppearance_DeviceDefault_SearchResult_Title : Int = 16974261

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Small>
pub const R_style_TextAppearance_DeviceDefault_Small : Int = 16974259

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Small_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Small_Inverse : Int = 16974260

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget>
pub const R_style_TextAppearance_DeviceDefault_Widget : Int = 16974265

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Menu>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Menu : Int = 16974286

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle : Int = 16974279

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Subtitle_Inverse : Int = 16974283

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Title>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Title : Int = 16974278

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionBar_Title_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionBar_Title_Inverse : Int = 16974282

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle : Int = 16974281

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Subtitle_Inverse : Int = 16974285

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Title>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Title : Int = 16974280

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_ActionMode_Title_Inverse>
pub const R_style_TextAppearance_DeviceDefault_Widget_ActionMode_Title_Inverse : Int = 16974284

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_Button>
pub const R_style_TextAppearance_DeviceDefault_Widget_Button : Int = 16974266

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_DropDownHint>
pub const R_style_TextAppearance_DeviceDefault_Widget_DropDownHint : Int = 16974271

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_DropDownItem>
pub const R_style_TextAppearance_DeviceDefault_Widget_DropDownItem : Int = 16974272

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_EditText>
pub const R_style_TextAppearance_DeviceDefault_Widget_EditText : Int = 16974274

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_IconMenu_Item>
pub const R_style_TextAppearance_DeviceDefault_Widget_IconMenu_Item : Int = 16974267

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_PopupMenu>
pub const R_style_TextAppearance_DeviceDefault_Widget_PopupMenu : Int = 16974275

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_DeviceDefault_Widget_PopupMenu_Large : Int = 16974276

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_DeviceDefault_Widget_PopupMenu_Small : Int = 16974277

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TabWidget>
pub const R_style_TextAppearance_DeviceDefault_Widget_TabWidget : Int = 16974268

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TextView>
pub const R_style_TextAppearance_DeviceDefault_Widget_TextView : Int = 16974269

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_DeviceDefault_Widget_TextView_PopupMenu : Int = 16974270

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_DeviceDefault_Widget_TextView_SpinnerItem : Int = 16974273

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DeviceDefault_WindowTitle>
pub const R_style_TextAppearance_DeviceDefault_WindowTitle : Int = 16974263

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_DialogWindowTitle>
pub const R_style_TextAppearance_DialogWindowTitle : Int = 16973889

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo>
pub const R_style_TextAppearance_Holo : Int = 16974075

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_DialogWindowTitle>
pub const R_style_TextAppearance_Holo_DialogWindowTitle : Int = 16974103

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Inverse>
pub const R_style_TextAppearance_Holo_Inverse : Int = 16974076

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Large>
pub const R_style_TextAppearance_Holo_Large : Int = 16974077

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Large_Inverse>
pub const R_style_TextAppearance_Holo_Large_Inverse : Int = 16974078

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Medium>
pub const R_style_TextAppearance_Holo_Medium : Int = 16974079

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Medium_Inverse>
pub const R_style_TextAppearance_Holo_Medium_Inverse : Int = 16974080

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_SearchResult_Subtitle>
pub const R_style_TextAppearance_Holo_SearchResult_Subtitle : Int = 16974084

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_SearchResult_Title>
pub const R_style_TextAppearance_Holo_SearchResult_Title : Int = 16974083

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Small>
pub const R_style_TextAppearance_Holo_Small : Int = 16974081

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Small_Inverse>
pub const R_style_TextAppearance_Holo_Small_Inverse : Int = 16974082

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget>
pub const R_style_TextAppearance_Holo_Widget : Int = 16974085

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Menu>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Menu : Int = 16974112

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Subtitle>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Subtitle : Int = 16974099

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Subtitle_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Subtitle_Inverse : Int = 16974109

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Title>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Title : Int = 16974098

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionBar_Title_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionBar_Title_Inverse : Int = 16974108

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Subtitle>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Subtitle : Int = 16974101

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Subtitle_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Subtitle_Inverse : Int = 16974111

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Title>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Title : Int = 16974100

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_ActionMode_Title_Inverse>
pub const R_style_TextAppearance_Holo_Widget_ActionMode_Title_Inverse : Int = 16974110

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_Button>
pub const R_style_TextAppearance_Holo_Widget_Button : Int = 16974086

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_DropDownHint>
pub const R_style_TextAppearance_Holo_Widget_DropDownHint : Int = 16974091

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_DropDownItem>
pub const R_style_TextAppearance_Holo_Widget_DropDownItem : Int = 16974092

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_EditText>
pub const R_style_TextAppearance_Holo_Widget_EditText : Int = 16974094

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_IconMenu_Item>
pub const R_style_TextAppearance_Holo_Widget_IconMenu_Item : Int = 16974087

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_PopupMenu>
pub const R_style_TextAppearance_Holo_Widget_PopupMenu : Int = 16974095

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_Holo_Widget_PopupMenu_Large : Int = 16974096

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_Holo_Widget_PopupMenu_Small : Int = 16974097

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TabWidget>
pub const R_style_TextAppearance_Holo_Widget_TabWidget : Int = 16974088

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TextView>
pub const R_style_TextAppearance_Holo_Widget_TextView : Int = 16974089

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_Holo_Widget_TextView_PopupMenu : Int = 16974090

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_Holo_Widget_TextView_SpinnerItem : Int = 16974093

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Holo_WindowTitle>
pub const R_style_TextAppearance_Holo_WindowTitle : Int = 16974102

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Inverse>
pub const R_style_TextAppearance_Inverse : Int = 16973887

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Large>
pub const R_style_TextAppearance_Large : Int = 16973890

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Large_Inverse>
pub const R_style_TextAppearance_Large_Inverse : Int = 16973891

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material>
pub const R_style_TextAppearance_Material : Int = 16974317

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Body1>
pub const R_style_TextAppearance_Material_Body1 : Int = 16974320

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Body2>
pub const R_style_TextAppearance_Material_Body2 : Int = 16974319

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Button>
pub const R_style_TextAppearance_Material_Button : Int = 16974318

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Caption>
pub const R_style_TextAppearance_Material_Caption : Int = 16974321

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_DialogWindowTitle>
pub const R_style_TextAppearance_Material_DialogWindowTitle : Int = 16974322

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display1>
pub const R_style_TextAppearance_Material_Display1 : Int = 16974326

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display2>
pub const R_style_TextAppearance_Material_Display2 : Int = 16974325

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display3>
pub const R_style_TextAppearance_Material_Display3 : Int = 16974324

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Display4>
pub const R_style_TextAppearance_Material_Display4 : Int = 16974323

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Headline>
pub const R_style_TextAppearance_Material_Headline : Int = 16974327

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Inverse>
pub const R_style_TextAppearance_Material_Inverse : Int = 16974328

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Large>
pub const R_style_TextAppearance_Material_Large : Int = 16974329

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Large_Inverse>
pub const R_style_TextAppearance_Material_Large_Inverse : Int = 16974330

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Medium>
pub const R_style_TextAppearance_Material_Medium : Int = 16974331

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Medium_Inverse>
pub const R_style_TextAppearance_Material_Medium_Inverse : Int = 16974332

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Menu>
pub const R_style_TextAppearance_Material_Menu : Int = 16974333

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification>
pub const R_style_TextAppearance_Material_Notification : Int = 16974334

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Emphasis>
pub const R_style_TextAppearance_Material_Notification_Emphasis : Int = 16974335

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Info>
pub const R_style_TextAppearance_Material_Notification_Info : Int = 16974336

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Line2>
pub const R_style_TextAppearance_Material_Notification_Line2 : Int = 16974337

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Time>
pub const R_style_TextAppearance_Material_Notification_Time : Int = 16974338

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Notification_Title>
pub const R_style_TextAppearance_Material_Notification_Title : Int = 16974339

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_SearchResult_Subtitle>
pub const R_style_TextAppearance_Material_SearchResult_Subtitle : Int = 16974340

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_SearchResult_Title>
pub const R_style_TextAppearance_Material_SearchResult_Title : Int = 16974341

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Small>
pub const R_style_TextAppearance_Material_Small : Int = 16974342

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Small_Inverse>
pub const R_style_TextAppearance_Material_Small_Inverse : Int = 16974343

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Subhead>
pub const R_style_TextAppearance_Material_Subhead : Int = 16974344

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Title>
pub const R_style_TextAppearance_Material_Title : Int = 16974345

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget>
pub const R_style_TextAppearance_Material_Widget : Int = 16974347

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Menu>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Menu : Int = 16974348

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Subtitle>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Subtitle : Int = 16974349

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Subtitle_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Subtitle_Inverse : Int = 16974350

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Title>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Title : Int = 16974351

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionBar_Title_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionBar_Title_Inverse : Int = 16974352

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Subtitle>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Subtitle : Int = 16974353

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Subtitle_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Subtitle_Inverse : Int = 16974354

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Title>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Title : Int = 16974355

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_ActionMode_Title_Inverse>
pub const R_style_TextAppearance_Material_Widget_ActionMode_Title_Inverse : Int = 16974356

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button>
pub const R_style_TextAppearance_Material_Widget_Button : Int = 16974357

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button_Borderless_Colored>
pub const R_style_TextAppearance_Material_Widget_Button_Borderless_Colored : Int = 16974559

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button_Colored>
pub const R_style_TextAppearance_Material_Widget_Button_Colored : Int = 16974558

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Button_Inverse>
pub const R_style_TextAppearance_Material_Widget_Button_Inverse : Int = 16974548

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_DropDownHint>
pub const R_style_TextAppearance_Material_Widget_DropDownHint : Int = 16974358

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_DropDownItem>
pub const R_style_TextAppearance_Material_Widget_DropDownItem : Int = 16974359

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_EditText>
pub const R_style_TextAppearance_Material_Widget_EditText : Int = 16974360

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_IconMenu_Item>
pub const R_style_TextAppearance_Material_Widget_IconMenu_Item : Int = 16974361

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_PopupMenu>
pub const R_style_TextAppearance_Material_Widget_PopupMenu : Int = 16974362

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_Material_Widget_PopupMenu_Large : Int = 16974363

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_Material_Widget_PopupMenu_Small : Int = 16974364

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TabWidget>
pub const R_style_TextAppearance_Material_Widget_TabWidget : Int = 16974365

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TextView>
pub const R_style_TextAppearance_Material_Widget_TextView : Int = 16974366

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_Material_Widget_TextView_PopupMenu : Int = 16974367

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_Material_Widget_TextView_SpinnerItem : Int = 16974368

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Toolbar_Subtitle>
pub const R_style_TextAppearance_Material_Widget_Toolbar_Subtitle : Int = 16974369

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_Widget_Toolbar_Title>
pub const R_style_TextAppearance_Material_Widget_Toolbar_Title : Int = 16974370

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Material_WindowTitle>
pub const R_style_TextAppearance_Material_WindowTitle : Int = 16974346

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Medium>
pub const R_style_TextAppearance_Medium : Int = 16973892

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Medium_Inverse>
pub const R_style_TextAppearance_Medium_Inverse : Int = 16973893

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Small>
pub const R_style_TextAppearance_Small : Int = 16973894

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Small_Inverse>
pub const R_style_TextAppearance_Small_Inverse : Int = 16973895

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_EventContent>
pub const R_style_TextAppearance_StatusBar_EventContent : Int = 16973927

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_EventContent_Title>
pub const R_style_TextAppearance_StatusBar_EventContent_Title : Int = 16973928

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_Icon>
pub const R_style_TextAppearance_StatusBar_Icon : Int = 16973926

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_StatusBar_Title>
pub const R_style_TextAppearance_StatusBar_Title : Int = 16973925

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_SuggestionHighlight>
pub const R_style_TextAppearance_SuggestionHighlight : Int = 16974104

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Theme>
pub const R_style_TextAppearance_Theme : Int = 16973888

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Theme_Dialog>
pub const R_style_TextAppearance_Theme_Dialog : Int = 16973896

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget>
pub const R_style_TextAppearance_Widget : Int = 16973897

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_Button>
pub const R_style_TextAppearance_Widget_Button : Int = 16973898

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_DropDownHint>
pub const R_style_TextAppearance_Widget_DropDownHint : Int = 16973904

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_DropDownItem>
pub const R_style_TextAppearance_Widget_DropDownItem : Int = 16973905

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_EditText>
pub const R_style_TextAppearance_Widget_EditText : Int = 16973900

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_IconMenu_Item>
pub const R_style_TextAppearance_Widget_IconMenu_Item : Int = 16973899

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_PopupMenu_Large>
pub const R_style_TextAppearance_Widget_PopupMenu_Large : Int = 16973952

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_PopupMenu_Small>
pub const R_style_TextAppearance_Widget_PopupMenu_Small : Int = 16973953

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TabWidget>
pub const R_style_TextAppearance_Widget_TabWidget : Int = 16973901

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TextView>
pub const R_style_TextAppearance_Widget_TextView : Int = 16973902

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TextView_PopupMenu>
pub const R_style_TextAppearance_Widget_TextView_PopupMenu : Int = 16973903

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_Widget_TextView_SpinnerItem>
pub const R_style_TextAppearance_Widget_TextView_SpinnerItem : Int = 16973906

/// Docs: <https://developer.android.com/reference/android/R.style#TextAppearance_WindowTitle>
pub const R_style_TextAppearance_WindowTitle : Int = 16973907

/// Docs: <https://developer.android.com/reference/android/R.style#Theme>
pub const R_style_Theme : Int = 16973829

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay>
pub const R_style_ThemeOverlay : Int = 16974407

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_DeviceDefault_Accent_DayNight>
pub const R_style_ThemeOverlay_DeviceDefault_Accent_DayNight : Int = 16974564

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material>
pub const R_style_ThemeOverlay_Material : Int = 16974408

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_ActionBar>
pub const R_style_ThemeOverlay_Material_ActionBar : Int = 16974409

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dark>
pub const R_style_ThemeOverlay_Material_Dark : Int = 16974411

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dark_ActionBar>
pub const R_style_ThemeOverlay_Material_Dark_ActionBar : Int = 16974412

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dialog>
pub const R_style_ThemeOverlay_Material_Dialog : Int = 16974550

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Dialog_Alert>
pub const R_style_ThemeOverlay_Material_Dialog_Alert : Int = 16974551

/// Docs: <https://developer.android.com/reference/android/R.style#ThemeOverlay_Material_Light>
pub const R_style_ThemeOverlay_Material_Light : Int = 16974410

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Black>
pub const R_style_Theme_Black : Int = 16973832

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Black_NoTitleBar>
pub const R_style_Theme_Black_NoTitleBar : Int = 16973833

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Black_NoTitleBar_Fullscreen>
pub const R_style_Theme_Black_NoTitleBar_Fullscreen : Int = 16973834

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault>
pub const R_style_Theme_DeviceDefault : Int = 16974120

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_DayNight>
pub const R_style_Theme_DeviceDefault_DayNight : Int = 16974563

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog>
pub const R_style_Theme_DeviceDefault_Dialog : Int = 16974126

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_DialogWhenLarge>
pub const R_style_Theme_DeviceDefault_DialogWhenLarge : Int = 16974134

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_DeviceDefault_DialogWhenLarge_NoActionBar : Int = 16974135

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_Alert>
pub const R_style_Theme_DeviceDefault_Dialog_Alert : Int = 16974545

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_MinWidth>
pub const R_style_Theme_DeviceDefault_Dialog_MinWidth : Int = 16974127

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_NoActionBar>
pub const R_style_Theme_DeviceDefault_Dialog_NoActionBar : Int = 16974128

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_DeviceDefault_Dialog_NoActionBar_MinWidth : Int = 16974129

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_InputMethod>
pub const R_style_Theme_DeviceDefault_InputMethod : Int = 16974142

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light>
pub const R_style_Theme_DeviceDefault_Light : Int = 16974123

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_DarkActionBar>
pub const R_style_Theme_DeviceDefault_Light_DarkActionBar : Int = 16974143

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog>
pub const R_style_Theme_DeviceDefault_Light_Dialog : Int = 16974130

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_DialogWhenLarge>
pub const R_style_Theme_DeviceDefault_Light_DialogWhenLarge : Int = 16974136

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_DeviceDefault_Light_DialogWhenLarge_NoActionBar : Int = 16974137

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_Alert>
pub const R_style_Theme_DeviceDefault_Light_Dialog_Alert : Int = 16974546

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_MinWidth>
pub const R_style_Theme_DeviceDefault_Light_Dialog_MinWidth : Int = 16974131

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_NoActionBar>
pub const R_style_Theme_DeviceDefault_Light_Dialog_NoActionBar : Int = 16974132

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_DeviceDefault_Light_Dialog_NoActionBar_MinWidth : Int = 16974133

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar : Int = 16974124

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar_Fullscreen>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar_Fullscreen : Int = 16974125

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar_Overscan>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar_Overscan : Int = 16974304

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_NoActionBar_TranslucentDecor>
pub const R_style_Theme_DeviceDefault_Light_NoActionBar_TranslucentDecor : Int = 16974308

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Light_Panel>
pub const R_style_Theme_DeviceDefault_Light_Panel : Int = 16974139

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar>
pub const R_style_Theme_DeviceDefault_NoActionBar : Int = 16974121

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar_Fullscreen>
pub const R_style_Theme_DeviceDefault_NoActionBar_Fullscreen : Int = 16974122

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar_Overscan>
pub const R_style_Theme_DeviceDefault_NoActionBar_Overscan : Int = 16974303

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_NoActionBar_TranslucentDecor>
pub const R_style_Theme_DeviceDefault_NoActionBar_TranslucentDecor : Int = 16974307

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Panel>
pub const R_style_Theme_DeviceDefault_Panel : Int = 16974138

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Settings>
pub const R_style_Theme_DeviceDefault_Settings : Int = 16974371

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Wallpaper>
pub const R_style_Theme_DeviceDefault_Wallpaper : Int = 16974140

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_DeviceDefault_Wallpaper_NoTitleBar>
pub const R_style_Theme_DeviceDefault_Wallpaper_NoTitleBar : Int = 16974141

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Dialog>
pub const R_style_Theme_Dialog : Int = 16973835

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo>
pub const R_style_Theme_Holo : Int = 16973931

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog>
pub const R_style_Theme_Holo_Dialog : Int = 16973935

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_DialogWhenLarge>
pub const R_style_Theme_Holo_DialogWhenLarge : Int = 16973943

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Holo_DialogWhenLarge_NoActionBar : Int = 16973944

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog_MinWidth>
pub const R_style_Theme_Holo_Dialog_MinWidth : Int = 16973936

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog_NoActionBar>
pub const R_style_Theme_Holo_Dialog_NoActionBar : Int = 16973937

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Holo_Dialog_NoActionBar_MinWidth : Int = 16973938

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_InputMethod>
pub const R_style_Theme_Holo_InputMethod : Int = 16973951

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light>
pub const R_style_Theme_Holo_Light : Int = 16973934

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_DarkActionBar>
pub const R_style_Theme_Holo_Light_DarkActionBar : Int = 16974105

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog>
pub const R_style_Theme_Holo_Light_Dialog : Int = 16973939

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_DialogWhenLarge>
pub const R_style_Theme_Holo_Light_DialogWhenLarge : Int = 16973945

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Holo_Light_DialogWhenLarge_NoActionBar : Int = 16973946

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog_MinWidth>
pub const R_style_Theme_Holo_Light_Dialog_MinWidth : Int = 16973940

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog_NoActionBar>
pub const R_style_Theme_Holo_Light_Dialog_NoActionBar : Int = 16973941

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Holo_Light_Dialog_NoActionBar_MinWidth : Int = 16973942

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar>
pub const R_style_Theme_Holo_Light_NoActionBar : Int = 16974064

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar_Fullscreen>
pub const R_style_Theme_Holo_Light_NoActionBar_Fullscreen : Int = 16974065

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar_Overscan>
pub const R_style_Theme_Holo_Light_NoActionBar_Overscan : Int = 16974302

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Holo_Light_NoActionBar_TranslucentDecor : Int = 16974306

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Light_Panel>
pub const R_style_Theme_Holo_Light_Panel : Int = 16973948

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar>
pub const R_style_Theme_Holo_NoActionBar : Int = 16973932

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar_Fullscreen>
pub const R_style_Theme_Holo_NoActionBar_Fullscreen : Int = 16973933

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar_Overscan>
pub const R_style_Theme_Holo_NoActionBar_Overscan : Int = 16974301

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Holo_NoActionBar_TranslucentDecor : Int = 16974305

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Panel>
pub const R_style_Theme_Holo_Panel : Int = 16973947

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Wallpaper>
pub const R_style_Theme_Holo_Wallpaper : Int = 16973949

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Holo_Wallpaper_NoTitleBar>
pub const R_style_Theme_Holo_Wallpaper_NoTitleBar : Int = 16973950

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_InputMethod>
pub const R_style_Theme_InputMethod : Int = 16973908

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light>
pub const R_style_Theme_Light : Int = 16973836

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_NoTitleBar>
pub const R_style_Theme_Light_NoTitleBar : Int = 16973837

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_NoTitleBar_Fullscreen>
pub const R_style_Theme_Light_NoTitleBar_Fullscreen : Int = 16973838

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_Panel>
pub const R_style_Theme_Light_Panel : Int = 16973914

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Light_WallpaperSettings>
pub const R_style_Theme_Light_WallpaperSettings : Int = 16973922

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material>
pub const R_style_Theme_Material : Int = 16974372

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog>
pub const R_style_Theme_Material_Dialog : Int = 16974373

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_DialogWhenLarge>
pub const R_style_Theme_Material_DialogWhenLarge : Int = 16974379

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Material_DialogWhenLarge_NoActionBar : Int = 16974380

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_Alert>
pub const R_style_Theme_Material_Dialog_Alert : Int = 16974374

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_MinWidth>
pub const R_style_Theme_Material_Dialog_MinWidth : Int = 16974375

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_NoActionBar>
pub const R_style_Theme_Material_Dialog_NoActionBar : Int = 16974376

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Material_Dialog_NoActionBar_MinWidth : Int = 16974377

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Dialog_Presentation>
pub const R_style_Theme_Material_Dialog_Presentation : Int = 16974378

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_InputMethod>
pub const R_style_Theme_Material_InputMethod : Int = 16974381

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light>
pub const R_style_Theme_Material_Light : Int = 16974391

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DarkActionBar>
pub const R_style_Theme_Material_Light_DarkActionBar : Int = 16974392

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog>
pub const R_style_Theme_Material_Light_Dialog : Int = 16974393

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DialogWhenLarge>
pub const R_style_Theme_Material_Light_DialogWhenLarge : Int = 16974399

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DialogWhenLarge_DarkActionBar>
pub const R_style_Theme_Material_Light_DialogWhenLarge_DarkActionBar : Int = 16974552

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_DialogWhenLarge_NoActionBar>
pub const R_style_Theme_Material_Light_DialogWhenLarge_NoActionBar : Int = 16974400

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_Alert>
pub const R_style_Theme_Material_Light_Dialog_Alert : Int = 16974394

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_MinWidth>
pub const R_style_Theme_Material_Light_Dialog_MinWidth : Int = 16974395

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_NoActionBar>
pub const R_style_Theme_Material_Light_Dialog_NoActionBar : Int = 16974396

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_NoActionBar_MinWidth>
pub const R_style_Theme_Material_Light_Dialog_NoActionBar_MinWidth : Int = 16974397

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Dialog_Presentation>
pub const R_style_Theme_Material_Light_Dialog_Presentation : Int = 16974398

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_LightStatusBar>
pub const R_style_Theme_Material_Light_LightStatusBar : Int = 16974549

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar>
pub const R_style_Theme_Material_Light_NoActionBar : Int = 16974401

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar_Fullscreen>
pub const R_style_Theme_Material_Light_NoActionBar_Fullscreen : Int = 16974402

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar_Overscan>
pub const R_style_Theme_Material_Light_NoActionBar_Overscan : Int = 16974403

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Material_Light_NoActionBar_TranslucentDecor : Int = 16974404

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Panel>
pub const R_style_Theme_Material_Light_Panel : Int = 16974405

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Light_Voice>
pub const R_style_Theme_Material_Light_Voice : Int = 16974406

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar>
pub const R_style_Theme_Material_NoActionBar : Int = 16974382

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar_Fullscreen>
pub const R_style_Theme_Material_NoActionBar_Fullscreen : Int = 16974383

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar_Overscan>
pub const R_style_Theme_Material_NoActionBar_Overscan : Int = 16974384

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_NoActionBar_TranslucentDecor>
pub const R_style_Theme_Material_NoActionBar_TranslucentDecor : Int = 16974385

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Panel>
pub const R_style_Theme_Material_Panel : Int = 16974386

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Settings>
pub const R_style_Theme_Material_Settings : Int = 16974387

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Voice>
pub const R_style_Theme_Material_Voice : Int = 16974388

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Wallpaper>
pub const R_style_Theme_Material_Wallpaper : Int = 16974389

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Material_Wallpaper_NoTitleBar>
pub const R_style_Theme_Material_Wallpaper_NoTitleBar : Int = 16974390

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoDisplay>
pub const R_style_Theme_NoDisplay : Int = 16973909

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoTitleBar>
pub const R_style_Theme_NoTitleBar : Int = 16973830

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoTitleBar_Fullscreen>
pub const R_style_Theme_NoTitleBar_Fullscreen : Int = 16973831

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_NoTitleBar_OverlayActionModes>
pub const R_style_Theme_NoTitleBar_OverlayActionModes : Int = 16973930

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Panel>
pub const R_style_Theme_Panel : Int = 16973913

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Translucent>
pub const R_style_Theme_Translucent : Int = 16973839

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Translucent_NoTitleBar>
pub const R_style_Theme_Translucent_NoTitleBar : Int = 16973840

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Translucent_NoTitleBar_Fullscreen>
pub const R_style_Theme_Translucent_NoTitleBar_Fullscreen : Int = 16973841

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Wallpaper>
pub const R_style_Theme_Wallpaper : Int = 16973918

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_WallpaperSettings>
pub const R_style_Theme_WallpaperSettings : Int = 16973921

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Wallpaper_NoTitleBar>
pub const R_style_Theme_Wallpaper_NoTitleBar : Int = 16973919

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_Wallpaper_NoTitleBar_Fullscreen>
pub const R_style_Theme_Wallpaper_NoTitleBar_Fullscreen : Int = 16973920

/// Docs: <https://developer.android.com/reference/android/R.style#Theme_WithActionBar>
pub const R_style_Theme_WithActionBar : Int = 16973929

/// Docs: <https://developer.android.com/reference/android/R.style#Widget>
pub const R_style_Widget : Int = 16973842

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_AbsListView>
pub const R_style_Widget_AbsListView : Int = 16973843

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar>
pub const R_style_Widget_ActionBar : Int = 16973954

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar_TabBar>
pub const R_style_Widget_ActionBar_TabBar : Int = 16974068

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar_TabText>
pub const R_style_Widget_ActionBar_TabText : Int = 16974067

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionBar_TabView>
pub const R_style_Widget_ActionBar_TabView : Int = 16974066

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionButton>
pub const R_style_Widget_ActionButton : Int = 16973956

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionButton_CloseMode>
pub const R_style_Widget_ActionButton_CloseMode : Int = 16973960

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ActionButton_Overflow>
pub const R_style_Widget_ActionButton_Overflow : Int = 16973959

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_AutoCompleteTextView>
pub const R_style_Widget_AutoCompleteTextView : Int = 16973863

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button>
pub const R_style_Widget_Button : Int = 16973844

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button_Inset>
pub const R_style_Widget_Button_Inset : Int = 16973845

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button_Small>
pub const R_style_Widget_Button_Small : Int = 16973846

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Button_Toggle>
pub const R_style_Widget_Button_Toggle : Int = 16973847

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CalendarView>
pub const R_style_Widget_CalendarView : Int = 16974059

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton>
pub const R_style_Widget_CompoundButton : Int = 16973848

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton_CheckBox>
pub const R_style_Widget_CompoundButton_CheckBox : Int = 16973849

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton_RadioButton>
pub const R_style_Widget_CompoundButton_RadioButton : Int = 16973850

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_CompoundButton_Star>
pub const R_style_Widget_CompoundButton_Star : Int = 16973851

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DatePicker>
pub const R_style_Widget_DatePicker : Int = 16974062

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault>
pub const R_style_Widget_DeviceDefault : Int = 16974144

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar>
pub const R_style_Widget_DeviceDefault_ActionBar : Int = 16974187

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_Solid>
pub const R_style_Widget_DeviceDefault_ActionBar_Solid : Int = 16974195

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_TabBar>
pub const R_style_Widget_DeviceDefault_ActionBar_TabBar : Int = 16974194

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_TabText>
pub const R_style_Widget_DeviceDefault_ActionBar_TabText : Int = 16974193

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionBar_TabView>
pub const R_style_Widget_DeviceDefault_ActionBar_TabView : Int = 16974192

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton>
pub const R_style_Widget_DeviceDefault_ActionButton : Int = 16974182

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton_CloseMode>
pub const R_style_Widget_DeviceDefault_ActionButton_CloseMode : Int = 16974186

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton_Overflow>
pub const R_style_Widget_DeviceDefault_ActionButton_Overflow : Int = 16974183

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionButton_TextButton>
pub const R_style_Widget_DeviceDefault_ActionButton_TextButton : Int = 16974184

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ActionMode>
pub const R_style_Widget_DeviceDefault_ActionMode : Int = 16974185

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_AutoCompleteTextView>
pub const R_style_Widget_DeviceDefault_AutoCompleteTextView : Int = 16974151

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button>
pub const R_style_Widget_DeviceDefault_Button : Int = 16974145

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Borderless>
pub const R_style_Widget_DeviceDefault_Button_Borderless : Int = 16974188

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Borderless_Colored>
pub const R_style_Widget_DeviceDefault_Button_Borderless_Colored : Int = 16974561

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Borderless_Small>
pub const R_style_Widget_DeviceDefault_Button_Borderless_Small : Int = 16974149

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Colored>
pub const R_style_Widget_DeviceDefault_Button_Colored : Int = 16974560

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Inset>
pub const R_style_Widget_DeviceDefault_Button_Inset : Int = 16974147

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Small>
pub const R_style_Widget_DeviceDefault_Button_Small : Int = 16974146

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Button_Toggle>
pub const R_style_Widget_DeviceDefault_Button_Toggle : Int = 16974148

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CalendarView>
pub const R_style_Widget_DeviceDefault_CalendarView : Int = 16974190

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CheckedTextView>
pub const R_style_Widget_DeviceDefault_CheckedTextView : Int = 16974299

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CompoundButton_CheckBox>
pub const R_style_Widget_DeviceDefault_CompoundButton_CheckBox : Int = 16974152

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CompoundButton_RadioButton>
pub const R_style_Widget_DeviceDefault_CompoundButton_RadioButton : Int = 16974169

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_CompoundButton_Star>
pub const R_style_Widget_DeviceDefault_CompoundButton_Star : Int = 16974173

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_DatePicker>
pub const R_style_Widget_DeviceDefault_DatePicker : Int = 16974191

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_DropDownItem>
pub const R_style_Widget_DeviceDefault_DropDownItem : Int = 16974177

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_DropDownItem_Spinner>
pub const R_style_Widget_DeviceDefault_DropDownItem_Spinner : Int = 16974178

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_EditText>
pub const R_style_Widget_DeviceDefault_EditText : Int = 16974154

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ExpandableListView>
pub const R_style_Widget_DeviceDefault_ExpandableListView : Int = 16974155

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_FastScroll>
pub const R_style_Widget_DeviceDefault_FastScroll : Int = 16974313

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_GridView>
pub const R_style_Widget_DeviceDefault_GridView : Int = 16974156

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_HorizontalScrollView>
pub const R_style_Widget_DeviceDefault_HorizontalScrollView : Int = 16974171

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ImageButton>
pub const R_style_Widget_DeviceDefault_ImageButton : Int = 16974157

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light>
pub const R_style_Widget_DeviceDefault_Light : Int = 16974196

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar>
pub const R_style_Widget_DeviceDefault_Light_ActionBar : Int = 16974243

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_Solid>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_Solid : Int = 16974247

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_Solid_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_Solid_Inverse : Int = 16974248

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabBar>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabBar : Int = 16974246

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabBar_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabBar_Inverse : Int = 16974249

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabText>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabText : Int = 16974245

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabText_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabText_Inverse : Int = 16974251

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabView>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabView : Int = 16974244

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionBar_TabView_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionBar_TabView_Inverse : Int = 16974250

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionButton>
pub const R_style_Widget_DeviceDefault_Light_ActionButton : Int = 16974239

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionButton_CloseMode>
pub const R_style_Widget_DeviceDefault_Light_ActionButton_CloseMode : Int = 16974242

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionButton_Overflow>
pub const R_style_Widget_DeviceDefault_Light_ActionButton_Overflow : Int = 16974240

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionMode>
pub const R_style_Widget_DeviceDefault_Light_ActionMode : Int = 16974241

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ActionMode_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ActionMode_Inverse : Int = 16974252

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_AutoCompleteTextView>
pub const R_style_Widget_DeviceDefault_Light_AutoCompleteTextView : Int = 16974203

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button>
pub const R_style_Widget_DeviceDefault_Light_Button : Int = 16974197

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Borderless_Small>
pub const R_style_Widget_DeviceDefault_Light_Button_Borderless_Small : Int = 16974201

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Inset>
pub const R_style_Widget_DeviceDefault_Light_Button_Inset : Int = 16974199

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Small>
pub const R_style_Widget_DeviceDefault_Light_Button_Small : Int = 16974198

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Button_Toggle>
pub const R_style_Widget_DeviceDefault_Light_Button_Toggle : Int = 16974200

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CalendarView>
pub const R_style_Widget_DeviceDefault_Light_CalendarView : Int = 16974238

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CheckedTextView>
pub const R_style_Widget_DeviceDefault_Light_CheckedTextView : Int = 16974300

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CompoundButton_CheckBox>
pub const R_style_Widget_DeviceDefault_Light_CompoundButton_CheckBox : Int = 16974204

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CompoundButton_RadioButton>
pub const R_style_Widget_DeviceDefault_Light_CompoundButton_RadioButton : Int = 16974224

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_CompoundButton_Star>
pub const R_style_Widget_DeviceDefault_Light_CompoundButton_Star : Int = 16974228

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_DropDownItem>
pub const R_style_Widget_DeviceDefault_Light_DropDownItem : Int = 16974232

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_DropDownItem_Spinner>
pub const R_style_Widget_DeviceDefault_Light_DropDownItem_Spinner : Int = 16974233

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_EditText>
pub const R_style_Widget_DeviceDefault_Light_EditText : Int = 16974206

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ExpandableListView>
pub const R_style_Widget_DeviceDefault_Light_ExpandableListView : Int = 16974207

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_FastScroll>
pub const R_style_Widget_DeviceDefault_Light_FastScroll : Int = 16974315

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_GridView>
pub const R_style_Widget_DeviceDefault_Light_GridView : Int = 16974208

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_HorizontalScrollView>
pub const R_style_Widget_DeviceDefault_Light_HorizontalScrollView : Int = 16974226

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ImageButton>
pub const R_style_Widget_DeviceDefault_Light_ImageButton : Int = 16974209

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ListPopupWindow>
pub const R_style_Widget_DeviceDefault_Light_ListPopupWindow : Int = 16974235

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ListView>
pub const R_style_Widget_DeviceDefault_Light_ListView : Int = 16974210

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ListView_DropDown>
pub const R_style_Widget_DeviceDefault_Light_ListView_DropDown : Int = 16974205

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_MediaRouteButton>
pub const R_style_Widget_DeviceDefault_Light_MediaRouteButton : Int = 16974296

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_PopupMenu>
pub const R_style_Widget_DeviceDefault_Light_PopupMenu : Int = 16974236

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_PopupWindow>
pub const R_style_Widget_DeviceDefault_Light_PopupWindow : Int = 16974211

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar : Int = 16974212

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Horizontal>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Horizontal : Int = 16974213

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Inverse : Int = 16974217

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Large>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Large : Int = 16974216

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Large_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Large_Inverse : Int = 16974219

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Small>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Small : Int = 16974214

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Small_Inverse>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Small_Inverse : Int = 16974218

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ProgressBar_Small_Title>
pub const R_style_Widget_DeviceDefault_Light_ProgressBar_Small_Title : Int = 16974215

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_RatingBar>
pub const R_style_Widget_DeviceDefault_Light_RatingBar : Int = 16974221

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_RatingBar_Indicator>
pub const R_style_Widget_DeviceDefault_Light_RatingBar_Indicator : Int = 16974222

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_RatingBar_Small>
pub const R_style_Widget_DeviceDefault_Light_RatingBar_Small : Int = 16974223

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_ScrollView>
pub const R_style_Widget_DeviceDefault_Light_ScrollView : Int = 16974225

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_SeekBar>
pub const R_style_Widget_DeviceDefault_Light_SeekBar : Int = 16974220

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Spinner>
pub const R_style_Widget_DeviceDefault_Light_Spinner : Int = 16974227

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_StackView>
pub const R_style_Widget_DeviceDefault_Light_StackView : Int = 16974316

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_Tab>
pub const R_style_Widget_DeviceDefault_Light_Tab : Int = 16974237

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_TabWidget>
pub const R_style_Widget_DeviceDefault_Light_TabWidget : Int = 16974229

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_TextView>
pub const R_style_Widget_DeviceDefault_Light_TextView : Int = 16974202

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_TextView_SpinnerItem>
pub const R_style_Widget_DeviceDefault_Light_TextView_SpinnerItem : Int = 16974234

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_WebTextView>
pub const R_style_Widget_DeviceDefault_Light_WebTextView : Int = 16974230

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Light_WebView>
pub const R_style_Widget_DeviceDefault_Light_WebView : Int = 16974231

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ListPopupWindow>
pub const R_style_Widget_DeviceDefault_ListPopupWindow : Int = 16974180

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ListView>
pub const R_style_Widget_DeviceDefault_ListView : Int = 16974158

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ListView_DropDown>
pub const R_style_Widget_DeviceDefault_ListView_DropDown : Int = 16974153

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_MediaRouteButton>
pub const R_style_Widget_DeviceDefault_MediaRouteButton : Int = 16974295

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_PopupMenu>
pub const R_style_Widget_DeviceDefault_PopupMenu : Int = 16974181

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_PopupWindow>
pub const R_style_Widget_DeviceDefault_PopupWindow : Int = 16974159

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar>
pub const R_style_Widget_DeviceDefault_ProgressBar : Int = 16974160

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Horizontal>
pub const R_style_Widget_DeviceDefault_ProgressBar_Horizontal : Int = 16974161

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Large>
pub const R_style_Widget_DeviceDefault_ProgressBar_Large : Int = 16974164

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Small>
pub const R_style_Widget_DeviceDefault_ProgressBar_Small : Int = 16974162

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ProgressBar_Small_Title>
pub const R_style_Widget_DeviceDefault_ProgressBar_Small_Title : Int = 16974163

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_RatingBar>
pub const R_style_Widget_DeviceDefault_RatingBar : Int = 16974166

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_RatingBar_Indicator>
pub const R_style_Widget_DeviceDefault_RatingBar_Indicator : Int = 16974167

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_RatingBar_Small>
pub const R_style_Widget_DeviceDefault_RatingBar_Small : Int = 16974168

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_ScrollView>
pub const R_style_Widget_DeviceDefault_ScrollView : Int = 16974170

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_SeekBar>
pub const R_style_Widget_DeviceDefault_SeekBar : Int = 16974165

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Spinner>
pub const R_style_Widget_DeviceDefault_Spinner : Int = 16974172

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_StackView>
pub const R_style_Widget_DeviceDefault_StackView : Int = 16974314

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_Tab>
pub const R_style_Widget_DeviceDefault_Tab : Int = 16974189

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_TabWidget>
pub const R_style_Widget_DeviceDefault_TabWidget : Int = 16974174

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_TextView>
pub const R_style_Widget_DeviceDefault_TextView : Int = 16974150

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_TextView_SpinnerItem>
pub const R_style_Widget_DeviceDefault_TextView_SpinnerItem : Int = 16974179

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_WebTextView>
pub const R_style_Widget_DeviceDefault_WebTextView : Int = 16974175

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DeviceDefault_WebView>
pub const R_style_Widget_DeviceDefault_WebView : Int = 16974176

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DropDownItem>
pub const R_style_Widget_DropDownItem : Int = 16973867

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_DropDownItem_Spinner>
pub const R_style_Widget_DropDownItem_Spinner : Int = 16973868

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_EditText>
pub const R_style_Widget_EditText : Int = 16973859

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ExpandableListView>
pub const R_style_Widget_ExpandableListView : Int = 16973860

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_FastScroll>
pub const R_style_Widget_FastScroll : Int = 16974309

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_FragmentBreadCrumbs>
pub const R_style_Widget_FragmentBreadCrumbs : Int = 16973961

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Gallery>
pub const R_style_Widget_Gallery : Int = 16973877

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_GridView>
pub const R_style_Widget_GridView : Int = 16973874

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo>
pub const R_style_Widget_Holo : Int = 16973962

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar>
pub const R_style_Widget_Holo_ActionBar : Int = 16974004

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_Solid>
pub const R_style_Widget_Holo_ActionBar_Solid : Int = 16974113

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_TabBar>
pub const R_style_Widget_Holo_ActionBar_TabBar : Int = 16974071

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_TabText>
pub const R_style_Widget_Holo_ActionBar_TabText : Int = 16974070

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionBar_TabView>
pub const R_style_Widget_Holo_ActionBar_TabView : Int = 16974069

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton>
pub const R_style_Widget_Holo_ActionButton : Int = 16973999

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton_CloseMode>
pub const R_style_Widget_Holo_ActionButton_CloseMode : Int = 16974003

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton_Overflow>
pub const R_style_Widget_Holo_ActionButton_Overflow : Int = 16974000

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionButton_TextButton>
pub const R_style_Widget_Holo_ActionButton_TextButton : Int = 16974001

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ActionMode>
pub const R_style_Widget_Holo_ActionMode : Int = 16974002

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_AutoCompleteTextView>
pub const R_style_Widget_Holo_AutoCompleteTextView : Int = 16973968

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button>
pub const R_style_Widget_Holo_Button : Int = 16973963

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Borderless>
pub const R_style_Widget_Holo_Button_Borderless : Int = 16974050

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Borderless_Small>
pub const R_style_Widget_Holo_Button_Borderless_Small : Int = 16974106

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Inset>
pub const R_style_Widget_Holo_Button_Inset : Int = 16973965

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Small>
pub const R_style_Widget_Holo_Button_Small : Int = 16973964

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Button_Toggle>
pub const R_style_Widget_Holo_Button_Toggle : Int = 16973966

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CalendarView>
pub const R_style_Widget_Holo_CalendarView : Int = 16974060

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CheckedTextView>
pub const R_style_Widget_Holo_CheckedTextView : Int = 16974297

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CompoundButton_CheckBox>
pub const R_style_Widget_Holo_CompoundButton_CheckBox : Int = 16973969

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CompoundButton_RadioButton>
pub const R_style_Widget_Holo_CompoundButton_RadioButton : Int = 16973986

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_CompoundButton_Star>
pub const R_style_Widget_Holo_CompoundButton_Star : Int = 16973990

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_DatePicker>
pub const R_style_Widget_Holo_DatePicker : Int = 16974063

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_DropDownItem>
pub const R_style_Widget_Holo_DropDownItem : Int = 16973994

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_DropDownItem_Spinner>
pub const R_style_Widget_Holo_DropDownItem_Spinner : Int = 16973995

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_EditText>
pub const R_style_Widget_Holo_EditText : Int = 16973971

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ExpandableListView>
pub const R_style_Widget_Holo_ExpandableListView : Int = 16973972

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_GridView>
pub const R_style_Widget_Holo_GridView : Int = 16973973

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_HorizontalScrollView>
pub const R_style_Widget_Holo_HorizontalScrollView : Int = 16973988

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ImageButton>
pub const R_style_Widget_Holo_ImageButton : Int = 16973974

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light>
pub const R_style_Widget_Holo_Light : Int = 16974005

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar>
pub const R_style_Widget_Holo_Light_ActionBar : Int = 16974049

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_Solid>
pub const R_style_Widget_Holo_Light_ActionBar_Solid : Int = 16974114

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_Solid_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_Solid_Inverse : Int = 16974115

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabBar>
pub const R_style_Widget_Holo_Light_ActionBar_TabBar : Int = 16974074

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabBar_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_TabBar_Inverse : Int = 16974116

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabText>
pub const R_style_Widget_Holo_Light_ActionBar_TabText : Int = 16974073

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabText_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_TabText_Inverse : Int = 16974118

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabView>
pub const R_style_Widget_Holo_Light_ActionBar_TabView : Int = 16974072

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionBar_TabView_Inverse>
pub const R_style_Widget_Holo_Light_ActionBar_TabView_Inverse : Int = 16974117

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionButton>
pub const R_style_Widget_Holo_Light_ActionButton : Int = 16974045

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionButton_CloseMode>
pub const R_style_Widget_Holo_Light_ActionButton_CloseMode : Int = 16974048

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionButton_Overflow>
pub const R_style_Widget_Holo_Light_ActionButton_Overflow : Int = 16974046

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionMode>
pub const R_style_Widget_Holo_Light_ActionMode : Int = 16974047

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ActionMode_Inverse>
pub const R_style_Widget_Holo_Light_ActionMode_Inverse : Int = 16974119

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_AutoCompleteTextView>
pub const R_style_Widget_Holo_Light_AutoCompleteTextView : Int = 16974011

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button>
pub const R_style_Widget_Holo_Light_Button : Int = 16974006

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Borderless_Small>
pub const R_style_Widget_Holo_Light_Button_Borderless_Small : Int = 16974107

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Inset>
pub const R_style_Widget_Holo_Light_Button_Inset : Int = 16974008

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Small>
pub const R_style_Widget_Holo_Light_Button_Small : Int = 16974007

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Button_Toggle>
pub const R_style_Widget_Holo_Light_Button_Toggle : Int = 16974009

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CalendarView>
pub const R_style_Widget_Holo_Light_CalendarView : Int = 16974061

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CheckedTextView>
pub const R_style_Widget_Holo_Light_CheckedTextView : Int = 16974298

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CompoundButton_CheckBox>
pub const R_style_Widget_Holo_Light_CompoundButton_CheckBox : Int = 16974012

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CompoundButton_RadioButton>
pub const R_style_Widget_Holo_Light_CompoundButton_RadioButton : Int = 16974032

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_CompoundButton_Star>
pub const R_style_Widget_Holo_Light_CompoundButton_Star : Int = 16974036

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_DropDownItem>
pub const R_style_Widget_Holo_Light_DropDownItem : Int = 16974040

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_DropDownItem_Spinner>
pub const R_style_Widget_Holo_Light_DropDownItem_Spinner : Int = 16974041

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_EditText>
pub const R_style_Widget_Holo_Light_EditText : Int = 16974014

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ExpandableListView>
pub const R_style_Widget_Holo_Light_ExpandableListView : Int = 16974015

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_GridView>
pub const R_style_Widget_Holo_Light_GridView : Int = 16974016

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_HorizontalScrollView>
pub const R_style_Widget_Holo_Light_HorizontalScrollView : Int = 16974034

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ImageButton>
pub const R_style_Widget_Holo_Light_ImageButton : Int = 16974017

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ListPopupWindow>
pub const R_style_Widget_Holo_Light_ListPopupWindow : Int = 16974043

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ListView>
pub const R_style_Widget_Holo_Light_ListView : Int = 16974018

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ListView_DropDown>
pub const R_style_Widget_Holo_Light_ListView_DropDown : Int = 16974013

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_MediaRouteButton>
pub const R_style_Widget_Holo_Light_MediaRouteButton : Int = 16974294

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_PopupMenu>
pub const R_style_Widget_Holo_Light_PopupMenu : Int = 16974044

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_PopupWindow>
pub const R_style_Widget_Holo_Light_PopupWindow : Int = 16974019

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar>
pub const R_style_Widget_Holo_Light_ProgressBar : Int = 16974020

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Horizontal>
pub const R_style_Widget_Holo_Light_ProgressBar_Horizontal : Int = 16974021

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Inverse>
pub const R_style_Widget_Holo_Light_ProgressBar_Inverse : Int = 16974025

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Large>
pub const R_style_Widget_Holo_Light_ProgressBar_Large : Int = 16974024

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Large_Inverse>
pub const R_style_Widget_Holo_Light_ProgressBar_Large_Inverse : Int = 16974027

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Small>
pub const R_style_Widget_Holo_Light_ProgressBar_Small : Int = 16974022

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Small_Inverse>
pub const R_style_Widget_Holo_Light_ProgressBar_Small_Inverse : Int = 16974026

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ProgressBar_Small_Title>
pub const R_style_Widget_Holo_Light_ProgressBar_Small_Title : Int = 16974023

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_RatingBar>
pub const R_style_Widget_Holo_Light_RatingBar : Int = 16974029

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_RatingBar_Indicator>
pub const R_style_Widget_Holo_Light_RatingBar_Indicator : Int = 16974030

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_RatingBar_Small>
pub const R_style_Widget_Holo_Light_RatingBar_Small : Int = 16974031

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_ScrollView>
pub const R_style_Widget_Holo_Light_ScrollView : Int = 16974033

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_SeekBar>
pub const R_style_Widget_Holo_Light_SeekBar : Int = 16974028

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Spinner>
pub const R_style_Widget_Holo_Light_Spinner : Int = 16974035

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_Tab>
pub const R_style_Widget_Holo_Light_Tab : Int = 16974052

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_TabWidget>
pub const R_style_Widget_Holo_Light_TabWidget : Int = 16974037

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_TextView>
pub const R_style_Widget_Holo_Light_TextView : Int = 16974010

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_TextView_SpinnerItem>
pub const R_style_Widget_Holo_Light_TextView_SpinnerItem : Int = 16974042

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_WebTextView>
pub const R_style_Widget_Holo_Light_WebTextView : Int = 16974038

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Light_WebView>
pub const R_style_Widget_Holo_Light_WebView : Int = 16974039

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ListPopupWindow>
pub const R_style_Widget_Holo_ListPopupWindow : Int = 16973997

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ListView>
pub const R_style_Widget_Holo_ListView : Int = 16973975

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ListView_DropDown>
pub const R_style_Widget_Holo_ListView_DropDown : Int = 16973970

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_MediaRouteButton>
pub const R_style_Widget_Holo_MediaRouteButton : Int = 16974293

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_PopupMenu>
pub const R_style_Widget_Holo_PopupMenu : Int = 16973998

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_PopupWindow>
pub const R_style_Widget_Holo_PopupWindow : Int = 16973976

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar>
pub const R_style_Widget_Holo_ProgressBar : Int = 16973977

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Horizontal>
pub const R_style_Widget_Holo_ProgressBar_Horizontal : Int = 16973978

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Large>
pub const R_style_Widget_Holo_ProgressBar_Large : Int = 16973981

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Small>
pub const R_style_Widget_Holo_ProgressBar_Small : Int = 16973979

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ProgressBar_Small_Title>
pub const R_style_Widget_Holo_ProgressBar_Small_Title : Int = 16973980

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_RatingBar>
pub const R_style_Widget_Holo_RatingBar : Int = 16973983

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_RatingBar_Indicator>
pub const R_style_Widget_Holo_RatingBar_Indicator : Int = 16973984

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_RatingBar_Small>
pub const R_style_Widget_Holo_RatingBar_Small : Int = 16973985

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_ScrollView>
pub const R_style_Widget_Holo_ScrollView : Int = 16973987

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_SeekBar>
pub const R_style_Widget_Holo_SeekBar : Int = 16973982

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Spinner>
pub const R_style_Widget_Holo_Spinner : Int = 16973989

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_Tab>
pub const R_style_Widget_Holo_Tab : Int = 16974051

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_TabWidget>
pub const R_style_Widget_Holo_TabWidget : Int = 16973991

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_TextView>
pub const R_style_Widget_Holo_TextView : Int = 16973967

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_TextView_SpinnerItem>
pub const R_style_Widget_Holo_TextView_SpinnerItem : Int = 16973996

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_WebTextView>
pub const R_style_Widget_Holo_WebTextView : Int = 16973992

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Holo_WebView>
pub const R_style_Widget_Holo_WebView : Int = 16973993

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ImageButton>
pub const R_style_Widget_ImageButton : Int = 16973862

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ImageWell>
pub const R_style_Widget_ImageWell : Int = 16973861

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_KeyboardView>
pub const R_style_Widget_KeyboardView : Int = 16973911

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListPopupWindow>
pub const R_style_Widget_ListPopupWindow : Int = 16973957

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView>
pub const R_style_Widget_ListView : Int = 16973870

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView_DropDown>
pub const R_style_Widget_ListView_DropDown : Int = 16973872

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView_Menu>
pub const R_style_Widget_ListView_Menu : Int = 16973873

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ListView_White>
pub const R_style_Widget_ListView_White : Int = 16973871

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material>
pub const R_style_Widget_Material : Int = 16974413

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar>
pub const R_style_Widget_Material_ActionBar : Int = 16974414

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_Solid>
pub const R_style_Widget_Material_ActionBar_Solid : Int = 16974415

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_TabBar>
pub const R_style_Widget_Material_ActionBar_TabBar : Int = 16974416

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_TabText>
pub const R_style_Widget_Material_ActionBar_TabText : Int = 16974417

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionBar_TabView>
pub const R_style_Widget_Material_ActionBar_TabView : Int = 16974418

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionButton>
pub const R_style_Widget_Material_ActionButton : Int = 16974419

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionButton_CloseMode>
pub const R_style_Widget_Material_ActionButton_CloseMode : Int = 16974420

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionButton_Overflow>
pub const R_style_Widget_Material_ActionButton_Overflow : Int = 16974421

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ActionMode>
pub const R_style_Widget_Material_ActionMode : Int = 16974422

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_AutoCompleteTextView>
pub const R_style_Widget_Material_AutoCompleteTextView : Int = 16974423

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button>
pub const R_style_Widget_Material_Button : Int = 16974424

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ButtonBar>
pub const R_style_Widget_Material_ButtonBar : Int = 16974431

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ButtonBar_AlertDialog>
pub const R_style_Widget_Material_ButtonBar_AlertDialog : Int = 16974432

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Borderless>
pub const R_style_Widget_Material_Button_Borderless : Int = 16974425

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Borderless_Colored>
pub const R_style_Widget_Material_Button_Borderless_Colored : Int = 16974426

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Borderless_Small>
pub const R_style_Widget_Material_Button_Borderless_Small : Int = 16974427

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Colored>
pub const R_style_Widget_Material_Button_Colored : Int = 16974547

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Inset>
pub const R_style_Widget_Material_Button_Inset : Int = 16974428

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Small>
pub const R_style_Widget_Material_Button_Small : Int = 16974429

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Button_Toggle>
pub const R_style_Widget_Material_Button_Toggle : Int = 16974430

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CalendarView>
pub const R_style_Widget_Material_CalendarView : Int = 16974433

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CheckedTextView>
pub const R_style_Widget_Material_CheckedTextView : Int = 16974434

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_CheckBox>
pub const R_style_Widget_Material_CompoundButton_CheckBox : Int = 16974435

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_RadioButton>
pub const R_style_Widget_Material_CompoundButton_RadioButton : Int = 16974436

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_Star>
pub const R_style_Widget_Material_CompoundButton_Star : Int = 16974437

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_CompoundButton_Switch>
pub const R_style_Widget_Material_CompoundButton_Switch : Int = 16974554

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_DatePicker>
pub const R_style_Widget_Material_DatePicker : Int = 16974438

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_DropDownItem>
pub const R_style_Widget_Material_DropDownItem : Int = 16974439

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_DropDownItem_Spinner>
pub const R_style_Widget_Material_DropDownItem_Spinner : Int = 16974440

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_EditText>
pub const R_style_Widget_Material_EditText : Int = 16974441

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ExpandableListView>
pub const R_style_Widget_Material_ExpandableListView : Int = 16974442

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_FastScroll>
pub const R_style_Widget_Material_FastScroll : Int = 16974443

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_GridView>
pub const R_style_Widget_Material_GridView : Int = 16974444

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_HorizontalScrollView>
pub const R_style_Widget_Material_HorizontalScrollView : Int = 16974445

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ImageButton>
pub const R_style_Widget_Material_ImageButton : Int = 16974446

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light>
pub const R_style_Widget_Material_Light : Int = 16974478

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar>
pub const R_style_Widget_Material_Light_ActionBar : Int = 16974479

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_Solid>
pub const R_style_Widget_Material_Light_ActionBar_Solid : Int = 16974480

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_TabBar>
pub const R_style_Widget_Material_Light_ActionBar_TabBar : Int = 16974481

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_TabText>
pub const R_style_Widget_Material_Light_ActionBar_TabText : Int = 16974482

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionBar_TabView>
pub const R_style_Widget_Material_Light_ActionBar_TabView : Int = 16974483

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionButton>
pub const R_style_Widget_Material_Light_ActionButton : Int = 16974484

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionButton_CloseMode>
pub const R_style_Widget_Material_Light_ActionButton_CloseMode : Int = 16974485

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionButton_Overflow>
pub const R_style_Widget_Material_Light_ActionButton_Overflow : Int = 16974486

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ActionMode>
pub const R_style_Widget_Material_Light_ActionMode : Int = 16974487

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_AutoCompleteTextView>
pub const R_style_Widget_Material_Light_AutoCompleteTextView : Int = 16974488

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button>
pub const R_style_Widget_Material_Light_Button : Int = 16974489

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ButtonBar>
pub const R_style_Widget_Material_Light_ButtonBar : Int = 16974496

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ButtonBar_AlertDialog>
pub const R_style_Widget_Material_Light_ButtonBar_AlertDialog : Int = 16974497

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Borderless>
pub const R_style_Widget_Material_Light_Button_Borderless : Int = 16974490

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Borderless_Colored>
pub const R_style_Widget_Material_Light_Button_Borderless_Colored : Int = 16974491

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Borderless_Small>
pub const R_style_Widget_Material_Light_Button_Borderless_Small : Int = 16974492

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Inset>
pub const R_style_Widget_Material_Light_Button_Inset : Int = 16974493

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Small>
pub const R_style_Widget_Material_Light_Button_Small : Int = 16974494

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Button_Toggle>
pub const R_style_Widget_Material_Light_Button_Toggle : Int = 16974495

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CalendarView>
pub const R_style_Widget_Material_Light_CalendarView : Int = 16974498

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CheckedTextView>
pub const R_style_Widget_Material_Light_CheckedTextView : Int = 16974499

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_CheckBox>
pub const R_style_Widget_Material_Light_CompoundButton_CheckBox : Int = 16974500

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_RadioButton>
pub const R_style_Widget_Material_Light_CompoundButton_RadioButton : Int = 16974501

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_Star>
pub const R_style_Widget_Material_Light_CompoundButton_Star : Int = 16974502

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_CompoundButton_Switch>
pub const R_style_Widget_Material_Light_CompoundButton_Switch : Int = 16974555

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_DatePicker>
pub const R_style_Widget_Material_Light_DatePicker : Int = 16974503

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_DropDownItem>
pub const R_style_Widget_Material_Light_DropDownItem : Int = 16974504

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_DropDownItem_Spinner>
pub const R_style_Widget_Material_Light_DropDownItem_Spinner : Int = 16974505

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_EditText>
pub const R_style_Widget_Material_Light_EditText : Int = 16974506

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ExpandableListView>
pub const R_style_Widget_Material_Light_ExpandableListView : Int = 16974507

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_FastScroll>
pub const R_style_Widget_Material_Light_FastScroll : Int = 16974508

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_GridView>
pub const R_style_Widget_Material_Light_GridView : Int = 16974509

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_HorizontalScrollView>
pub const R_style_Widget_Material_Light_HorizontalScrollView : Int = 16974510

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ImageButton>
pub const R_style_Widget_Material_Light_ImageButton : Int = 16974511

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ListPopupWindow>
pub const R_style_Widget_Material_Light_ListPopupWindow : Int = 16974512

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ListView>
pub const R_style_Widget_Material_Light_ListView : Int = 16974513

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ListView_DropDown>
pub const R_style_Widget_Material_Light_ListView_DropDown : Int = 16974514

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_MediaRouteButton>
pub const R_style_Widget_Material_Light_MediaRouteButton : Int = 16974515

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_NumberPicker>
pub const R_style_Widget_Material_Light_NumberPicker : Int = 16974557

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_PopupMenu>
pub const R_style_Widget_Material_Light_PopupMenu : Int = 16974516

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_PopupMenu_Overflow>
pub const R_style_Widget_Material_Light_PopupMenu_Overflow : Int = 16974517

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_PopupWindow>
pub const R_style_Widget_Material_Light_PopupWindow : Int = 16974518

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar>
pub const R_style_Widget_Material_Light_ProgressBar : Int = 16974519

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Horizontal>
pub const R_style_Widget_Material_Light_ProgressBar_Horizontal : Int = 16974520

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Inverse>
pub const R_style_Widget_Material_Light_ProgressBar_Inverse : Int = 16974521

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Large>
pub const R_style_Widget_Material_Light_ProgressBar_Large : Int = 16974522

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Large_Inverse>
pub const R_style_Widget_Material_Light_ProgressBar_Large_Inverse : Int = 16974523

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Small>
pub const R_style_Widget_Material_Light_ProgressBar_Small : Int = 16974524

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Small_Inverse>
pub const R_style_Widget_Material_Light_ProgressBar_Small_Inverse : Int = 16974525

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ProgressBar_Small_Title>
pub const R_style_Widget_Material_Light_ProgressBar_Small_Title : Int = 16974526

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_RatingBar>
pub const R_style_Widget_Material_Light_RatingBar : Int = 16974527

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_RatingBar_Indicator>
pub const R_style_Widget_Material_Light_RatingBar_Indicator : Int = 16974528

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_RatingBar_Small>
pub const R_style_Widget_Material_Light_RatingBar_Small : Int = 16974529

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_ScrollView>
pub const R_style_Widget_Material_Light_ScrollView : Int = 16974530

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_SearchView>
pub const R_style_Widget_Material_Light_SearchView : Int = 16974531

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_SeekBar>
pub const R_style_Widget_Material_Light_SeekBar : Int = 16974532

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_SegmentedButton>
pub const R_style_Widget_Material_Light_SegmentedButton : Int = 16974533

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Spinner>
pub const R_style_Widget_Material_Light_Spinner : Int = 16974535

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Spinner_Underlined>
pub const R_style_Widget_Material_Light_Spinner_Underlined : Int = 16974536

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_StackView>
pub const R_style_Widget_Material_Light_StackView : Int = 16974534

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_Tab>
pub const R_style_Widget_Material_Light_Tab : Int = 16974537

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TabWidget>
pub const R_style_Widget_Material_Light_TabWidget : Int = 16974538

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TextView>
pub const R_style_Widget_Material_Light_TextView : Int = 16974539

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TextView_SpinnerItem>
pub const R_style_Widget_Material_Light_TextView_SpinnerItem : Int = 16974540

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_TimePicker>
pub const R_style_Widget_Material_Light_TimePicker : Int = 16974541

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_WebTextView>
pub const R_style_Widget_Material_Light_WebTextView : Int = 16974542

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Light_WebView>
pub const R_style_Widget_Material_Light_WebView : Int = 16974543

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ListPopupWindow>
pub const R_style_Widget_Material_ListPopupWindow : Int = 16974447

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ListView>
pub const R_style_Widget_Material_ListView : Int = 16974448

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ListView_DropDown>
pub const R_style_Widget_Material_ListView_DropDown : Int = 16974449

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_MediaRouteButton>
pub const R_style_Widget_Material_MediaRouteButton : Int = 16974450

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_NumberPicker>
pub const R_style_Widget_Material_NumberPicker : Int = 16974556

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_PopupMenu>
pub const R_style_Widget_Material_PopupMenu : Int = 16974451

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_PopupMenu_Overflow>
pub const R_style_Widget_Material_PopupMenu_Overflow : Int = 16974452

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_PopupWindow>
pub const R_style_Widget_Material_PopupWindow : Int = 16974453

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar>
pub const R_style_Widget_Material_ProgressBar : Int = 16974454

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Horizontal>
pub const R_style_Widget_Material_ProgressBar_Horizontal : Int = 16974455

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Large>
pub const R_style_Widget_Material_ProgressBar_Large : Int = 16974456

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Small>
pub const R_style_Widget_Material_ProgressBar_Small : Int = 16974457

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ProgressBar_Small_Title>
pub const R_style_Widget_Material_ProgressBar_Small_Title : Int = 16974458

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_RatingBar>
pub const R_style_Widget_Material_RatingBar : Int = 16974459

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_RatingBar_Indicator>
pub const R_style_Widget_Material_RatingBar_Indicator : Int = 16974460

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_RatingBar_Small>
pub const R_style_Widget_Material_RatingBar_Small : Int = 16974461

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_ScrollView>
pub const R_style_Widget_Material_ScrollView : Int = 16974462

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SearchView>
pub const R_style_Widget_Material_SearchView : Int = 16974463

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SeekBar>
pub const R_style_Widget_Material_SeekBar : Int = 16974464

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SeekBar_Discrete>
pub const R_style_Widget_Material_SeekBar_Discrete : Int = 16974553

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_SegmentedButton>
pub const R_style_Widget_Material_SegmentedButton : Int = 16974465

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Spinner>
pub const R_style_Widget_Material_Spinner : Int = 16974467

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Spinner_Underlined>
pub const R_style_Widget_Material_Spinner_Underlined : Int = 16974468

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_StackView>
pub const R_style_Widget_Material_StackView : Int = 16974466

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Tab>
pub const R_style_Widget_Material_Tab : Int = 16974469

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TabWidget>
pub const R_style_Widget_Material_TabWidget : Int = 16974470

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TextView>
pub const R_style_Widget_Material_TextView : Int = 16974471

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TextView_SpinnerItem>
pub const R_style_Widget_Material_TextView_SpinnerItem : Int = 16974472

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_TimePicker>
pub const R_style_Widget_Material_TimePicker : Int = 16974473

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Toolbar>
pub const R_style_Widget_Material_Toolbar : Int = 16974474

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_Toolbar_Button_Navigation>
pub const R_style_Widget_Material_Toolbar_Button_Navigation : Int = 16974475

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_WebTextView>
pub const R_style_Widget_Material_WebTextView : Int = 16974476

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Material_WebView>
pub const R_style_Widget_Material_WebView : Int = 16974477

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_PopupMenu>
pub const R_style_Widget_PopupMenu : Int = 16973958

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_PopupWindow>
pub const R_style_Widget_PopupWindow : Int = 16973878

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar>
pub const R_style_Widget_ProgressBar : Int = 16973852

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Horizontal>
pub const R_style_Widget_ProgressBar_Horizontal : Int = 16973855

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Inverse>
pub const R_style_Widget_ProgressBar_Inverse : Int = 16973915

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Large>
pub const R_style_Widget_ProgressBar_Large : Int = 16973853

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Large_Inverse>
pub const R_style_Widget_ProgressBar_Large_Inverse : Int = 16973916

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Small>
pub const R_style_Widget_ProgressBar_Small : Int = 16973854

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ProgressBar_Small_Inverse>
pub const R_style_Widget_ProgressBar_Small_Inverse : Int = 16973917

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_RatingBar>
pub const R_style_Widget_RatingBar : Int = 16973857

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_ScrollView>
pub const R_style_Widget_ScrollView : Int = 16973869

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_SeekBar>
pub const R_style_Widget_SeekBar : Int = 16973856

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Spinner>
pub const R_style_Widget_Spinner : Int = 16973864

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Spinner_DropDown>
pub const R_style_Widget_Spinner_DropDown : Int = 16973955

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_StackView>
pub const R_style_Widget_StackView : Int = 16974310

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TabWidget>
pub const R_style_Widget_TabWidget : Int = 16973876

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TextView>
pub const R_style_Widget_TextView : Int = 16973858

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TextView_PopupMenu>
pub const R_style_Widget_TextView_PopupMenu : Int = 16973865

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_TextView_SpinnerItem>
pub const R_style_Widget_TextView_SpinnerItem : Int = 16973866

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Toolbar>
pub const R_style_Widget_Toolbar : Int = 16974311

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_Toolbar_Button_Navigation>
pub const R_style_Widget_Toolbar_Button_Navigation : Int = 16974312

/// Docs: <https://developer.android.com/reference/android/R.style#Widget_WebView>
pub const R_style_Widget_WebView : Int = 16973875

let m_r_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/R$style", b"<init>", b"()V", false)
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

pub fn[T : @JniRuntime.JavaObject] R_style::cast(obj : T) -> R_style? {
  @JniRuntime.cast(obj.as_jobject())
}

