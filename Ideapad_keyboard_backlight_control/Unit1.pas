unit Unit1;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  Winapi.Windows,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Memo, FMX.Memo.Types, FMX.ScrollBox;

type
  TForm1 = class(TForm)
    procedure FormCreate(Sender: TObject);
  private
    FMemo: TMemo;
    procedure Log(const AMsg: string);
    procedure BtnProbeClick(Sender: TObject);
    procedure BtnOffClick(Sender: TObject);
    procedure BtnLowClick(Sender: TObject);
    procedure BtnHighClick(Sender: TObject);
    procedure BtnAutoClick(Sender: TObject);
    function SendEnergyDrv20C4(ACmd, AParam: DWORD; out AOutVal: DWORD): Boolean;
    procedure SetIdeaPadBacklight(ALevel: Integer);
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}

const
  IOCTL_ENERGY_CMD = $831020C4;

procedure TForm1.Log(const AMsg: string);
begin
  if Assigned(FMemo) then
  begin
    FMemo.Lines.Add(FormatDateTime('hh:nn:ss', Now) + ' - ' + AMsg);
    FMemo.GoToTextEnd;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  TopBar: TPanel;
  BtnProbe, BtnOff, BtnLow, BtnHigh, BtnAuto: TButton;
begin
  Caption := 'IdeaPad 5 Keyboard Backlight Control';
  Width := 620;
  Height := 400;

  TopBar := TPanel.Create(Self);
  TopBar.Parent := Self;
  TopBar.Align := TAlignLayout.Top;
  TopBar.Height := 48;

  BtnProbe := TButton.Create(Self);
  BtnProbe.Parent := TopBar;
  BtnProbe.Position.X := 8;
  BtnProbe.Position.Y := 8;
  BtnProbe.Width := 105;
  BtnProbe.Height := 32;
  BtnProbe.Text := 'Probe Status';
  BtnProbe.OnClick := BtnProbeClick;

  BtnOff := TButton.Create(Self);
  BtnOff.Parent := TopBar;
  BtnOff.Position.X := 125;
  BtnOff.Position.Y := 8;
  BtnOff.Width := 95;
  BtnOff.Height := 32;
  BtnOff.Text := '0: Off';
  BtnOff.OnClick := BtnOffClick;

  BtnLow := TButton.Create(Self);
  BtnLow.Parent := TopBar;
  BtnLow.Position.X := 228;
  BtnLow.Position.Y := 8;
  BtnLow.Width := 95;
  BtnLow.Height := 32;
  BtnLow.Text := '1: Low';
  BtnLow.OnClick := BtnLowClick;

  BtnHigh := TButton.Create(Self);
  BtnHigh.Parent := TopBar;
  BtnHigh.Position.X := 331;
  BtnHigh.Position.Y := 8;
  BtnHigh.Width := 95;
  BtnHigh.Height := 32;
  BtnHigh.Text := '2: High';
  BtnHigh.OnClick := BtnHighClick;

  BtnAuto := TButton.Create(Self);
  BtnAuto.Parent := TopBar;
  BtnAuto.Position.X := 434;
  BtnAuto.Position.Y := 8;
  BtnAuto.Width := 105;
  BtnAuto.Height := 32;
  BtnAuto.Text := '3: Auto (HW)';
  BtnAuto.OnClick := BtnAutoClick;

  FMemo := TMemo.Create(Self);
  FMemo.Parent := Self;
  FMemo.Align := TAlignLayout.Client;
  FMemo.Margins.Rect := RectF(8, 8, 8, 8);
  FMemo.ReadOnly := True;

  Log('Ready. Click "Probe Status" or test 0 / 1 / 2 / Auto.');
end;

function TForm1.SendEnergyDrv20C4(ACmd, AParam: DWORD; out AOutVal: DWORD): Boolean;
var
  hDev: THandle;
  InBuf: array[0..1] of DWORD;
  BytesReturned: DWORD;
begin
  Result := False;
  AOutVal := 0;

  hDev := CreateFileW('\\.\EnergyDrv', GENERIC_READ or GENERIC_WRITE,
    FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0);

  if hDev = INVALID_HANDLE_VALUE then
  begin
    Log('Cannot open \\.\EnergyDrv (Err ' + IntToStr(GetLastError) + ')');
    Exit;
  end;

  try
    InBuf[0] := ACmd;
    InBuf[1] := AParam;
    BytesReturned := 0;
    if DeviceIoControl(hDev, IOCTL_ENERGY_CMD, @InBuf[0], SizeOf(InBuf),
      @AOutVal, SizeOf(AOutVal), BytesReturned, nil) then
      Result := True
    else
      Log(Format('IOCTL 0x%x Cmd 0x%x failed (Err %d)', [IOCTL_ENERGY_CMD, ACmd, GetLastError]));
  finally
    CloseHandle(hDev);
  end;
end;

procedure TForm1.BtnProbeClick(Sender: TObject);
var
  OutVal: DWORD;
begin
  Log('=== Probing EnergyDrv ($831020C4 Cmd $14) ===');
  if SendEnergyDrv20C4($14, 0, OutVal) then
    Log(Format('Cmd $14 (Kbd Backlight Query) -> Out=0x%x', [OutVal]));
end;

procedure TForm1.SetIdeaPadBacklight(ALevel: Integer);
var
  OutVal: DWORD;
  ShiftedParam: DWORD;
begin
  Log(Format('--- Setting Backlight Level %d via Cmd $15 ---', [ALevel]));

  // Variante A: Direktwert (0, 1, 2, 3)
  if SendEnergyDrv20C4($15, DWORD(ALevel), OutVal) then
    Log(Format('Cmd $15 Param %d -> Out=0x%x', [ALevel, OutVal]));

  // Variante B: High-Word-Shift ($00000, $10000, $20000, $30000)
  ShiftedParam := DWORD(ALevel) shl 16;
  if SendEnergyDrv20C4($15, ShiftedParam, OutVal) then
    Log(Format('Cmd $15 Param 0x%x -> Out=0x%x', [ShiftedParam, OutVal]));
end;

procedure TForm1.BtnOffClick(Sender: TObject);
begin
  SetIdeaPadBacklight(0);
end;

procedure TForm1.BtnLowClick(Sender: TObject);
begin
  SetIdeaPadBacklight(1);
end;

procedure TForm1.BtnHighClick(Sender: TObject);
begin
  SetIdeaPadBacklight(2);
end;

procedure TForm1.BtnAutoClick(Sender: TObject);
begin
  SetIdeaPadBacklight(3);
end;

end.

