program _1816_BLIP_Diag;
{ _1816_BLIP_Diag - zCaption-BLIP Diag (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPDiag;
{$R *.res}

var
  BLPDiagForm: TBLPDiag;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 服务体检 / Diag';
  Application.CreateForm(TBLPDiag, BLPDiagForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
