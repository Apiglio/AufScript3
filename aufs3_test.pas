unit aufs3_test;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, Forms, Controls, Graphics, Dialogs,
  Apiglio_Useful, aufscript_frame,
  aufs3;

type

  { TForm_AufScript3_Test }

  TForm_AufScript3_Test = class(TForm)
    Frame_AufScript1: TFrame_AufScript;
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form_AufScript3_Test: TForm_AufScript3_Test;

implementation

{$R *.lfm}
procedure Aufs3_Test(Sender:TObject);
var AAuf:TAuf;
    AufScpt:TAufScript;
    aufs3:TAufScript3;
begin
    AufScpt:=Sender as TAufScript;
    AAuf:=AufScpt.Auf as TAuf;
    aufs3:=TAufScript3.Create;
    try
        aufs3.Start;
    finally
        aufs3.Free;
    end;
end;


{ TForm_AufScript3_Test }

procedure TForm_AufScript3_Test.FormCreate(Sender: TObject);
begin
    Frame_AufScript1.AufGenerator;
    Frame_AufScript1.Auf.Script.add_func('aufs3',@Aufs3_Test,'','测试AufScript3');
end;

end.

