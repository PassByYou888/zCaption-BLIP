program _1818_BLIP_CaptionCards;
{ _1818_BLIP_CaptionCards - zCaption-BLIP CaptionCards (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPCaptionCards;
{$R *.res}

var
  BLPCaptionCardsForm: TBLPCaptionCards;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 图文卡片 / CaptionCards';
  Application.CreateForm(TBLPCaptionCards, BLPCaptionCardsForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
