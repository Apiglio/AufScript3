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
    public
        Dispatcher:TAufs3_Worker;
        RoutineMap:TAufs3_Routine;
    public
        constructor Create;
        destructor Destroy; override;
    end;

implementation


{ TAufScript3 }

constructor TAufScript3.Create;
begin
    inherited Create;
    RoutineMap:=TAufs3_Routine.Create;
    Dispatcher:=TAufs3_Worker.Create;
end;

destructor TAufScript3.Destroy;
begin
    Dispatcher.Free;
    RoutineMap.Free;
    inherited Destroy;
end;


end.

