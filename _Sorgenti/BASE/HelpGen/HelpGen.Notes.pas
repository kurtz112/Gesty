// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-09
// ---------------------------------------------------------------------------

unit HelpGen.Notes;

// Note dell'ente: file "<Modulo> - Note.docx" che accompagna la guida ufficiale
// "<Modulo>.docx". La guida ufficiale viene sostituita a ogni aggiornamento, il
// file delle note resta dell'ente e gli aggiornamenti non lo toccano.
//
// Unit riusabile: non dipende da nessuna unit dell'applicazione (vale per Gesty e per WT).

interface

uses
  System.SysUtils,
  System.IOUtils,
  dxRichEdit.Types,
  dxRichEdit.NativeApi;

const
  // Suffisso del nome dei file con le note dell'ente
  HelpNotesSuffix = ' - Note';
  // Titolo del capitolo con cui le note vengono accodate alla guida
  HelpNotesTitle = 'Note dell''ente';

// Vero se il file, qualunque estensione abbia, e' un file di note dell'ente
function IsHelpNotesFile(const FileName: string): Boolean;
// Nome del file delle note che accompagna una guida: stessa cartella e stessa
// estensione, con il suffisso delle note. Un file di note resta invariato.
function HelpNotesFileName(const GuideFileName: string): string;
// Accoda in fondo al documento il capitolo "Note dell'ente" col contenuto del
// file delle note della guida. Non salva niente. Vero se le note esistono.
function AppendHelpNotes(const Document: IdxRichEditDocument; const GuideFileName: string): Boolean;

implementation

function IsHelpNotesFile(const FileName: string): Boolean;
begin
  Result := TPath.GetFileNameWithoutExtension(FileName).EndsWith(HelpNotesSuffix, True);
end;

function HelpNotesFileName(const GuideFileName: string): string;
begin
  if IsHelpNotesFile(GuideFileName) then
    Result := GuideFileName
  else
    Result := ChangeFileExt(GuideFileName, '') + HelpNotesSuffix + ExtractFileExt(GuideFileName);
end;

// Stile del titolo di primo livello: la ricerca per nome distingue le
// maiuscole, quindi si provano i nomi con cui arriva da Word e dall'editor
function StileIntestazione(const Document: IdxRichEditDocument): IdxRichEditParagraphStyle;
const
  NomiStile: array [0 .. 3] of string = ('heading 1', 'Heading 1', 'Titolo 1', 'Heading1');
var
  NomeStile: string;
begin
  for NomeStile in NomiStile do
  begin
    Result := Document.ParagraphStyles[NomeStile];

    if Assigned(Result) then
      Exit;
  end;

  Result := nil;
end;

function AppendHelpNotes(const Document: IdxRichEditDocument; const GuideFileName: string): Boolean;
var
  FileNameNote: string;
  ParagrafoTitolo: IdxRichEditParagraph;
  IntervalloTitolo: IdxRichEditDocumentRange;
  Stile: IdxRichEditParagraphStyle;
  Caratteri: IdxRichEditCharacterProperties;
begin
  FileNameNote := HelpNotesFileName(GuideFileName);
  Result := TFile.Exists(FileNameNote);

  if not Result then
    Exit;

  // paragrafo nuovo in fondo alla guida, con il titolo del capitolo
  ParagrafoTitolo := Document.AppendParagraph;
  IntervalloTitolo := Document.AppendText(HelpNotesTitle);

  Stile := StileIntestazione(Document);

  if Assigned(Stile) then
    ParagrafoTitolo.Style := Stile
  else
  begin
    Caratteri := Document.BeginUpdateCharacters(IntervalloTitolo);
    try
      Caratteri.Bold := True;
    finally
      Document.EndUpdateCharacters(Caratteri);
    end;
  end;

  // AppendDocumentContent apre da se' un paragrafo nuovo prima del contenuto
  Document.AppendDocumentContent(FileNameNote, TdxRichEditDocumentFormat.OpenXML);
end;

end.
