program _1812_BLIP_FastSnap;
{ _1812_BLIP_FastSnap - zCaption-BLIP FastSnap (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPFastSnap;

var
  BLPFastSnapForm: TBLPFastSnap;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := False;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 快拍连击 / FastSnap';
  Application.CreateForm(TBLPFastSnap, BLPFastSnapForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
