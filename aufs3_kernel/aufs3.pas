//AufScript3 interface

unit aufs3;

{$mode objfpc}{$H+}

interface

uses
    {$ifdef UNIX}
    cthreads, cmem,
    {$endif}
    Classes, SysUtils,
    aufs3_worker, aufs3_routine;

const
    aufs3_version = '3.0.1';
    aufs3_author = 'Apiglio';
    {$ifdef WINDOWS}
        aufs3_platform = 'Windows';
    {$else}{$ifdef UNIX}
        aufs3_platform = 'UNIX';
    {$else}
        {$error 'Unexpected Platform'}
    {$endif}{$endif}
    {$ifdef cpu64}
        aufs3_cpu = '64bits';
    {$else}{$ifdef cpu32}
        aufs3_cpu = '32bits';
    {$else}
        {$error 'Unexpected CPU'}
    {$endif}{$endif}

type
    TAufScript3 = class
    protected
        FDispatcher:TAufs3_Worker;
        FRoutineMap:TAufs3_Routine;
    public
        property RoutineMap:TAufs3_Routine read FRoutineMap;
    public
        procedure Start;
        procedure Halt;
        constructor Create;
        destructor Destroy; override;
    end;

implementation


{ TAufScript3 }

procedure TAufScript3.Start;
begin
    FDispatcher.Run;
end;

procedure TAufScript3.Halt;
begin
    FDispatcher.Hold;
    FDispatcher.Reset;
end;

constructor TAufScript3.Create;
begin
    inherited Create;
    FRoutineMap:=TAufs3_Routine.Create;
    FDispatcher:=TAufs3_Worker.Create;
    FDispatcher.CurrentPoint:=FRoutineMap;
end;

destructor TAufScript3.Destroy;
begin
    FDispatcher.Free;
    FRoutineMap.Free;
    inherited Destroy;
end;


end.

