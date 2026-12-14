// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-14
// ---------------------------------------------------------------------------

unit HelpGen.Index;

// Indice a testo pieno in memoria delle guide (.docx) e delle note dell'ente.
//
// Si costruisce alla prima ricerca, non all'apertura della form: Refresh legge
// con il motore RichEdit senza finestra (TdxRichEditDocumentServer) le sole
// guide nuove o cambiate dall'ultima volta (confronto per data del file) e
// toglie quelle sparite. Dopo, Search scorre il testo in memoria.
//
// La ricerca non distingue maiuscole, accenti e apostrofi tipografici ("perche"
// trova "perché"); piu' parole vogliono dire tutte presenti nello stesso
// paragrafo; fra virgolette si cerca la frase esatta. La normalizzazione
// mantiene la lunghezza del testo: le posizioni trovate valgono anche sul testo
// originale.
//
// Unit riusabile: non dipende da nessuna unit dell'applicazione (vale per Gesty e per WT).

interface

uses
  System.SysUtils,
  System.Classes,
  System.Types,
  System.IOUtils,
  System.Character,
  System.Generics.Collections,
  System.Generics.Defaults,
  System.Zip,
  dxRichEdit.Types,
  dxRichEdit.NativeApi,
  dxRichEdit.Options,
  dxRichEdit.DocumentServer,
  dxRichEdit.OpenXML,
  dxRichEdit.Control,
  dxRichEdit.Platform.Win.Control,
  dxRichEdit.Control.Core,
  HelpGen.Notes;

const
  // Frammenti mostrati al massimo per ogni guida nell'elenco dei risultati
  GuideIndexMaxHitsPerGuide = 8;

type
  TGuideEntry = class
  public
    FileName: string; // file letto (guida ufficiale o file delle note)
    GuideFileName: string; // guida ufficiale a cui appartiene
    IsNotes: Boolean;
    Title: string;
    Stamp: TDateTime;
    Paragraphs: TArray<string>; // testo originale, un elemento per paragrafo
    Normalized: TArray<string>; // stesso testo, normalizzato per la ricerca
    SectionIndex: TArray<Integer>; // per ogni paragrafo, indice in Sections
    Sections: TArray<string>;
  end;

  TGuideHit = record
    IsNotes: Boolean;
    Section: string;
    Snippet: string;
    // tratto del paragrafo trovato, normalizzato e senza puntini: serve a portare il testo sul punto
    Excerpt: string;
  end;

  TGuideResult = class
  public
    GuideFileName: string;
    Title: string;
    TitleMatch: Boolean;
    HitCount: Integer;
    Hits: TArray<TGuideHit>; // al massimo GuideIndexMaxHitsPerGuide
  end;

  TGuideIndexProgress = reference to procedure(Current, Total: Integer);

  TGuideIndex = class
  private
    FFolder: string;
    FEntries: TObjectDictionary<string, TGuideEntry>;
    FBuilt: Boolean;
    // Titoli letti in fretta dal file (senza il motore RichEdit): servono all'elenco e ai collegamenti
    FTitles: TDictionary<string, string>;
    FTitleStamps: TDictionary<string, TDateTime>;
    FTitleFiles: TDictionary<string, string>; // percorso con le maiuscole originali
    function ListFiles: TArray<string>;
    function ReadEntry(Server: TdxRichEditDocumentServer; const FileName: string): TGuideEntry;
    function FindOfficialTitle(const GuideFileName: string): string;
    procedure AddHits(Result: TGuideResult; Entry: TGuideEntry; const Terms: TArray<string>);
  public
    constructor Create(const Folder: string);
    destructor Destroy; override;
    // Allinea l'indice ai file: legge solo i nuovi o cambiati. La prima volta e' la costruzione.
    procedure Refresh(const OnProgress: TGuideIndexProgress = nil);
    // Legge in pochi millisecondi il titolo (stile Title) delle guide nuove o cambiate: e' l'unica lettura all'apertura
    procedure RefreshTitles;
    // Rilegge una guida (o le sue note) dopo un salvataggio
    procedure UpdateFile(const FileName: string);
    // Risultati ordinati: titolo trovato prima, poi per numero di paragrafi. Li libera chi chiama.
    function Search(const Query: string): TObjectList<TGuideResult>;
    // Titolo (stile Title) di una guida gia' letta; vuoto se l'indice non la conosce
    function TitleOf(const GuideFileName: string): string;
    // Titoli e file di tutte le guide ufficiali: servono ai collegamenti fra guide
    function GuideTitles: TArray<TPair<string, string>>;
    property Built: Boolean read FBuilt;
    property Folder: string read FFolder;
  end;

// Titolo (stile Title) di un .docx, letto dal suo XML senza aprirlo con il motore RichEdit; vuoto se non c'e'
function ReadGuideTitleFast(const FileName: string): string;
// Minuscolo, senza accenti e senza apostrofi tipografici, a pari lunghezza
function NormalizeGuideText(const Text: string): string;
// Termini di una domanda gia' normalizzati: le parole separate da spazi, la frase fra virgolette intera
function GuideQueryTerms(const Query: string): TArray<string>;

implementation

function NormalizeGuideText(const Text: string): string;
var
  I: Integer;
  C: Char;
begin
  SetLength(Result, Length(Text));

  for I := 1 to Length(Text) do
  begin
    C := Text[I];

    case Ord(C) of
      $C0 .. $C5, $E0 .. $E5:
        C := 'a';
      $C7, $E7:
        C := 'c';
      $C8 .. $CB, $E8 .. $EB:
        C := 'e';
      $CC .. $CF, $EC .. $EF:
        C := 'i';
      $D2 .. $D6, $F2 .. $F6:
        C := 'o';
      $D9 .. $DC, $F9 .. $FC:
        C := 'u';
      $2018, $2019:
        C := '''';
      $201C, $201D:
        C := '"';
      $A0, 9, 10, 13, 11, 7, 1:
        C := ' ';
    else
      C := C.ToLower;
    end;

    Result[I] := C;
  end;
end;

function GuideQueryTerms(const Query: string): TArray<string>;
var
  Terms: TList<string>;
  Text, Term: string;
  I: Integer;
  InQuotes: Boolean;

  procedure CloseTerm;
  begin
    Term := Term.Trim;

    if not Term.IsEmpty then
      Terms.Add(Term);

    Term := '';
  end;

begin
  Terms := TList<string>.Create;
  try
    Text := NormalizeGuideText(Query);
    Term := '';
    InQuotes := False;

    for I := 1 to Length(Text) do
      if Text[I] = '"' then
      begin
        CloseTerm;
        InQuotes := not InQuotes;
      end
      else
        if (Text[I] = ' ') and (not InQuotes) then
          CloseTerm
        else
          Term := Term + Text[I];

    CloseTerm;
    Result := Terms.ToArray;
  finally
    FreeAndNil(Terms);
  end;
end;

function DecodeXmlText(const Text: string): string;
var
  Position, Finale, Code: Integer;
  Entity: string;
begin
  Result := '';
  Position := 1;

  while Position <= Length(Text) do
  begin
    if Text[Position] = '&' then
    begin
      Finale := Pos(';', Text, Position);

      if (Finale > Position) and (Finale - Position <= 8) then
      begin
        Entity := Copy(Text, Position + 1, Finale - Position - 1);

        if Entity = 'amp' then
          Result := Result + '&'
        else
          if Entity = 'lt' then
            Result := Result + '<'
          else
            if Entity = 'gt' then
              Result := Result + '>'
            else
              if Entity = 'quot' then
                Result := Result + '"'
              else
                if Entity = 'apos' then
                  Result := Result + ''''
                else
                  if (Length(Entity) > 1) and (Entity[1] = '#') then
                  begin
                    if (Entity[2] = 'x') or (Entity[2] = 'X') then
                      Code := StrToIntDef('$' + Copy(Entity, 3, MaxInt), 32)
                    else
                      Code := StrToIntDef(Copy(Entity, 2, MaxInt), 32);

                    Result := Result + Char(Code);
                  end
                  else
                    Result := Result + Copy(Text, Position, Finale - Position + 1);

        Position := Finale + 1;
        Continue;
      end;
    end;

    Result := Result + Text[Position];
    Inc(Position);
  end;
end;

function ReadGuideTitleFast(const FileName: string): string;
var
  Zip: TZipFile;
  Bytes: TBytes;
  Xml: string;
  Inizio, Fine, Tag, Chiusura: Integer;
begin
  Result := '';
  Zip := TZipFile.Create;
  try
    try
      Zip.Open(FileName, zmRead);
      Zip.Read('word/document.xml', Bytes);
    except
      Exit;
    end;
  finally
    FreeAndNil(Zip);
  end;

  Xml := TEncoding.UTF8.GetString(Bytes);
  // lo stile del titolo si chiama Title nei file di Word inglese e Titolo in quelli generati in italiano
  Inizio := Pos('w:pStyle w:val="Titolo"', Xml);

  if Inizio = 0 then
    Inizio := Pos('w:pStyle w:val="Title"', Xml);

  if Inizio = 0 then
    Exit;

  Fine := Pos('</w:p>', Xml, Inizio);

  if Fine = 0 then
    Fine := Length(Xml);

  Tag := Inizio;

  while True do
  begin
    Tag := Pos('<w:t', Xml, Tag);

    if (Tag = 0) or (Tag > Fine) then
      Break;

    // solo <w:t> e <w:t xml:space="preserve">, non <w:tab/> o <w:tbl>
    if (Xml[Tag + 4] = '>') or (Xml[Tag + 4] = ' ') then
    begin
      Tag := Pos('>', Xml, Tag) + 1;
      Chiusura := Pos('</w:t>', Xml, Tag);

      if Chiusura = 0 then
        Break;

      Result := Result + DecodeXmlText(Copy(Xml, Tag, Chiusura - Tag));
      Tag := Chiusura;
    end
    else
      Inc(Tag);
  end;

  Result := Result.Trim;
end;

{ TGuideIndex }

constructor TGuideIndex.Create(const Folder: string);
begin
  inherited Create;
  FFolder := IncludeTrailingPathDelimiter(Folder);
  FEntries := TObjectDictionary<string, TGuideEntry>.Create([doOwnsValues]);
  FBuilt := False;
  FTitles := TDictionary<string, string>.Create;
  FTitleStamps := TDictionary<string, TDateTime>.Create;
  FTitleFiles := TDictionary<string, string>.Create;
end;

destructor TGuideIndex.Destroy;
begin
  FreeAndNil(FTitleFiles);
  FreeAndNil(FTitleStamps);
  FreeAndNil(FTitles);
  FreeAndNil(FEntries);
  inherited;
end;

// Guide e note della cartella; escluse le cartelle di servizio (che cominciano
// con due trattini bassi, come __Template), le copie di sicurezza (_backup) e i
// file temporanei di Word (~$)
function TGuideIndex.ListFiles: TArray<string>;
begin
  if not TDirectory.Exists(FFolder) then
    Exit(nil);

  Result := TDirectory.GetFiles(FFolder, '*.docx', TSearchOption.soAllDirectories,
    function(const Path: string; const SearchRec: TSearchRec): Boolean
    var
      Relativo, Segmento: string;
    begin
      Result := not string(SearchRec.Name).StartsWith('~$');

      if Result then
      begin
        Relativo := ExtractRelativePath(FFolder, IncludeTrailingPathDelimiter(Path));

        for Segmento in Relativo.Split([PathDelim]) do
          if Segmento.StartsWith('__') or SameText(Segmento, '_backup') then
            Exit(False);
      end;
    end);
end;

function TGuideIndex.ReadEntry(Server: TdxRichEditDocumentServer; const FileName: string): TGuideEntry;
var
  Document: IdxRichEditDocument;
  Paragraph: IdxRichEditParagraph;
  I, Count, SectionNumber: Integer;
  StyleName, Text: string;
  Sections: TList<string>;
begin
  Result := TGuideEntry.Create;
  Sections := TList<string>.Create;
  try
    Result.FileName := FileName;
    Result.IsNotes := IsHelpNotesFile(FileName);
    FileAge(FileName, Result.Stamp);

    if Result.IsNotes then
      Result.GuideFileName := Copy(FileName, 1, Length(FileName) - Length(ExtractFileExt(FileName)) - Length(HelpNotesSuffix)) + ExtractFileExt(FileName)
    else
      Result.GuideFileName := FileName;

    Server.LoadDocument(FileName);
    Document := Server.Document;
    Count := Document.Paragraphs.Count;
    SetLength(Result.Paragraphs, Count);
    SetLength(Result.Normalized, Count);
    SetLength(Result.SectionIndex, Count);

    Result.Title := '';
    Sections.Add('');
    SectionNumber := 0;

    for I := 0 to Count - 1 do
    begin
      Paragraph := Document.Paragraphs[I];
      Text := Document.GetText(Paragraph.Range).Trim;

      StyleName := '';

      if Assigned(Paragraph.Style) then
        StyleName := Paragraph.Style.Name;

      if (not Text.IsEmpty) and (SameText(StyleName, 'Title') or SameText(StyleName, 'heading 1') or SameText(StyleName, 'heading 2')) then
      begin
        if SameText(StyleName, 'Title') then
        begin
          if Result.Title.IsEmpty then
            Result.Title := Text;
        end
        else
        begin
          Sections.Add(Text);
          SectionNumber := Sections.Count - 1;
        end;
      end;

      Result.Paragraphs[I] := Text;
      Result.Normalized[I] := NormalizeGuideText(Text);
      Result.SectionIndex[I] := SectionNumber;
    end;

    Result.Sections := Sections.ToArray;

    if Result.Title.IsEmpty then
      Result.Title := TPath.GetFileNameWithoutExtension(Result.GuideFileName);
  finally
    FreeAndNil(Sections);
  end;
end;

procedure TGuideIndex.Refresh(const OnProgress: TGuideIndexProgress);
var
  Files: TArray<string>;
  Presenti: TDictionary<string, Boolean>;
  Server: TdxRichEditDocumentServer;
  Chiave, FileName: string;
  Stamp: TDateTime;
  DaLeggere: TList<string>;
  Entry: TGuideEntry;
  Attuale: TGuideEntry;
  I: Integer;
begin
  Files := ListFiles;
  Presenti := TDictionary<string, Boolean>.Create;
  DaLeggere := TList<string>.Create;
  try
    for FileName in Files do
    begin
      Chiave := FileName.ToLower;
      Presenti.AddOrSetValue(Chiave, True);

      if (not FEntries.TryGetValue(Chiave, Attuale)) or ((FileAge(FileName, Stamp)) and (Stamp <> Attuale.Stamp)) then
        DaLeggere.Add(FileName);
    end;

    // guide sparite
    for Chiave in FEntries.Keys.ToArray do
      if not Presenti.ContainsKey(Chiave) then
        FEntries.Remove(Chiave);

    if DaLeggere.Count > 0 then
    begin
      Server := TdxRichEditDocumentServer.Create(nil);
      try
        for I := 0 to DaLeggere.Count - 1 do
        begin
          if Assigned(OnProgress) then
            OnProgress(I + 1, DaLeggere.Count);

          try
            Entry := ReadEntry(Server, DaLeggere[I]);
            FEntries.AddOrSetValue(DaLeggere[I].ToLower, Entry);
          except
            // un file illeggibile (aperto da Word, danneggiato) non ferma la ricerca sulle altre guide
            FEntries.Remove(DaLeggere[I].ToLower);
          end;
        end;
      finally
        FreeAndNil(Server);
      end;
    end;

    FBuilt := True;
  finally
    FreeAndNil(DaLeggere);
    FreeAndNil(Presenti);
  end;
end;

procedure TGuideIndex.RefreshTitles;
var
  FileName, Chiave: string;
  Stamp: TDateTime;
  Presenti: TDictionary<string, Boolean>;
  Vecchio: TDateTime;
begin
  Presenti := TDictionary<string, Boolean>.Create;
  try
    for FileName in ListFiles do
    begin
      if IsHelpNotesFile(FileName) then
        Continue;

      Chiave := FileName.ToLower;
      Presenti.AddOrSetValue(Chiave, True);

      if FileAge(FileName, Stamp) and ((not FTitleStamps.TryGetValue(Chiave, Vecchio)) or (Vecchio <> Stamp)) then
      begin
        FTitles.AddOrSetValue(Chiave, ReadGuideTitleFast(FileName));
        FTitleStamps.AddOrSetValue(Chiave, Stamp);
        FTitleFiles.AddOrSetValue(Chiave, FileName);
      end;
    end;

    for Chiave in FTitles.Keys.ToArray do
      if not Presenti.ContainsKey(Chiave) then
      begin
        FTitles.Remove(Chiave);
        FTitleStamps.Remove(Chiave);
        FTitleFiles.Remove(Chiave);
      end;
  finally
    FreeAndNil(Presenti);
  end;
end;

procedure TGuideIndex.UpdateFile(const FileName: string);
var
  Server: TdxRichEditDocumentServer;
  Chiave: string;
begin
  Chiave := FileName.ToLower;

  if not IsHelpNotesFile(FileName) then
    FTitleStamps.Remove(Chiave);

  if not TFile.Exists(FileName) then
  begin
    FEntries.Remove(Chiave);
    Exit;
  end;

  Server := TdxRichEditDocumentServer.Create(nil);
  try
    try
      FEntries.AddOrSetValue(Chiave, ReadEntry(Server, FileName));
    except
      FEntries.Remove(Chiave);
    end;
  finally
    FreeAndNil(Server);
  end;
end;

function TGuideIndex.FindOfficialTitle(const GuideFileName: string): string;
var
  Entry: TGuideEntry;
begin
  if FEntries.TryGetValue(GuideFileName.ToLower, Entry) then
    Result := Entry.Title
  else
    Result := TPath.GetFileNameWithoutExtension(GuideFileName);
end;

function TGuideIndex.TitleOf(const GuideFileName: string): string;
var
  Entry: TGuideEntry;
begin
  if (not FTitles.TryGetValue(GuideFileName.ToLower, Result)) or Result.IsEmpty then
    if FEntries.TryGetValue(GuideFileName.ToLower, Entry) then
      Result := Entry.Title
    else
      Result := '';
end;

function TGuideIndex.GuideTitles: TArray<TPair<string, string>>;
var
  Elenco: TList<TPair<string, string>>;
  Coppia: TPair<string, string>;
begin
  Elenco := TList<TPair<string, string>>.Create;
  try
    for Coppia in FTitles do
      if (not Coppia.Value.IsEmpty) and FTitleFiles.ContainsKey(Coppia.Key) then
        Elenco.Add(TPair<string, string>.Create(Coppia.Value, FTitleFiles[Coppia.Key]));

    Result := Elenco.ToArray;
  finally
    FreeAndNil(Elenco);
  end;
end;

// Snippet attorno alla prima occorrenza di un termine, dal testo originale
procedure TGuideIndex.AddHits(Result: TGuideResult; Entry: TGuideEntry; const Terms: TArray<string>);
var
  I, J, Posizione, Inizio, Lunghezza: Integer;
  Tutti: Boolean;
  Hit: TGuideHit;
  Text: string;
begin
  for I := 0 to High(Entry.Paragraphs) do
  begin
    if Entry.Normalized[I].IsEmpty then
      Continue;

    Tutti := True;
    Posizione := 0;

    for J := 0 to High(Terms) do
    begin
      Posizione := Entry.Normalized[I].IndexOf(Terms[J]);

      if Posizione < 0 then
      begin
        Tutti := False;
        Break;
      end;
    end;

    if not Tutti then
      Continue;

    Inc(Result.HitCount);

    if Length(Result.Hits) >= GuideIndexMaxHitsPerGuide then
      Continue;

    Posizione := Entry.Normalized[I].IndexOf(Terms[0]);
    Inizio := Posizione - 50;

    if Inizio < 0 then
      Inizio := 0;

    Lunghezza := 170;
    Text := Entry.Paragraphs[I];

    if Inizio + Lunghezza > Length(Text) then
      Lunghezza := Length(Text) - Inizio;

    Hit.IsNotes := Entry.IsNotes;
    Hit.Section := Entry.Sections[Entry.SectionIndex[I]];
    Hit.Excerpt := Entry.Normalized[I].Substring(Inizio, Lunghezza).Trim;
    Hit.Snippet := Text.Substring(Inizio, Lunghezza).Replace(#13, ' ').Replace(#10, ' ').Replace(#7, ' ');

    if Inizio > 0 then
      Hit.Snippet := '... ' + Hit.Snippet;

    if Inizio + Lunghezza < Length(Text) then
      Hit.Snippet := Hit.Snippet + ' ...';

    SetLength(Result.Hits, Length(Result.Hits) + 1);
    Result.Hits[High(Result.Hits)] := Hit;
  end;
end;

function TGuideIndex.Search(const Query: string): TObjectList<TGuideResult>;
var
  Terms: TArray<string>;
  Entry: TGuideEntry;
  Found: TDictionary<string, TGuideResult>;
  Item: TGuideResult;
  Term, TitleNormalized: string;
  AllInTitle: Boolean;
begin
  Result := TObjectList<TGuideResult>.Create(True);
  Terms := GuideQueryTerms(Query);

  if Length(Terms) = 0 then
    Exit;

  Found := TDictionary<string, TGuideResult>.Create;
  try
    for Entry in FEntries.Values do
    begin
      if not Found.TryGetValue(Entry.GuideFileName.ToLower, Item) then
      begin
        Item := TGuideResult.Create;
        Item.GuideFileName := Entry.GuideFileName;
        Item.Title := FindOfficialTitle(Entry.GuideFileName);

        TitleNormalized := NormalizeGuideText(Item.Title);
        AllInTitle := True;

        for Term in Terms do
          if TitleNormalized.IndexOf(Term) < 0 then
            AllInTitle := False;

        Item.TitleMatch := AllInTitle;
        Found.Add(Entry.GuideFileName.ToLower, Item);
        Result.Add(Item);
      end;

      AddHits(Item, Entry, Terms);
    end;

    for Item in Result.ToArray do
      if (Item.HitCount = 0) and (not Item.TitleMatch) then
        Result.Remove(Item);

    Result.Sort(TComparer<TGuideResult>.Construct(
      function(const A, B: TGuideResult): Integer
      begin
        if A.TitleMatch <> B.TitleMatch then
        begin
          if A.TitleMatch then
            Result := -1
          else
            Result := 1;
        end
        else
          if A.HitCount <> B.HitCount then
            Result := B.HitCount - A.HitCount
          else
            Result := CompareText(A.Title, B.Title);
      end));
  finally
    FreeAndNil(Found);
  end;
end;

end.
