program _1813_BLIP_Batch;
{ _1813_BLIP_Batch - zCaption-BLIP Batch (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPBatch;
{$R *.res}

var
  BLPBatchForm: TBLPBatch;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 批量描述队列 / Batch';
  Application.CreateForm(TBLPBatch, BLPBatchForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
