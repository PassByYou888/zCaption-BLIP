program _1817_BLIP_WordBoard;
{ _1817_BLIP_WordBoard - zCaption-BLIP WordBoard (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPWordBoard;
{$R *.res}

var
  BLPWordBoardForm: TBLPWordBoard;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 描述词板 / WordBoard';
  Application.CreateForm(TBLPWordBoard, BLPWordBoardForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
