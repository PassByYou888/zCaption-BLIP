program _1815_BLIP_Gallery;
{ _1815_BLIP_Gallery - zCaption-BLIP Gallery (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:caption  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, CapBLPGallery;
{$R *.res}

var
  BLPGalleryForm: TBLPGallery;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'BLIP Paperlight · 图库浏览描述 / Gallery';
  Application.CreateForm(TBLPGallery, BLPGalleryForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.
