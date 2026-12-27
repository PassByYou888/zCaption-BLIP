program _1814_BLIP_Compare;
{ _1814_BLIP_Compare - zCaption-BLIP Compare (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPCompare;
{$R *.res}

var
  BLPCompareForm: TBLPCompare;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 同图多模型对比 / Compare';
  Application.CreateForm(TBLPCompare, BLPCompareForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
