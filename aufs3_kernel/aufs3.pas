//AufScript3 interface

unit aufs3;

{$mode objfpc}{$H+}

interface

uses
    {$ifdef UNIX}
    cthreads, cmem,
    {$endif}
    Classes, SysUtils;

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

implementation

end.

