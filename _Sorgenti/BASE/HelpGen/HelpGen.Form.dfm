object HelpForm: THelpForm
  Left = 0
  Top = 0
  Caption = 'Guide'
  ClientHeight = 697
  ClientWidth = 1015
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object dxRichEditControl: TdxRichEditControl
    Left = 0
    Top = 0
    Width = 1015
    Height = 697
    Align = alClient
    Options.DocumentSaveOptions.DefaultFormat = OpenXml
    Options.Fields.UseCurrentCultureDateTimeFormat = True
    TabOrder = 0
    MeasurementUnit = Centimeter
  end
end
