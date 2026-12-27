program _1811_BLIP_Studio;
{ _1811_BLIP_Studio - zCaption-BLIP Studio (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPStudio;
{$R *.res}

var
  BLPStudioForm: TBLPStudio;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 单图描述工作台 / Studio';
  Application.CreateForm(TBLPStudio, BLPStudioForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
