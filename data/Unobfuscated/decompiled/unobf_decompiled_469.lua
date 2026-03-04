
local v1 = nil
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _CoreGui = game:GetService('CoreGui')
local _HttpService = game:GetService('HttpService')

if getgenv().RobloxCore then
    getgenv().RobloxCore:Destroy()
end

local u8 = {}

getgenv().RobloxCore = u8

local u9 = {
    English = {
        title = 'JJS Auto Builder',
        gui_toggle_label = 'GUI',
        build_tab = 'Build',
        options_tab = 'Options',
        info_tab = 'Info',
        stealer_tab = 'Stealer',
        asset_id_placeholder = 'Asset ID or Filename...',
        load_id_button = 'Load ID',
        load_file_button = 'Load File',
        build_button = 'BUILD',
        pause_button = 'Pause',
        resume_button = 'Resume',
        stop_button = 'Stop',
        destroy_button = 'Destroy',
        status_idle = 'Idle',
        status_loading = 'Loading model...',
        status_loaded = 'Model Loaded: %s',
        status_error_load = 'Error: Failed to load asset.',
        status_error_no_parts = 'Model has no parts to build.',
        status_error_no_player = 'Player root not found.',
        status_building = 'Building (%d/%d)',
        status_paused = 'Paused',
        status_stopped = 'Build stopped.',
        status_complete = 'Build complete.',
        status_destroyed = 'Last build destroyed.',
        status_nothing_to_destroy = 'Nothing to destroy.',
        language_setting = 'Language',
        build_delay_setting = 'Build Delay (s)',
        rotation_setting = 'Rotation (Y-Axis)',
        offset_z_setting = 'Offset Z (Forward)',
        model_name_label = 'Model Name:',
        part_count_label = 'Part Count:',
        script_count_label = 'Script Count:',
        not_available = 'N/A',
        steal_button = 'STEAL CURRENT BUILD',
        stealer_status_idle = "Ready to copy the map's buildable parts.",
        stealer_status_stealing = 'Scanning map... Found %d parts.',
        stealer_status_success = 'Success! Saved to: %s',
        stealer_status_fail = 'Failed to steal build. See console for errors.',
        stealer_status_notfound = 'Could not find any parts in the target folders.',
        status_loading_file = 'Loading from file...',
        status_error_fileread = 'Error: Could not read file or file is empty.',
        status_error_fileparse = 'Error: Invalid file format (not valid JSON/TXT).',
        list_files_button = 'List',
        status_no_files_found = 'No files found.',
    },
    ['\u{627}\u{644}\u{639}\u{631}\u{628}\u{64a}\u{629} (Arabic)'] = {
        title = 'JJS \u{645}\u{646}\u{634}\u{626} \u{62a}\u{644}\u{642}\u{627}\u{626}\u{64a}',
        gui_toggle_label = '\u{648}\u{627}\u{62c}\u{647}\u{629}',
        build_tab = '\u{628}\u{646}\u{627}\u{621}',
        options_tab = '\u{62e}\u{64a}\u{627}\u{631}\u{627}\u{62a}',
        info_tab = '\u{645}\u{639}\u{644}\u{648}\u{645}\u{627}\u{62a}',
        stealer_tab = '\u{633}\u{627}\u{631}\u{642}',
        asset_id_placeholder = '\u{645}\u{639}\u{631}\u{641} \u{627}\u{644}\u{623}\u{635}\u{644} \u{623}\u{648} \u{627}\u{633}\u{645} \u{627}\u{644}\u{645}\u{644}\u{641}...',
        load_id_button = '\u{62a}\u{62d}\u{645}\u{64a}\u{644} \u{627}\u{644}\u{645}\u{639}\u{631}\u{641}',
        load_file_button = '\u{62a}\u{62d}\u{645}\u{64a}\u{644} \u{645}\u{644}\u{641}',
        build_button = '\u{628}\u{646}\u{627}\u{621}',
        pause_button = '\u{625}\u{64a}\u{642}\u{627}\u{641} \u{645}\u{624}\u{642}\u{62a}',
        resume_button = '\u{627}\u{633}\u{62a}\u{626}\u{646}\u{627}\u{641}',
        stop_button = '\u{625}\u{64a}\u{642}\u{627}\u{641}',
        destroy_button = '\u{62a}\u{62f}\u{645}\u{64a}\u{631}',
        status_idle = '\u{62e}\u{627}\u{645}\u{644}',
        status_loading = '\u{62c}\u{627}\u{631}\u{64a} \u{62a}\u{62d}\u{645}\u{64a}\u{644} \u{627}\u{644}\u{646}\u{645}\u{648}\u{630}\u{62c}...',
        status_loaded = '\u{62a}\u{645} \u{62a}\u{62d}\u{645}\u{64a}\u{644} \u{627}\u{644}\u{646}\u{645}\u{648}\u{630}\u{62c}: %s',
        status_error_load = '\u{62e}\u{637}\u{623}: \u{641}\u{634}\u{644} \u{62a}\u{62d}\u{645}\u{64a}\u{644} \u{627}\u{644}\u{623}\u{635}\u{644}.',
        status_error_no_parts = '\u{627}\u{644}\u{646}\u{645}\u{648}\u{630}\u{62c} \u{644}\u{627} \u{64a}\u{62d}\u{62a}\u{648}\u{64a} \u{639}\u{644}\u{649} \u{623}\u{62c}\u{632}\u{627}\u{621} \u{644}\u{644}\u{628}\u{646}\u{627}\u{621}.',
        status_error_no_player = '\u{644}\u{645} \u{64a}\u{62a}\u{645} \u{627}\u{644}\u{639}\u{62b}\u{648}\u{631} \u{639}\u{644}\u{649} \u{62c}\u{630}\u{631} \u{627}\u{644}\u{644}\u{627}\u{639}\u{628}.',
        status_building = '\u{62c}\u{627}\u{631}\u{64a} \u{627}\u{644}\u{628}\u{646}\u{627}\u{621} (%d/%d)',
        status_paused = '\u{645}\u{62a}\u{648}\u{642}\u{641} \u{645}\u{624}\u{642}\u{62a}\u{627}\u{64b}',
        status_stopped = '\u{62a}\u{648}\u{642}\u{641} \u{627}\u{644}\u{628}\u{646}\u{627}\u{621}.',
        status_complete = '\u{627}\u{643}\u{62a}\u{645}\u{644} \u{627}\u{644}\u{628}\u{646}\u{627}\u{621}.',
        status_destroyed = '\u{62a}\u{645} \u{62a}\u{62f}\u{645}\u{64a}\u{631} \u{622}\u{62e}\u{631} \u{628}\u{646}\u{627}\u{621}.',
        status_nothing_to_destroy = '\u{644}\u{627} \u{64a}\u{648}\u{62c}\u{62f} \u{634}\u{64a}\u{621} \u{644}\u{62a}\u{62f}\u{645}\u{64a}\u{631}\u{647}.',
        language_setting = '\u{627}\u{644}\u{644}\u{63a}\u{629}',
        build_delay_setting = '\u{62a}\u{623}\u{62e}\u{64a}\u{631} \u{627}\u{644}\u{628}\u{646}\u{627}\u{621} (\u{62b})',
        rotation_setting = '\u{627}\u{644}\u{62f}\u{648}\u{631}\u{627}\u{646} (\u{627}\u{644}\u{645}\u{62d}\u{648}\u{631} Y)',
        offset_z_setting = '\u{627}\u{644}\u{625}\u{632}\u{627}\u{62d}\u{629} Z (\u{644}\u{644}\u{623}\u{645}\u{627}\u{645})',
        model_name_label = '\u{627}\u{633}\u{645} \u{627}\u{644}\u{646}\u{645}\u{648}\u{630}\u{62c}:',
        part_count_label = '\u{639}\u{62f}\u{62f} \u{627}\u{644}\u{623}\u{62c}\u{632}\u{627}\u{621}:',
        script_count_label = '\u{639}\u{62f}\u{62f} \u{627}\u{644}\u{628}\u{631}\u{627}\u{645}\u{62c} \u{627}\u{644}\u{646}\u{635}\u{64a}\u{629}:',
        not_available = '\u{63a}\u{64a}\u{631} \u{645}\u{62a}\u{627}\u{62d}',
        steal_button = '\u{633}\u{631}\u{642}\u{629} \u{627}\u{644}\u{628}\u{646}\u{627}\u{621} \u{627}\u{644}\u{62d}\u{627}\u{644}\u{64a}',
        stealer_status_idle = '\u{62c}\u{627}\u{647}\u{632} \u{644}\u{646}\u{633}\u{62e} \u{623}\u{62c}\u{632}\u{627}\u{621} \u{627}\u{644}\u{62e}\u{631}\u{64a}\u{637}\u{629} \u{627}\u{644}\u{642}\u{627}\u{628}\u{644}\u{629} \u{644}\u{644}\u{628}\u{646}\u{627}\u{621}.',
        stealer_status_stealing = '\u{62c}\u{627}\u{631}\u{64a} \u{641}\u{62d}\u{635} \u{627}\u{644}\u{62e}\u{631}\u{64a}\u{637}\u{629}... \u{62a}\u{645} \u{627}\u{644}\u{639}\u{62b}\u{648}\u{631} \u{639}\u{644}\u{649} %d \u{623}\u{62c}\u{632}\u{627}\u{621}.',
        stealer_status_success = '\u{646}\u{62c}\u{627}\u{62d}! \u{62a}\u{645} \u{627}\u{644}\u{62d}\u{641}\u{638} \u{641}\u{64a}: %s',
        stealer_status_fail = '\u{641}\u{634}\u{644} \u{633}\u{631}\u{642}\u{629} \u{627}\u{644}\u{628}\u{646}\u{627}\u{621}. \u{627}\u{646}\u{638}\u{631} \u{648}\u{62d}\u{62f}\u{629} \u{627}\u{644}\u{62a}\u{62d}\u{643}\u{645} \u{644}\u{644}\u{623}\u{62e}\u{637}\u{627}\u{621}.',
        stealer_status_notfound = '\u{62a}\u{639}\u{630}\u{631} \u{627}\u{644}\u{639}\u{62b}\u{648}\u{631} \u{639}\u{644}\u{649} \u{623}\u{64a} \u{623}\u{62c}\u{632}\u{627}\u{621} \u{641}\u{64a} \u{627}\u{644}\u{645}\u{62c}\u{644}\u{62f}\u{627}\u{62a} \u{627}\u{644}\u{645}\u{633}\u{62a}\u{647}\u{62f}\u{641}\u{629}.',
        status_loading_file = '\u{62c}\u{627}\u{631}\u{64a} \u{627}\u{644}\u{62a}\u{62d}\u{645}\u{64a}\u{644} \u{645}\u{646} \u{645}\u{644}\u{641}...',
        status_error_fileread = '\u{62e}\u{637}\u{623}: \u{62a}\u{639}\u{630}\u{631} \u{642}\u{631}\u{627}\u{621}\u{629} \u{627}\u{644}\u{645}\u{644}\u{641} \u{623}\u{648} \u{627}\u{644}\u{645}\u{644}\u{641} \u{641}\u{627}\u{631}\u{63a}.',
        status_error_fileparse = '\u{62e}\u{637}\u{623}: \u{62a}\u{646}\u{633}\u{64a}\u{642} \u{645}\u{644}\u{641} \u{63a}\u{64a}\u{631} \u{635}\u{627}\u{644}\u{62d} (\u{644}\u{64a}\u{633} JSON/TXT \u{635}\u{627}\u{644}\u{62d}\u{64b}\u{627}).',
        list_files_button = '\u{642}\u{627}\u{626}\u{645}\u{629}',
        status_no_files_found = '\u{644}\u{645} \u{64a}\u{62a}\u{645} \u{627}\u{644}\u{639}\u{62b}\u{648}\u{631} \u{639}\u{644}\u{649} \u{645}\u{644}\u{641}\u{627}\u{62a}.',
    },
    ['\u{4e2d}\u{6587} (Chinese)'] = {
        title = 'JJS \u{81ea}\u{52a8}\u{6784}\u{5efa}\u{5668}',
        gui_toggle_label = '\u{754c}\u{9762}',
        build_tab = '\u{5efa}\u{9020}',
        options_tab = '\u{9009}\u{9879}',
        info_tab = '\u{4fe1}\u{606f}',
        stealer_tab = '\u{7a83}\u{53d6}\u{5668}',
        asset_id_placeholder = '\u{8d44}\u{6e90}ID\u{6216}\u{6587}\u{4ef6}\u{540d}...',
        load_id_button = '\u{52a0}\u{8f7d}ID',
        load_file_button = '\u{52a0}\u{8f7d}\u{6587}\u{4ef6}',
        build_button = '\u{5efa}\u{9020}',
        pause_button = '\u{6682}\u{505c}',
        resume_button = '\u{7ee7}\u{7eed}',
        stop_button = '\u{505c}\u{6b62}',
        destroy_button = '\u{9500}\u{6bc1}',
        status_idle = '\u{7a7a}\u{95f2}',
        status_loading = '\u{6b63}\u{5728}\u{52a0}\u{8f7d}\u{6a21}\u{578b}...',
        status_loaded = '\u{6a21}\u{578b}\u{5df2}\u{52a0}\u{8f7d}: %s',
        status_error_load = '\u{9519}\u{8bef}: \u{52a0}\u{8f7d}\u{8d44}\u{6e90}\u{5931}\u{8d25}\u{3002}',
        status_error_no_parts = '\u{6a21}\u{578b}\u{6ca1}\u{6709}\u{53ef}\u{4f9b}\u{5efa}\u{9020}\u{7684}\u{96f6}\u{4ef6}\u{3002}',
        status_error_no_player = '\u{672a}\u{627e}\u{5230}\u{73a9}\u{5bb6}\u{6839}\u{76ee}\u{5f55}\u{3002}',
        status_building = '\u{5efa}\u{9020}\u{4e2d} (%d/%d)',
        status_paused = '\u{5df2}\u{6682}\u{505c}',
        status_stopped = '\u{5efa}\u{9020}\u{5df2}\u{505c}\u{6b62}\u{3002}',
        status_complete = '\u{5efa}\u{9020}\u{5b8c}\u{6210}\u{3002}',
        status_destroyed = '\u{4e0a}\u{6b21}\u{7684}\u{5efa}\u{9020}\u{5df2}\u{9500}\u{6bc1}\u{3002}',
        status_nothing_to_destroy = '\u{65e0}\u{53ef}\u{9500}\u{6bc1}\u{4e4b}\u{7269}\u{3002}',
        language_setting = '\u{8bed}\u{8a00}',
        build_delay_setting = '\u{5efa}\u{9020}\u{5ef6}\u{8fdf} (\u{79d2})',
        rotation_setting = '\u{65cb}\u{8f6c} (Y\u{8f74})',
        offset_z_setting = 'Z\u{8f74}\u{504f}\u{79fb} (\u{5411}\u{524d})',
        model_name_label = '\u{6a21}\u{578b}\u{540d}\u{79f0}:',
        part_count_label = '\u{96f6}\u{4ef6}\u{6570}\u{91cf}:',
        script_count_label = '\u{811a}\u{672c}\u{6570}\u{91cf}:',
        not_available = '\u{4e0d}\u{9002}\u{7528}',
        steal_button = '\u{7a83}\u{53d6}\u{5f53}\u{524d}\u{5efa}\u{9020}',
        stealer_status_idle = '\u{51c6}\u{5907}\u{590d}\u{5236}\u{5730}\u{56fe}\u{7684}\u{53ef}\u{5efa}\u{9020}\u{96f6}\u{4ef6}\u{3002}',
        stealer_status_stealing = '\u{6b63}\u{5728}\u{626b}\u{63cf}\u{5730}\u{56fe}... \u{627e}\u{5230} %d \u{4e2a}\u{96f6}\u{4ef6}\u{3002}',
        stealer_status_success = '\u{6210}\u{529f}\u{ff01}\u{5df2}\u{4fdd}\u{5b58}\u{81f3}: %s',
        stealer_status_fail = '\u{7a83}\u{53d6}\u{5efa}\u{9020}\u{5931}\u{8d25}\u{3002}\u{8bf7}\u{67e5}\u{770b}\u{63a7}\u{5236}\u{53f0}\u{9519}\u{8bef}\u{4fe1}\u{606f}\u{3002}',
        stealer_status_notfound = '\u{5728}\u{76ee}\u{6807}\u{6587}\u{4ef6}\u{5939}\u{4e2d}\u{627e}\u{4e0d}\u{5230}\u{4efb}\u{4f55}\u{96f6}\u{4ef6}\u{3002}',
        status_loading_file = '\u{4ece}\u{6587}\u{4ef6}\u{52a0}\u{8f7d}\u{4e2d}...',
        status_error_fileread = '\u{9519}\u{8bef}: \u{65e0}\u{6cd5}\u{8bfb}\u{53d6}\u{6587}\u{4ef6}\u{6216}\u{6587}\u{4ef6}\u{4e3a}\u{7a7a}\u{3002}',
        status_error_fileparse = '\u{9519}\u{8bef}: \u{6587}\u{4ef6}\u{683c}\u{5f0f}\u{65e0}\u{6548} (\u{4e0d}\u{662f}\u{6709}\u{6548}\u{7684}JSON/TXT)\u{3002}',
        list_files_button = '\u{5217}\u{8868}',
        status_no_files_found = '\u{672a}\u{627e}\u{5230}\u{6587}\u{4ef6}\u{3002}',
    },
    ['Deutsch (German)'] = {
        title = 'JJS Auto-Bauer',
        gui_toggle_label = 'GUI',
        build_tab = 'Bauen',
        options_tab = 'Optionen',
        info_tab = 'Info',
        stealer_tab = 'Stealer',
        asset_id_placeholder = 'Asset-ID oder Dateiname...',
        load_id_button = 'ID laden',
        load_file_button = 'Datei laden',
        build_button = 'BAUEN',
        pause_button = 'Pause',
        resume_button = 'Fortsetzen',
        stop_button = 'Stopp',
        destroy_button = 'Zerst\u{f6}ren',
        status_idle = 'Leerlauf',
        status_loading = 'Lade Modell...',
        status_loaded = 'Modell geladen: %s',
        status_error_load = 'Fehler: Asset konnte nicht geladen werden.',
        status_error_no_parts = 'Modell hat keine Teile zum Bauen.',
        status_error_no_player = 'Spieler-Wurzel nicht gefunden.',
        status_building = 'Bauen (%d/%d)',
        status_paused = 'Pausiert',
        status_stopped = 'Bau gestoppt.',
        status_complete = 'Bau abgeschlossen.',
        status_destroyed = 'Letzter Bau zerst\u{f6}rt.',
        status_nothing_to_destroy = 'Nichts zu zerst\u{f6}ren.',
        language_setting = 'Sprache',
        build_delay_setting = 'Bauverz\u{f6}gerung (s)',
        rotation_setting = 'Rotation (Y-Achse)',
        offset_z_setting = 'Offset Z (Vorw\u{e4}rts)',
        model_name_label = 'Modellname:',
        part_count_label = 'Teileanzahl:',
        script_count_label = 'Skriptanzahl:',
        not_available = 'N/A',
        steal_button = 'AKTUELLEN BAU STEHLEN',
        stealer_status_idle = 'Bereit, die baubaren Teile der Karte zu kopieren.',
        stealer_status_stealing = 'Scanne Karte... %d Teile gefunden.',
        stealer_status_success = 'Erfolg! Gespeichert unter: %s',
        stealer_status_fail = 'Fehler beim Stehlen des Baus. Siehe Konsole f\u{fc}r Fehler.',
        stealer_status_notfound = 'Keine Teile in den Zielordnern gefunden.',
        status_loading_file = 'Lade aus Datei...',
        status_error_fileread = 'Fehler: Datei konnte nicht gelesen werden oder ist leer.',
        status_error_fileparse = 'Fehler: Ung\u{fc}ltiges Dateiformat (kein g\u{fc}ltiges JSON/TXT).',
        list_files_button = 'Liste',
        status_no_files_found = 'Keine Dateien gefunden.',
    },
    [v1] = {
        title = 'Autoconstructor JJS',
        gui_toggle_label = 'GUI',
        build_tab = 'Construir',
        options_tab = 'Opciones',
        info_tab = 'Info',
        stealer_tab = 'Copiar',
        asset_id_placeholder = 'ID de Activo o Archivo...',
        load_id_button = 'Cargar ID',
        load_file_button = 'Cargar Archivo',
        build_button = 'CONSTRUIR',
        pause_button = 'Pausa',
        resume_button = 'Reanudar',
        stop_button = 'Parar',
        destroy_button = 'Destruir',
        status_idle = 'Inactivo',
        status_loading = 'Cargando modelo...',
        status_loaded = 'Modelo Cargado: %s',
        status_error_load = 'Error: No se pudo cargar el modelo.',
        status_error_no_parts = 'El modelo no tiene partes para construir.',
        status_error_no_player = 'Ra\u{ed}z del jugador no encontrada.',
        status_building = 'Construyendo (%d/%d)',
        status_paused = 'Pausado',
        status_stopped = 'Construcci\u{f3}n detenida.',
        status_complete = 'Construcci\u{f3}n completa.',
        status_destroyed = '\u{da}ltima construcci\u{f3}n destruida.',
        status_nothing_to_destroy = 'Nada que destruir.',
        language_setting = 'Idioma',
        build_delay_setting = 'Retraso (s)',
        rotation_setting = 'Rotaci\u{f3}n (Eje Y)',
        offset_z_setting = 'Desplazamiento Z (Adelante)',
        model_name_label = 'Nombre:',
        part_count_label = 'N\u{ba} de Piezas:',
        script_count_label = 'N\u{ba} de Scripts:',
        not_available = 'N/D',
        steal_button = 'COPIAR CONSTRUCCI\u{d3}N ACTUAL',
        stealer_status_idle = 'Listo para copiar las piezas construibles del mapa.',
        stealer_status_stealing = 'Escaneando mapa... %d piezas encontradas.',
        stealer_status_success = '\u{a1}\u{c9}xito! Guardado en: %s',
        stealer_status_fail = 'Fallo al copiar la construcci\u{f3}n. Revisa la consola.',
        stealer_status_notfound = 'No se encontraron piezas en las carpetas de destino.',
        status_loading_file = 'Cargando desde archivo...',
        status_error_fileread = 'Error: No se pudo leer el archivo o est\u{e1} vac\u{ed}o.',
        status_error_fileparse = 'Error: Formato de archivo inv\u{e1}lido.',
        list_files_button = 'Listar',
        status_no_files_found = 'No se encontraron archivos.',
    },
    ['Fran\u{e7}ais (French)'] = {
        title = 'Constructeur Auto JJS',
        gui_toggle_label = 'GUI',
        build_tab = 'Construire',
        options_tab = 'Options',
        info_tab = 'Infos',
        stealer_tab = 'Voleur',
        asset_id_placeholder = "ID d'asset ou nom de fichier...",
        load_id_button = 'Charger ID',
        load_file_button = 'Charger Fichier',
        build_button = 'CONSTRUIRE',
        pause_button = 'Pause',
        resume_button = 'Reprendre',
        stop_button = 'Arr\u{ea}ter',
        destroy_button = 'D\u{e9}truire',
        status_idle = 'Inactif',
        status_loading = 'Chargement du mod\u{e8}le...',
        status_loaded = 'Mod\u{e8}le charg\u{e9} : %s',
        status_error_load = "Erreur : \u{c9}chec du chargement de l'asset.",
        status_error_no_parts = "Le mod\u{e8}le n'a pas de pi\u{e8}ces \u{e0} construire.",
        status_error_no_player = 'Racine du joueur non trouv\u{e9}e.',
        status_building = 'Construction (%d/%d)',
        status_paused = 'En pause',
        status_stopped = 'Construction arr\u{ea}t\u{e9}e.',
        status_complete = 'Construction termin\u{e9}e.',
        status_destroyed = 'Derni\u{e8}re construction d\u{e9}truite.',
        status_nothing_to_destroy = 'Rien \u{e0} d\u{e9}truire.',
        language_setting = 'Langue',
        build_delay_setting = 'D\u{e9}lai de construction (s)',
        rotation_setting = 'Rotation (Axe Y)',
        offset_z_setting = 'D\u{e9}calage Z (Avant)',
        model_name_label = 'Nom du mod\u{e8}le :',
        part_count_label = 'Nombre de pi\u{e8}ces :',
        script_count_label = 'Nombre de scripts :',
        not_available = 'N/A',
        steal_button = 'VOLER LA CONSTRUCTION ACTUELLE',
        stealer_status_idle = 'Pr\u{ea}t \u{e0} copier les pi\u{e8}ces constructibles de la carte.',
        stealer_status_stealing = 'Analyse de la carte... %d pi\u{e8}ces trouv\u{e9}es.',
        stealer_status_success = 'Succ\u{e8}s ! Enregistr\u{e9} dans : %s',
        stealer_status_fail = '\u{c9}chec du vol de la construction. Voir la console pour les erreurs.',
        stealer_status_notfound = 'Aucune pi\u{e8}ce trouv\u{e9}e dans les dossiers cibles.',
        status_loading_file = 'Chargement depuis un fichier...',
        status_error_fileread = 'Erreur : Impossible de lire le fichier ou fichier vide.',
        status_error_fileparse = 'Erreur : Format de fichier invalide (pas un JSON/TXT valide).',
        list_files_button = 'Lister',
        status_no_files_found = 'Aucun fichier trouv\u{e9}.',
    },
    ['\u{939}\u{93f}\u{928}\u{94d}\u{926}\u{940} (Hindi)'] = {
        title = 'JJS \u{911}\u{91f}\u{94b} \u{92c}\u{93f}\u{932}\u{94d}\u{921}\u{930}',
        gui_toggle_label = '\u{91c}\u{940}\u{92f}\u{942}\u{906}\u{908}',
        build_tab = '\u{92c}\u{928}\u{93e}\u{90f}\u{902}',
        options_tab = '\u{935}\u{93f}\u{915}\u{932}\u{94d}\u{92a}',
        info_tab = '\u{91c}\u{93e}\u{928}\u{915}\u{93e}\u{930}\u{940}',
        stealer_tab = '\u{91a}\u{94b}\u{930}',
        asset_id_placeholder = '\u{90f}\u{938}\u{947}\u{91f} \u{906}\u{908}\u{921}\u{940} \u{92f}\u{93e} \u{92b}\u{93c}\u{93e}\u{907}\u{932} \u{928}\u{93e}\u{92e}...',
        load_id_button = '\u{906}\u{908}\u{921}\u{940} \u{932}\u{94b}\u{921} \u{915}\u{930}\u{947}\u{902}',
        load_file_button = '\u{92b}\u{93c}\u{93e}\u{907}\u{932} \u{932}\u{94b}\u{921} \u{915}\u{930}\u{947}\u{902}',
        build_button = '\u{92c}\u{928}\u{93e}\u{90f}\u{902}',
        pause_button = '\u{930}\u{94b}\u{915}\u{947}\u{902}',
        resume_button = '\u{92b}\u{93f}\u{930} \u{938}\u{947} \u{936}\u{941}\u{930}\u{942} \u{915}\u{930}\u{947}\u{902}',
        stop_button = '\u{92c}\u{902}\u{926} \u{915}\u{930}\u{947}\u{902}',
        destroy_button = '\u{928}\u{937}\u{94d}\u{91f} \u{915}\u{930}\u{947}\u{902}',
        status_idle = '\u{928}\u{93f}\u{937}\u{94d}\u{915}\u{94d}\u{930}\u{93f}\u{92f}',
        status_loading = '\u{92e}\u{949}\u{921}\u{932} \u{932}\u{94b}\u{921} \u{939}\u{94b} \u{930}\u{939}\u{93e} \u{939}\u{948}...',
        status_loaded = '\u{92e}\u{949}\u{921}\u{932} \u{932}\u{94b}\u{921} \u{939}\u{94b} \u{917}\u{92f}\u{93e}: %s',
        status_error_load = '\u{924}\u{94d}\u{930}\u{941}\u{91f}\u{93f}: \u{90f}\u{938}\u{947}\u{91f} \u{932}\u{94b}\u{921} \u{915}\u{930}\u{928}\u{947} \u{92e}\u{947}\u{902} \u{935}\u{93f}\u{92b}\u{932}\u{964}',
        status_error_no_parts = '\u{92e}\u{949}\u{921}\u{932} \u{92e}\u{947}\u{902} \u{92c}\u{928}\u{93e}\u{928}\u{947} \u{915}\u{947} \u{932}\u{93f}\u{90f} \u{915}\u{94b}\u{908} \u{939}\u{93f}\u{938}\u{94d}\u{938}\u{947} \u{928}\u{939}\u{940}\u{902} \u{939}\u{948}\u{902}\u{964}',
        status_error_no_player = '\u{916}\u{93f}\u{932}\u{93e}\u{921}\u{93c}\u{940} \u{930}\u{942}\u{91f} \u{928}\u{939}\u{940}\u{902} \u{92e}\u{93f}\u{932}\u{93e}\u{964}',
        status_building = '\u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{939}\u{94b} \u{930}\u{939}\u{93e} \u{939}\u{948} (%d/%d)',
        status_paused = '\u{930}\u{94b}\u{915}\u{93e} \u{917}\u{92f}\u{93e}',
        status_stopped = '\u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{92c}\u{902}\u{926} \u{939}\u{94b} \u{917}\u{92f}\u{93e}\u{964}',
        status_complete = '\u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{92a}\u{942}\u{930}\u{93e} \u{939}\u{941}\u{906}\u{964}',
        status_destroyed = '\u{92a}\u{93f}\u{91b}\u{932}\u{93e} \u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{928}\u{937}\u{94d}\u{91f} \u{939}\u{94b} \u{917}\u{92f}\u{93e}\u{964}',
        status_nothing_to_destroy = '\u{928}\u{937}\u{94d}\u{91f} \u{915}\u{930}\u{928}\u{947} \u{915}\u{947} \u{932}\u{93f}\u{90f} \u{915}\u{941}\u{91b} \u{92d}\u{940} \u{928}\u{939}\u{940}\u{902} \u{939}\u{948}\u{964}',
        language_setting = '\u{92d}\u{93e}\u{937}\u{93e}',
        build_delay_setting = '\u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{92e}\u{947}\u{902} \u{926}\u{947}\u{930}\u{940} (\u{938}\u{947}\u{915}\u{902}\u{921})',
        rotation_setting = '\u{918}\u{942}\u{930}\u{94d}\u{923}\u{928} (Y-\u{905}\u{915}\u{94d}\u{937})',
        offset_z_setting = '\u{911}\u{92b}\u{938}\u{947}\u{91f} Z (\u{906}\u{917}\u{947})',
        model_name_label = '\u{92e}\u{949}\u{921}\u{932} \u{915}\u{93e} \u{928}\u{93e}\u{92e}:',
        part_count_label = '\u{92d}\u{93e}\u{917}\u{94b}\u{902} \u{915}\u{940} \u{938}\u{902}\u{916}\u{94d}\u{92f}\u{93e}:',
        script_count_label = '\u{938}\u{94d}\u{915}\u{94d}\u{930}\u{93f}\u{92a}\u{94d}\u{91f} \u{915}\u{940} \u{938}\u{902}\u{916}\u{94d}\u{92f}\u{93e}:',
        not_available = '\u{932}\u{93e}\u{917}\u{942} \u{928}\u{939}\u{940}\u{902}',
        steal_button = '\u{935}\u{930}\u{94d}\u{924}\u{92e}\u{93e}\u{928} \u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{91a}\u{941}\u{930}\u{93e}\u{90f}\u{902}',
        stealer_status_idle = '\u{928}\u{915}\u{94d}\u{936}\u{947} \u{915}\u{947} \u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{92f}\u{94b}\u{917}\u{94d}\u{92f} \u{939}\u{93f}\u{938}\u{94d}\u{938}\u{94b}\u{902} \u{915}\u{940} \u{92a}\u{94d}\u{930}\u{924}\u{93f}\u{932}\u{93f}\u{92a}\u{93f} \u{92c}\u{928}\u{93e}\u{928}\u{947} \u{915}\u{947} \u{932}\u{93f}\u{90f} \u{924}\u{948}\u{92f}\u{93e}\u{930}\u{964}',
        stealer_status_stealing = '\u{928}\u{915}\u{94d}\u{936}\u{947} \u{915}\u{94b} \u{938}\u{94d}\u{915}\u{948}\u{928} \u{915}\u{93f}\u{92f}\u{93e} \u{91c}\u{93e} \u{930}\u{939}\u{93e} \u{939}\u{948}... %d \u{939}\u{93f}\u{938}\u{94d}\u{938}\u{947} \u{92e}\u{93f}\u{932}\u{947}\u{964}',
        stealer_status_success = '\u{938}\u{92b}\u{932}\u{924}\u{93e}! \u{907}\u{938}\u{92e}\u{947}\u{902} \u{938}\u{939}\u{947}\u{91c}\u{93e} \u{917}\u{92f}\u{93e}: %s',
        stealer_status_fail = '\u{928}\u{93f}\u{930}\u{94d}\u{92e}\u{93e}\u{923} \u{91a}\u{941}\u{930}\u{93e}\u{928}\u{947} \u{92e}\u{947}\u{902} \u{935}\u{93f}\u{92b}\u{932}\u{964} \u{924}\u{94d}\u{930}\u{941}\u{91f}\u{93f}\u{92f}\u{94b}\u{902} \u{915}\u{947} \u{932}\u{93f}\u{90f} \u{915}\u{902}\u{938}\u{94b}\u{932} \u{926}\u{947}\u{916}\u{947}\u{902}\u{964}',
        stealer_status_notfound = '\u{932}\u{915}\u{94d}\u{937}\u{94d}\u{92f} \u{92b}\u{93c}\u{94b}\u{932}\u{94d}\u{921}\u{930}\u{94b}\u{902} \u{92e}\u{947}\u{902} \u{915}\u{94b}\u{908} \u{939}\u{93f}\u{938}\u{94d}\u{938}\u{947} \u{928}\u{939}\u{940}\u{902} \u{92e}\u{93f}\u{932}\u{947}\u{964}',
        status_loading_file = '\u{92b}\u{93c}\u{93e}\u{907}\u{932} \u{938}\u{947} \u{932}\u{94b}\u{921} \u{939}\u{94b} \u{930}\u{939}\u{93e} \u{939}\u{948}...',
        status_error_fileread = '\u{924}\u{94d}\u{930}\u{941}\u{91f}\u{93f}: \u{92b}\u{93c}\u{93e}\u{907}\u{932} \u{915}\u{94b} \u{92a}\u{922}\u{93c}\u{93e} \u{928}\u{939}\u{940}\u{902} \u{91c}\u{93e} \u{938}\u{915}\u{93e} \u{92f}\u{93e} \u{92b}\u{93c}\u{93e}\u{907}\u{932} \u{916}\u{93e}\u{932}\u{940} \u{939}\u{948}\u{964}',
        status_error_fileparse = '\u{924}\u{94d}\u{930}\u{941}\u{91f}\u{93f}: \u{905}\u{92e}\u{93e}\u{928}\u{94d}\u{92f} \u{92b}\u{93c}\u{93e}\u{907}\u{932} \u{92a}\u{94d}\u{930}\u{93e}\u{930}\u{942}\u{92a} (\u{92e}\u{93e}\u{928}\u{94d}\u{92f} JSON/TXT \u{928}\u{939}\u{940}\u{902})\u{964}',
        list_files_button = '\u{938}\u{942}\u{91a}\u{940}',
        status_no_files_found = '\u{915}\u{94b}\u{908} \u{92b}\u{93c}\u{93e}\u{907}\u{932} \u{928}\u{939}\u{940}\u{902} \u{92e}\u{93f}\u{932}\u{940}\u{964}',
    },
    ['Italiano (Italian)'] = {
        title = 'Costruttore Automatico JJS',
        gui_toggle_label = 'GUI',
        build_tab = 'Costruisci',
        options_tab = 'Opzioni',
        info_tab = 'Info',
        stealer_tab = 'Ruba',
        asset_id_placeholder = 'ID Asset o Nome File...',
        load_id_button = 'Carica ID',
        load_file_button = 'Carica File',
        build_button = 'COSTRUISCI',
        pause_button = 'Pausa',
        resume_button = 'Riprendi',
        stop_button = 'Ferma',
        destroy_button = 'Distruggi',
        status_idle = 'Inattivo',
        status_loading = 'Caricamento modello...',
        status_loaded = 'Modello Caricato: %s',
        status_error_load = "Errore: Impossibile caricare l'asset.",
        status_error_no_parts = 'Il modello non ha parti da costruire.',
        status_error_no_player = 'Radice del giocatore non trovata.',
        status_building = 'Costruzione (%d/%d)',
        status_paused = 'In pausa',
        status_stopped = 'Costruzione fermata.',
        status_complete = 'Costruzione completata.',
        status_destroyed = 'Ultima costruzione distrutta.',
        status_nothing_to_destroy = 'Niente da distruggere.',
        language_setting = 'Lingua',
        build_delay_setting = 'Ritardo Costruzione (s)',
        rotation_setting = 'Rotazione (Asse Y)',
        offset_z_setting = 'Offset Z (Avanti)',
        model_name_label = 'Nome Modello:',
        part_count_label = 'Numero Parti:',
        script_count_label = 'Numero Script:',
        not_available = 'N/D',
        steal_button = 'RUBA COSTRUZIONE ATTUALE',
        stealer_status_idle = 'Pronto a copiare le parti costruibili della mappa.',
        stealer_status_stealing = 'Scansione mappa... Trovate %d parti.',
        stealer_status_success = 'Successo! Salvato in: %s',
        stealer_status_fail = 'Impossibile rubare la costruzione. Controlla la console per errori.',
        stealer_status_notfound = 'Nessuna parte trovata nelle cartelle di destinazione.',
        status_loading_file = 'Caricamento da file...',
        status_error_fileread = 'Errore: Impossibile leggere il file o il file \u{e8} vuoto.',
        status_error_fileparse = 'Errore: Formato file non valido (non \u{e8} un JSON/TXT valido).',
        list_files_button = 'Elenca',
        status_no_files_found = 'Nessun file trovato.',
    },
    ['\u{65e5}\u{672c}\u{8a9e} (Japanese)'] = {
        title = 'JJS\u{30aa}\u{30fc}\u{30c8}\u{30d3}\u{30eb}\u{30c0}\u{30fc}',
        gui_toggle_label = 'GUI',
        build_tab = '\u{30d3}\u{30eb}\u{30c9}',
        options_tab = '\u{30aa}\u{30d7}\u{30b7}\u{30e7}\u{30f3}',
        info_tab = '\u{60c5}\u{5831}',
        stealer_tab = '\u{30b9}\u{30c6}\u{30a3}\u{30fc}\u{30e9}\u{30fc}',
        asset_id_placeholder = '\u{30a2}\u{30bb}\u{30c3}\u{30c8}ID\u{307e}\u{305f}\u{306f}\u{30d5}\u{30a1}\u{30a4}\u{30eb}\u{540d}...',
        load_id_button = 'ID\u{3092}\u{30ed}\u{30fc}\u{30c9}',
        load_file_button = '\u{30d5}\u{30a1}\u{30a4}\u{30eb}\u{3092}\u{30ed}\u{30fc}\u{30c9}',
        build_button = '\u{30d3}\u{30eb}\u{30c9}',
        pause_button = '\u{4e00}\u{6642}\u{505c}\u{6b62}',
        resume_button = '\u{518d}\u{958b}',
        stop_button = '\u{505c}\u{6b62}',
        destroy_button = '\u{7834}\u{58ca}',
        status_idle = '\u{30a2}\u{30a4}\u{30c9}\u{30eb}',
        status_loading = '\u{30e2}\u{30c7}\u{30eb}\u{3092}\u{8aad}\u{307f}\u{8fbc}\u{307f}\u{4e2d}...',
        status_loaded = '\u{30e2}\u{30c7}\u{30eb}\u{304c}\u{8aad}\u{307f}\u{8fbc}\u{307e}\u{308c}\u{307e}\u{3057}\u{305f}: %s',
        status_error_load = '\u{30a8}\u{30e9}\u{30fc}: \u{30a2}\u{30bb}\u{30c3}\u{30c8}\u{306e}\u{8aad}\u{307f}\u{8fbc}\u{307f}\u{306b}\u{5931}\u{6557}\u{3057}\u{307e}\u{3057}\u{305f}\u{3002}',
        status_error_no_parts = '\u{30e2}\u{30c7}\u{30eb}\u{306b}\u{306f}\u{30d3}\u{30eb}\u{30c9}\u{3059}\u{308b}\u{30d1}\u{30fc}\u{30c4}\u{304c}\u{3042}\u{308a}\u{307e}\u{305b}\u{3093}\u{3002}',
        status_error_no_player = '\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}\u{306e}\u{30eb}\u{30fc}\u{30c8}\u{304c}\u{898b}\u{3064}\u{304b}\u{308a}\u{307e}\u{305b}\u{3093}\u{3002}',
        status_building = '\u{30d3}\u{30eb}\u{30c9}\u{4e2d} (%d/%d)',
        status_paused = '\u{4e00}\u{6642}\u{505c}\u{6b62}\u{4e2d}',
        status_stopped = '\u{30d3}\u{30eb}\u{30c9}\u{304c}\u{505c}\u{6b62}\u{3057}\u{307e}\u{3057}\u{305f}\u{3002}',
        status_complete = '\u{30d3}\u{30eb}\u{30c9}\u{304c}\u{5b8c}\u{4e86}\u{3057}\u{307e}\u{3057}\u{305f}\u{3002}',
        status_destroyed = '\u{6700}\u{5f8c}\u{306e}\u{30d3}\u{30eb}\u{30c9}\u{304c}\u{7834}\u{58ca}\u{3055}\u{308c}\u{307e}\u{3057}\u{305f}\u{3002}',
        status_nothing_to_destroy = '\u{7834}\u{58ca}\u{3059}\u{308b}\u{3082}\u{306e}\u{304c}\u{3042}\u{308a}\u{307e}\u{305b}\u{3093}\u{3002}',
        language_setting = '\u{8a00}\u{8a9e}',
        build_delay_setting = '\u{30d3}\u{30eb}\u{30c9}\u{9045}\u{5ef6} (\u{79d2})',
        rotation_setting = '\u{56de}\u{8ee2} (Y\u{8ef8})',
        offset_z_setting = '\u{30aa}\u{30d5}\u{30bb}\u{30c3}\u{30c8} Z (\u{524d}\u{65b9})',
        model_name_label = '\u{30e2}\u{30c7}\u{30eb}\u{540d}:',
        part_count_label = '\u{30d1}\u{30fc}\u{30c4}\u{6570}:',
        script_count_label = '\u{30b9}\u{30af}\u{30ea}\u{30d7}\u{30c8}\u{6570}:',
        not_available = 'N/A',
        steal_button = '\u{73fe}\u{5728}\u{306e}\u{30d3}\u{30eb}\u{30c9}\u{3092}\u{76d7}\u{3080}',
        stealer_status_idle = '\u{30de}\u{30c3}\u{30d7}\u{306e}\u{5efa}\u{7bc9}\u{53ef}\u{80fd}\u{306a}\u{30d1}\u{30fc}\u{30c4}\u{3092}\u{30b3}\u{30d4}\u{30fc}\u{3059}\u{308b}\u{6e96}\u{5099}\u{304c}\u{3067}\u{304d}\u{307e}\u{3057}\u{305f}\u{3002}',
        stealer_status_stealing = '\u{30de}\u{30c3}\u{30d7}\u{3092}\u{30b9}\u{30ad}\u{30e3}\u{30f3}\u{4e2d}... %d\u{500b}\u{306e}\u{30d1}\u{30fc}\u{30c4}\u{304c}\u{898b}\u{3064}\u{304b}\u{308a}\u{307e}\u{3057}\u{305f}\u{3002}',
        stealer_status_success = '\u{6210}\u{529f}\u{ff01}\u{4fdd}\u{5b58}\u{5148}: %s',
        stealer_status_fail = '\u{30d3}\u{30eb}\u{30c9}\u{306e}\u{76d7}\u{7528}\u{306b}\u{5931}\u{6557}\u{3057}\u{307e}\u{3057}\u{305f}\u{3002}\u{30a8}\u{30e9}\u{30fc}\u{306f}\u{30b3}\u{30f3}\u{30bd}\u{30fc}\u{30eb}\u{3092}\u{78ba}\u{8a8d}\u{3057}\u{3066}\u{304f}\u{3060}\u{3055}\u{3044}\u{3002}',
        stealer_status_notfound = '\u{30bf}\u{30fc}\u{30b2}\u{30c3}\u{30c8}\u{30d5}\u{30a9}\u{30eb}\u{30c0}\u{306b}\u{30d1}\u{30fc}\u{30c4}\u{304c}\u{898b}\u{3064}\u{304b}\u{308a}\u{307e}\u{305b}\u{3093}\u{3067}\u{3057}\u{305f}\u{3002}',
        status_loading_file = '\u{30d5}\u{30a1}\u{30a4}\u{30eb}\u{304b}\u{3089}\u{8aad}\u{307f}\u{8fbc}\u{307f}\u{4e2d}...',
        status_error_fileread = '\u{30a8}\u{30e9}\u{30fc}: \u{30d5}\u{30a1}\u{30a4}\u{30eb}\u{304c}\u{8aad}\u{307f}\u{53d6}\u{308c}\u{306a}\u{3044}\u{304b}\u{3001}\u{30d5}\u{30a1}\u{30a4}\u{30eb}\u{304c}\u{7a7a}\u{3067}\u{3059}\u{3002}',
        status_error_fileparse = '\u{30a8}\u{30e9}\u{30fc}: \u{7121}\u{52b9}\u{306a}\u{30d5}\u{30a1}\u{30a4}\u{30eb}\u{5f62}\u{5f0f} (\u{6709}\u{52b9}\u{306a}JSON/TXT\u{3067}\u{306f}\u{3042}\u{308a}\u{307e}\u{305b}\u{3093})\u{3002}',
        list_files_button = '\u{30ea}\u{30b9}\u{30c8}',
        status_no_files_found = '\u{30d5}\u{30a1}\u{30a4}\u{30eb}\u{304c}\u{898b}\u{3064}\u{304b}\u{308a}\u{307e}\u{305b}\u{3093}\u{3002}',
    },
    ['\u{d55c}\u{ad6d}\u{c5b4} (Korean)'] = {
        title = 'JJS \u{c790}\u{b3d9} \u{be4c}\u{b354}',
        gui_toggle_label = 'GUI',
        build_tab = '\u{be4c}\u{b4dc}',
        options_tab = '\u{c635}\u{c158}',
        info_tab = '\u{c815}\u{bcf4}',
        stealer_tab = '\u{c2a4}\u{d2f8}\u{b7ec}',
        asset_id_placeholder = '\u{c5d0}\u{c14b} ID \u{b610}\u{b294} \u{d30c}\u{c77c} \u{c774}\u{b984}...',
        load_id_button = 'ID \u{b85c}\u{b4dc}',
        load_file_button = '\u{d30c}\u{c77c} \u{b85c}\u{b4dc}',
        build_button = '\u{be4c}\u{b4dc}',
        pause_button = '\u{c77c}\u{c2dc}\u{c911}\u{c9c0}',
        resume_button = '\u{acc4}\u{c18d}',
        stop_button = '\u{c911}\u{c9c0}',
        destroy_button = '\u{d30c}\u{ad34}',
        status_idle = '\u{b300}\u{ae30} \u{c911}',
        status_loading = '\u{baa8}\u{b378} \u{b85c}\u{b4dc} \u{c911}...',
        status_loaded = '\u{baa8}\u{b378} \u{b85c}\u{b4dc}\u{b428}: %s',
        status_error_load = '\u{c624}\u{b958}: \u{c5d0}\u{c14b}\u{c744} \u{b85c}\u{b4dc}\u{d558}\u{c9c0} \u{babb}\u{d588}\u{c2b5}\u{b2c8}\u{b2e4}.',
        status_error_no_parts = '\u{baa8}\u{b378}\u{c5d0} \u{be4c}\u{b4dc}\u{d560} \u{bd80}\u{d488}\u{c774} \u{c5c6}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        status_error_no_player = '\u{d50c}\u{b808}\u{c774}\u{c5b4} \u{b8e8}\u{d2b8}\u{b97c} \u{cc3e}\u{c744} \u{c218} \u{c5c6}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        status_building = '\u{be4c}\u{b4dc} \u{c911} (%d/%d)',
        status_paused = '\u{c77c}\u{c2dc}\u{c911}\u{c9c0}\u{b428}',
        status_stopped = '\u{be4c}\u{b4dc}\u{ac00} \u{c911}\u{c9c0}\u{b418}\u{c5c8}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        status_complete = '\u{be4c}\u{b4dc} \u{c644}\u{b8cc}.',
        status_destroyed = '\u{b9c8}\u{c9c0}\u{b9c9} \u{be4c}\u{b4dc}\u{ac00} \u{d30c}\u{ad34}\u{b418}\u{c5c8}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        status_nothing_to_destroy = '\u{d30c}\u{ad34}\u{d560} \u{ac83}\u{c774} \u{c5c6}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        language_setting = '\u{c5b8}\u{c5b4}',
        build_delay_setting = '\u{be4c}\u{b4dc} \u{c9c0}\u{c5f0} (\u{cd08})',
        rotation_setting = '\u{d68c}\u{c804} (Y\u{cd95})',
        offset_z_setting = '\u{c624}\u{d504}\u{c14b} Z (\u{c55e}\u{c73c}\u{b85c})',
        model_name_label = '\u{baa8}\u{b378} \u{c774}\u{b984}:',
        part_count_label = '\u{bd80}\u{d488} \u{c218}:',
        script_count_label = '\u{c2a4}\u{d06c}\u{b9bd}\u{d2b8} \u{c218}:',
        not_available = '\u{d574}\u{b2f9} \u{c5c6}\u{c74c}',
        steal_button = '\u{d604}\u{c7ac} \u{be4c}\u{b4dc} \u{d6d4}\u{ce58}\u{ae30}',
        stealer_status_idle = '\u{b9f5}\u{c758} \u{ac74}\u{c124} \u{ac00}\u{b2a5}\u{d55c} \u{bd80}\u{d488}\u{c744} \u{bcf5}\u{c0ac}\u{d560} \u{c900}\u{be44}\u{ac00} \u{b418}\u{c5c8}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        stealer_status_stealing = '\u{b9f5} \u{c2a4}\u{ce94} \u{c911}... %d\u{ac1c}\u{c758} \u{bd80}\u{d488}\u{c744} \u{cc3e}\u{c558}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        stealer_status_success = '\u{c131}\u{acf5}! \u{c800}\u{c7a5} \u{c704}\u{ce58}: %s',
        stealer_status_fail = '\u{be4c}\u{b4dc} \u{d6d4}\u{ce58}\u{ae30} \u{c2e4}\u{d328}. \u{c624}\u{b958}\u{b294} \u{cf58}\u{c194}\u{c744} \u{d655}\u{c778}\u{d558}\u{c138}\u{c694}\u{3002}',
        stealer_status_notfound = '\u{b300}\u{c0c1} \u{d3f4}\u{b354}\u{c5d0}\u{c11c} \u{bd80}\u{d488}\u{c744} \u{cc3e}\u{c744} \u{c218} \u{c5c6}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        status_loading_file = '\u{d30c}\u{c77c}\u{c5d0}\u{c11c} \u{b85c}\u{b4dc} \u{c911}...',
        status_error_fileread = '\u{c624}\u{b958}: \u{d30c}\u{c77c}\u{c744} \u{c77d}\u{c744} \u{c218} \u{c5c6}\u{ac70}\u{b098} \u{d30c}\u{c77c}\u{c774} \u{be44}\u{c5b4} \u{c788}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
        status_error_fileparse = '\u{c624}\u{b958}: \u{c798}\u{babb}\u{b41c} \u{d30c}\u{c77c} \u{d615}\u{c2dd} (\u{c720}\u{d6a8}\u{d55c} JSON/TXT\u{ac00} \u{c544}\u{b2d8}).',
        list_files_button = '\u{baa9}\u{b85d}',
        status_no_files_found = '\u{d30c}\u{c77c}\u{c744} \u{cc3e}\u{c744} \u{c218} \u{c5c6}\u{c2b5}\u{b2c8}\u{b2e4}\u{3002}',
    },
    ['Nederlands (Dutch)'] = {
        title = 'JJS Auto Bouwer',
        gui_toggle_label = 'GUI',
        build_tab = 'Bouwen',
        options_tab = 'Opties',
        info_tab = 'Info',
        stealer_tab = 'Steler',
        asset_id_placeholder = 'Asset ID of Bestandsnaam...',
        load_id_button = 'Laad ID',
        load_file_button = 'Laad Bestand',
        build_button = 'BOUWEN',
        pause_button = 'Pauze',
        resume_button = 'Hervatten',
        stop_button = 'Stop',
        destroy_button = 'Vernietig',
        status_idle = 'Inactief',
        status_loading = 'Model laden...',
        status_loaded = 'Model Geladen: %s',
        status_error_load = 'Fout: Kon asset niet laden.',
        status_error_no_parts = 'Model heeft geen onderdelen om te bouwen.',
        status_error_no_player = 'Speler root niet gevonden.',
        status_building = 'Aan het bouwen (%d/%d)',
        status_paused = 'Gepauzeerd',
        status_stopped = 'Bouw gestopt.',
        status_complete = 'Bouw voltooid.',
        status_destroyed = 'Laatste bouw vernietigd.',
        status_nothing_to_destroy = 'Niets te vernietigen.',
        language_setting = 'Taal',
        build_delay_setting = 'Bouwvertraging (s)',
        rotation_setting = 'Rotatie (Y-as)',
        offset_z_setting = 'Offset Z (Vooruit)',
        model_name_label = 'Modelnaam:',
        part_count_label = 'Aantal onderdelen:',
        script_count_label = 'Aantal scripts:',
        not_available = 'N/B',
        steal_button = 'STEEL HUIDIGE BOUW',
        stealer_status_idle = 'Klaar om de bouwbare delen van de kaart te kopi\u{eb}ren.',
        stealer_status_stealing = 'Kaart scannen... %d onderdelen gevonden.',
        stealer_status_success = 'Succes! Opgeslagen in: %s',
        stealer_status_fail = 'Kon bouw niet stelen. Zie console voor fouten.',
        stealer_status_notfound = 'Geen onderdelen gevonden in de doelmappen.',
        status_loading_file = 'Laden vanuit bestand...',
        status_error_fileread = 'Fout: Kon bestand niet lezen of bestand is leeg.',
        status_error_fileparse = 'Fout: Ongeldig bestandsformaat (geen geldige JSON/TXT).',
        list_files_button = 'Lijst',
        status_no_files_found = 'Geen bestanden gevonden.',
    },
    ['Polski (Polish)'] = {
        title = 'JJS Auto Budowniczy',
        gui_toggle_label = 'GUI',
        build_tab = 'Buduj',
        options_tab = 'Opcje',
        info_tab = 'Info',
        stealer_tab = 'Kradzie\u{17c}',
        asset_id_placeholder = 'ID zasobu lub nazwa pliku...',
        load_id_button = 'Wczytaj ID',
        load_file_button = 'Wczytaj plik',
        build_button = 'BUDUJ',
        pause_button = 'Pauza',
        resume_button = 'Wzn\u{f3}w',
        stop_button = 'Stop',
        destroy_button = 'Zniszcz',
        status_idle = 'Bezczynny',
        status_loading = '\u{141}adowanie modelu...',
        status_loaded = 'Model za\u{142}adowany: %s',
        status_error_load = 'B\u{142}\u{105}d: Nie uda\u{142}o si\u{119} za\u{142}adowa\u{107} zasobu.',
        status_error_no_parts = 'Model nie ma cz\u{119}\u{15b}ci do zbudowania.',
        status_error_no_player = 'Nie znaleziono roota gracza.',
        status_building = 'Budowanie (%d/%d)',
        status_paused = 'Wstrzymano',
        status_stopped = 'Budowanie zatrzymane.',
        status_complete = 'Budowanie uko\u{144}czone.',
        status_destroyed = 'Ostatnia budowla zniszczona.',
        status_nothing_to_destroy = 'Nic do zniszczenia.',
        language_setting = 'J\u{119}zyk',
        build_delay_setting = 'Op\u{f3}\u{17a}nienie budowy (s)',
        rotation_setting = 'Obr\u{f3}t (o\u{15b} Y)',
        offset_z_setting = 'Przesuni\u{119}cie Z (do przodu)',
        model_name_label = 'Nazwa modelu:',
        part_count_label = 'Liczba cz\u{119}\u{15b}ci:',
        script_count_label = 'Liczba skrypt\u{f3}w:',
        not_available = 'N/D',
        steal_button = 'UKRADNIJ OBECN\u{104} BUDOW\u{118}',
        stealer_status_idle = 'Gotowy do skopiowania cz\u{119}\u{15b}ci mapy, kt\u{f3}re mo\u{17c}na zbudowa\u{107}.',
        stealer_status_stealing = 'Skanowanie mapy... Znaleziono %d cz\u{119}\u{15b}ci.',
        stealer_status_success = 'Sukces! Zapisano w: %s',
        stealer_status_fail = 'Nie uda\u{142}o si\u{119} ukra\u{15b}\u{107} budowli. Zobacz konsol\u{119} w poszukiwaniu b\u{142}\u{119}d\u{f3}w.',
        stealer_status_notfound = 'Nie znaleziono \u{17c}adnych cz\u{119}\u{15b}ci w folderach docelowych.',
        status_loading_file = '\u{141}adowanie z pliku...',
        status_error_fileread = 'B\u{142}\u{105}d: Nie mo\u{17c}na odczyta\u{107} pliku lub plik jest pusty.',
        status_error_fileparse = 'B\u{142}\u{105}d: Nieprawid\u{142}owy format pliku (nie jest to prawid\u{142}owy JSON/TXT).',
        list_files_button = 'Lista',
        status_no_files_found = 'Nie znaleziono plik\u{f3}w.',
    },
    ['Portugu\u{ea}s (Portuguese)'] = {
        title = 'Construtor Autom\u{e1}tico JJS',
        gui_toggle_label = 'GUI',
        build_tab = 'Construir',
        options_tab = 'Op\u{e7}\u{f5}es',
        info_tab = 'Info',
        stealer_tab = 'Ladr\u{e3}o',
        asset_id_placeholder = 'ID do Recurso ou Nome do Arquivo...',
        load_id_button = 'Carregar ID',
        load_file_button = 'Carregar Arquivo',
        build_button = 'CONSTRUIR',
        pause_button = 'Pausar',
        resume_button = 'Retomar',
        stop_button = 'Parar',
        destroy_button = 'Destruir',
        status_idle = 'Ocioso',
        status_loading = 'Carregando modelo...',
        status_loaded = 'Modelo Carregado: %s',
        status_error_load = 'Erro: Falha ao carregar o recurso.',
        status_error_no_parts = 'O modelo n\u{e3}o tem pe\u{e7}as para construir.',
        status_error_no_player = 'Raiz do jogador n\u{e3}o encontrada.',
        status_building = 'Construindo (%d/%d)',
        status_paused = 'Pausado',
        status_stopped = 'Constru\u{e7}\u{e3}o parada.',
        status_complete = 'Constru\u{e7}\u{e3}o completa.',
        status_destroyed = '\u{da}ltima constru\u{e7}\u{e3}o destru\u{ed}da.',
        status_nothing_to_destroy = 'Nada para destruir.',
        language_setting = 'Idioma',
        build_delay_setting = 'Atraso na Constru\u{e7}\u{e3}o (s)',
        rotation_setting = 'Rota\u{e7}\u{e3}o (Eixo Y)',
        offset_z_setting = 'Deslocamento Z (Frente)',
        model_name_label = 'Nome do Modelo:',
        part_count_label = 'Contagem de Pe\u{e7}as:',
        script_count_label = 'Contagem de Scripts:',
        not_available = 'N/D',
        steal_button = 'ROUBAR CONSTRU\u{c7}\u{c3}O ATUAL',
        stealer_status_idle = 'Pronto para copiar as partes constru\u{ed}veis do mapa.',
        stealer_status_stealing = 'Escaneando mapa... %d pe\u{e7}as encontradas.',
        stealer_status_success = 'Sucesso! Salvo em: %s',
        stealer_status_fail = 'Falha ao roubar constru\u{e7}\u{e3}o. Veja o console para erros.',
        stealer_status_notfound = 'N\u{e3}o foi poss\u{ed}vel encontrar nenhuma pe\u{e7}a nas pastas de destino.',
        status_loading_file = 'Carregando do arquivo...',
        status_error_fileread = 'Erro: N\u{e3}o foi poss\u{ed}vel ler o arquivo ou o arquivo est\u{e1} vazio.',
        status_error_fileparse = 'Erro: Formato de arquivo inv\u{e1}lido (n\u{e3}o \u{e9} um JSON/TXT v\u{e1}lido).',
        list_files_button = 'Listar',
        status_no_files_found = 'Nenhum arquivo encontrado.',
    },
    ['\u{420}\u{443}\u{441}\u{441}\u{43a}\u{438}\u{439} (Russian)'] = {
        title = '\u{410}\u{432}\u{442}\u{43e}-\u{441}\u{442}\u{440}\u{43e}\u{438}\u{442}\u{435}\u{43b}\u{44c} JJS',
        gui_toggle_label = 'GUI',
        build_tab = '\u{421}\u{442}\u{440}\u{43e}\u{438}\u{442}\u{44c}',
        options_tab = '\u{41e}\u{43f}\u{446}\u{438}\u{438}',
        info_tab = '\u{418}\u{43d}\u{444}\u{43e}',
        stealer_tab = '\u{412}\u{43e}\u{440}',
        asset_id_placeholder = 'ID \u{430}\u{441}\u{441}\u{435}\u{442}\u{430} \u{438}\u{43b}\u{438} \u{438}\u{43c}\u{44f} \u{444}\u{430}\u{439}\u{43b}\u{430}...',
        load_id_button = '\u{417}\u{430}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44c} ID',
        load_file_button = '\u{417}\u{430}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44c} \u{444}\u{430}\u{439}\u{43b}',
        build_button = '\u{421}\u{422}\u{420}\u{41e}\u{418}\u{422}\u{42c}',
        pause_button = '\u{41f}\u{430}\u{443}\u{437}\u{430}',
        resume_button = '\u{41f}\u{440}\u{43e}\u{434}\u{43e}\u{43b}\u{436}\u{438}\u{442}\u{44c}',
        stop_button = '\u{421}\u{442}\u{43e}\u{43f}',
        destroy_button = '\u{423}\u{43d}\u{438}\u{447}\u{442}\u{43e}\u{436}\u{438}\u{442}\u{44c}',
        status_idle = '\u{41e}\u{436}\u{438}\u{434}\u{430}\u{43d}\u{438}\u{435}',
        status_loading = '\u{417}\u{430}\u{433}\u{440}\u{443}\u{437}\u{43a}\u{430} \u{43c}\u{43e}\u{434}\u{435}\u{43b}\u{438}...',
        status_loaded = '\u{41c}\u{43e}\u{434}\u{435}\u{43b}\u{44c} \u{437}\u{430}\u{433}\u{440}\u{443}\u{436}\u{435}\u{43d}\u{430}: %s',
        status_error_load = '\u{41e}\u{448}\u{438}\u{431}\u{43a}\u{430}: \u{43d}\u{435} \u{443}\u{434}\u{430}\u{43b}\u{43e}\u{441}\u{44c} \u{437}\u{430}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44c} \u{430}\u{441}\u{441}\u{435}\u{442}.',
        status_error_no_parts = '\u{412} \u{43c}\u{43e}\u{434}\u{435}\u{43b}\u{438} \u{43d}\u{435}\u{442} \u{434}\u{435}\u{442}\u{430}\u{43b}\u{435}\u{439} \u{434}\u{43b}\u{44f} \u{43f}\u{43e}\u{441}\u{442}\u{440}\u{43e}\u{439}\u{43a}\u{438}.',
        status_error_no_player = '\u{41a}\u{43e}\u{440}\u{435}\u{43d}\u{44c} \u{438}\u{433}\u{440}\u{43e}\u{43a}\u{430} \u{43d}\u{435} \u{43d}\u{430}\u{439}\u{434}\u{435}\u{43d}.',
        status_building = '\u{421}\u{442}\u{440}\u{43e}\u{438}\u{442}\u{435}\u{43b}\u{44c}\u{441}\u{442}\u{432}\u{43e} (%d/%d)',
        status_paused = '\u{41d}\u{430} \u{43f}\u{430}\u{443}\u{437}\u{435}',
        status_stopped = '\u{421}\u{442}\u{440}\u{43e}\u{438}\u{442}\u{435}\u{43b}\u{44c}\u{441}\u{442}\u{432}\u{43e} \u{43e}\u{441}\u{442}\u{430}\u{43d}\u{43e}\u{432}\u{43b}\u{435}\u{43d}\u{43e}.',
        status_complete = '\u{421}\u{442}\u{440}\u{43e}\u{438}\u{442}\u{435}\u{43b}\u{44c}\u{441}\u{442}\u{432}\u{43e} \u{437}\u{430}\u{432}\u{435}\u{440}\u{448}\u{435}\u{43d}\u{43e}.',
        status_destroyed = '\u{41f}\u{43e}\u{441}\u{43b}\u{435}\u{434}\u{43d}\u{435}\u{435} \u{441}\u{442}\u{440}\u{43e}\u{435}\u{43d}\u{438}\u{435} \u{443}\u{43d}\u{438}\u{447}\u{442}\u{43e}\u{436}\u{435}\u{43d}\u{43e}.',
        status_nothing_to_destroy = '\u{41d}\u{435}\u{447}\u{435}\u{433}\u{43e} \u{443}\u{43d}\u{438}\u{447}\u{442}\u{43e}\u{436}\u{430}\u{442}\u{44c}.',
        language_setting = '\u{42f}\u{437}\u{44b}\u{43a}',
        build_delay_setting = '\u{417}\u{430}\u{434}\u{435}\u{440}\u{436}\u{43a}\u{430} \u{441}\u{442}\u{440}\u{43e}\u{438}\u{442}\u{435}\u{43b}\u{44c}\u{441}\u{442}\u{432}\u{430} (\u{441})',
        rotation_setting = '\u{412}\u{440}\u{430}\u{449}\u{435}\u{43d}\u{438}\u{435} (\u{43e}\u{441}\u{44c} Y)',
        offset_z_setting = '\u{421}\u{43c}\u{435}\u{449}\u{435}\u{43d}\u{438}\u{435} Z (\u{432}\u{43f}\u{435}\u{440}\u{435}\u{434})',
        model_name_label = '\u{418}\u{43c}\u{44f} \u{43c}\u{43e}\u{434}\u{435}\u{43b}\u{438}:',
        part_count_label = '\u{41a}\u{43e}\u{43b}-\u{432}\u{43e} \u{434}\u{435}\u{442}\u{430}\u{43b}\u{435}\u{439}:',
        script_count_label = '\u{41a}\u{43e}\u{43b}-\u{432}\u{43e} \u{441}\u{43a}\u{440}\u{438}\u{43f}\u{442}\u{43e}\u{432}:',
        not_available = '\u{41d}/\u{414}',
        steal_button = '\u{423}\u{41a}\u{420}\u{410}\u{421}\u{422}\u{42c} \u{422}\u{415}\u{41a}\u{423}\u{429}\u{423}\u{42e} \u{41f}\u{41e}\u{421}\u{422}\u{420}\u{41e}\u{419}\u{41a}\u{423}',
        stealer_status_idle = '\u{413}\u{43e}\u{442}\u{43e}\u{432} \u{441}\u{43a}\u{43e}\u{43f}\u{438}\u{440}\u{43e}\u{432}\u{430}\u{442}\u{44c} \u{441}\u{442}\u{440}\u{43e}\u{438}\u{442}\u{435}\u{43b}\u{44c}\u{43d}\u{44b}\u{435} \u{447}\u{430}\u{441}\u{442}\u{438} \u{43a}\u{430}\u{440}\u{442}\u{44b}.',
        stealer_status_stealing = '\u{421}\u{43a}\u{430}\u{43d}\u{438}\u{440}\u{43e}\u{432}\u{430}\u{43d}\u{438}\u{435} \u{43a}\u{430}\u{440}\u{442}\u{44b}... \u{41d}\u{430}\u{439}\u{434}\u{435}\u{43d}\u{43e} %d \u{434}\u{435}\u{442}\u{430}\u{43b}\u{435}\u{439}.',
        stealer_status_success = '\u{423}\u{441}\u{43f}\u{435}\u{448}\u{43d}\u{43e}! \u{421}\u{43e}\u{445}\u{440}\u{430}\u{43d}\u{435}\u{43d}\u{43e} \u{432}: %s',
        stealer_status_fail = '\u{41d}\u{435} \u{443}\u{434}\u{430}\u{43b}\u{43e}\u{441}\u{44c} \u{443}\u{43a}\u{440}\u{430}\u{441}\u{442}\u{44c} \u{43f}\u{43e}\u{441}\u{442}\u{440}\u{43e}\u{439}\u{43a}\u{443}. \u{421}\u{43c}\u{43e}\u{442}\u{440}\u{438}\u{442}\u{435} \u{43a}\u{43e}\u{43d}\u{441}\u{43e}\u{43b}\u{44c} \u{434}\u{43b}\u{44f} \u{43e}\u{448}\u{438}\u{431}\u{43e}\u{43a}.',
        stealer_status_notfound = '\u{41d}\u{435} \u{443}\u{434}\u{430}\u{43b}\u{43e}\u{441}\u{44c} \u{43d}\u{430}\u{439}\u{442}\u{438} \u{434}\u{435}\u{442}\u{430}\u{43b}\u{438} \u{432} \u{446}\u{435}\u{43b}\u{435}\u{432}\u{44b}\u{445} \u{43f}\u{430}\u{43f}\u{43a}\u{430}\u{445}.',
        status_loading_file = '\u{417}\u{430}\u{433}\u{440}\u{443}\u{437}\u{43a}\u{430} \u{438}\u{437} \u{444}\u{430}\u{439}\u{43b}\u{430}...',
        status_error_fileread = '\u{41e}\u{448}\u{438}\u{431}\u{43a}\u{430}: \u{43d}\u{435} \u{443}\u{434}\u{430}\u{43b}\u{43e}\u{441}\u{44c} \u{43f}\u{440}\u{43e}\u{447}\u{438}\u{442}\u{430}\u{442}\u{44c} \u{444}\u{430}\u{439}\u{43b} \u{438}\u{43b}\u{438} \u{444}\u{430}\u{439}\u{43b} \u{43f}\u{443}\u{441}\u{442}.',
        status_error_fileparse = '\u{41e}\u{448}\u{438}\u{431}\u{43a}\u{430}: \u{43d}\u{435}\u{432}\u{435}\u{440}\u{43d}\u{44b}\u{439} \u{444}\u{43e}\u{440}\u{43c}\u{430}\u{442} \u{444}\u{430}\u{439}\u{43b}\u{430} (\u{43d}\u{435} \u{44f}\u{432}\u{43b}\u{44f}\u{435}\u{442}\u{441}\u{44f} \u{434}\u{43e}\u{43f}\u{443}\u{441}\u{442}\u{438}\u{43c}\u{44b}\u{43c} JSON/TXT).',
        list_files_button = '\u{421}\u{43f}\u{438}\u{441}\u{43e}\u{43a}',
        status_no_files_found = '\u{424}\u{430}\u{439}\u{43b}\u{44b} \u{43d}\u{435} \u{43d}\u{430}\u{439}\u{434}\u{435}\u{43d}\u{44b}.',
    },
}
local u10 = {
    'English',
    '\u{627}\u{644}\u{639}\u{631}\u{628}\u{64a}\u{629} (Arabic)',
    '\u{4e2d}\u{6587} (Chinese)',
    'Deutsch (German)',
    'Espa\u{f1}ol (Spanish)',
    'Fran\u{e7}ais (French)',
    '\u{939}\u{93f}\u{928}\u{94d}\u{926}\u{940} (Hindi)',
    'Italiano (Italian)',
    '\u{65e5}\u{672c}\u{8a9e} (Japanese)',
    '\u{d55c}\u{ad6d}\u{c5b4} (Korean)',
    'Nederlands (Dutch)',
    'Polski (Polish)',
    'Portugu\u{ea}s (Portuguese)',
    '\u{420}\u{443}\u{441}\u{441}\u{43a}\u{438}\u{439} (Russian)',
}

u8.Settings = {
    BuildDelay = 0.05,
    BuildRotation = 0,
    BuildOffset = Vector3.new(0, 0, -25),
}
u8.State = {
    isBuilding = false,
    isPaused = false,
    stopRequested = false,
    currentSourceModel = nil,
    builtParts = {},
    guiVisible = true,
    currentLanguage = 'English',
}
u8.Connections = {}
u8.GUIElementsToTranslate = {}

local u11 = nil
local u12 = nil

pcall(function()
    u11 = _ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('BuildEvent')
    u12 = workspace:WaitForChild('Map'):WaitForChild('Destructible'):WaitForChild('Buildable')
end)

local function u14()
    local v13 = _Players.LocalPlayer.Character or _Players.LocalPlayer.CharacterAdded:Wait()

    if v13 then
        v13 = v13:FindFirstChild('HumanoidRootPart')
    end

    return v13
end

function u8.GetText(p15, p16, ...)
    local v17 = u9[p15.State.currentLanguage] and u9[p15.State.currentLanguage][p16] or (u9.English[p16] or 'Translation_Error')

    if select('#', ...) > 0 then
        v17 = string.format(v17, ...) or v17
    end

    return v17
end
function u8.waitForNewPart(_, p18)
    local v19 = p18 or 2
    local u20 = nil
    local v22 = u12.DescendantAdded:Connect(function(p21)
        if p21:IsA('BasePart') and not table.find(u8.State.builtParts, p21) then
            u20 = p21
        end
    end)
    local v23 = tick()

    while not u20 and tick() - v23 < v19 do
        _RunService.Heartbeat:Wait()
    end

    v22:Disconnect()

    return u20
end
function u8.LoadAsset(p24, p25)
    if not p24.State.isBuilding then
        if p24.State.currentSourceModel then
            p24.State.currentSourceModel:Destroy()
        end

        p24.State.currentSourceModel = nil
        p24.GUI.InfoLabel.Text = p24:GetText('status_loading')

        local v26, v27 = pcall(game.GetObjects, game, 'rbxassetid://' .. p25)

        if v26 and (v27 and #v27 > 0) then
            local v28 = v27[1]
            local v29

            if v28:IsA('Model') then
                v29 = v28
            else
                v29 = Instance.new('Model')
                v29.Name = v28.Name
                v28.Parent = v29
            end

            local v30, v31, v32 = ipairs(v29:GetDescendants())

            while true do
                local u33

                v32, u33 = v30(v31, v32)

                if v32 == nil then
                    break
                end
                if not (u33:IsA('BasePart') or (u33:IsA('Model') or u33:IsA('Folder'))) then
                    pcall(function()
                        u33:Destroy()
                    end)
                end
            end

            v29.Parent = _CoreGui
            p24.State.currentSourceModel = v29
            p24.GUI.InfoLabel.Text = p24:GetText('status_loaded', v29.Name:sub(1, 20))

            p24:UpdateInfoTab()
        else
            p24.GUI.InfoLabel.Text = p24:GetText('status_error_load')
        end

        p24:UpdateGUIState()
    end
end
function u8.LoadFromFile(p34, p35)
    if p34.State.isBuilding or not readfile then
        return
    else
        p34.GUI.InfoLabel.Text = p34:GetText('status_loading_file')

        local v36

        if p35:match('%.json$') or p35:match('%.txt$') then
            v36 = p35
        else
            v36 = p35 .. '.txt'
        end

        local v37, v38 = pcall(readfile, v36)

        if v37 and (v38 and v38 ~= '') then
            local v39, v40 = pcall(_HttpService.JSONDecode, _HttpService, v38)

            if v39 and typeof(v40) == 'table' then
                if p34.State.currentSourceModel then
                    p34.State.currentSourceModel:Destroy()
                end

                local _Model = Instance.new('Model')

                _Model.Name = p35:gsub('%.txt$', ''):gsub('%.json$', '')

                local v42, v43, v44 = ipairs(v40.Parts or {})

                while true do
                    local v45

                    v44, v45 = v42(v43, v44)

                    if v44 == nil then
                        break
                    end

                    local v46 = Instance.new(v45.ClassName)

                    v46.Size = Vector3.new(unpack(v45.Size))
                    v46.Color = Color3.new(unpack(v45.Color))
                    v46.Material = Enum.Material[v45.Material]
                    v46.Transparency = v45.Transparency
                    v46.CFrame = CFrame.new(unpack(v45.CFrame))
                    v46.Anchored = true
                    v46.Parent = _Model
                end

                _Model.PrimaryPart = _Model:FindFirstChildOfClass('BasePart')
                _Model.Parent = _CoreGui
                p34.State.currentSourceModel = _Model
                p34.GUI.InfoLabel.Text = p34:GetText('status_loaded', _Model.Name:sub(1, 20))

                p34:UpdateInfoTab()
                p34:UpdateGUIState()
            else
                p34.GUI.InfoLabel.Text = p34:GetText('status_error_fileparse')
            end
        else
            p34.GUI.InfoLabel.Text = p34:GetText('status_error_fileread')

            return
        end
    end
end
function u8.StealBuild(p47)
    if writefile then
        local _HttpService2 = game:GetService('HttpService')
        local _StealerStatusLabel = p47.GUI.StealerStatusLabel

        _StealerStatusLabel.Text = p47:GetText('stealer_status_stealing', 0)

        local v50 = {
            workspace.Map:FindFirstChild('Destructible', true),
            workspace.Map:FindFirstChild('Core', true),
        }
        local v51, v52, v53 = ipairs(v50)
        local v54 = {}
        local v55 = 0
        local v56 = {Parts = {}}

        while true do
            local v57

            v53, v57 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if v57 and v57:FindFirstChild('Buildable') then
                local v58, v59, v60 = ipairs(v57.Buildable:GetDescendants())

                while true do
                    local v61

                    v60, v61 = v58(v59, v60)

                    if v60 == nil then
                        break
                    end
                    if v61:IsA('BasePart') then
                        table.insert(v54, v61)
                    end
                end
            end
        end

        if #v54 ~= 0 then
            local _CFrame = v54[1].CFrame
            local v63, v64, v65 = ipairs(v54)

            while true do
                local v66

                v65, v66 = v63(v64, v65)

                if v65 == nil then
                    break
                end

                v55 = v55 + 1
                _StealerStatusLabel.Text = p47:GetText('stealer_status_stealing', v55)

                local v67 = {
                    _CFrame:ToObjectSpace(v66.CFrame):GetComponents(),
                }
                local v68 = {
                    v66.Color.R,
                    v66.Color.G,
                    v66.Color.B,
                }
                local v69 = {
                    v66.Size.X,
                    v66.Size.Y,
                    v66.Size.Z,
                }

                table.insert(v56.Parts, {
                    ClassName = v66.ClassName,
                    CFrame = v67,
                    Size = v69,
                    Color = v68,
                    Material = v66.Material.Name,
                    Transparency = v66.Transparency,
                })

                if v55 % 20 == 0 then
                    task.wait()
                end
            end

            local v70, v71 = pcall(_HttpService2.JSONEncode, _HttpService2, v56)

            if v70 then
                local v72 = ('BuildFile_%s_%s.txt'):format(os.date('%Y_%m_%d_%H%M%S'), ((_HttpService2:GenerateGUID(true) or tostring(os.time())):gsub('-', ''):sub(1, 8)))
                local v73, v74 = pcall(writefile, v72, v71)

                if v73 then
                    _StealerStatusLabel.Text = p47:GetText('stealer_status_success', v72)
                else
                    _StealerStatusLabel.Text = p47:GetText('stealer_status_fail')

                    warn('[RBXCORE Stealer] WriteFile failed:', v74)
                end
            else
                _StealerStatusLabel.Text = p47:GetText('stealer_status_fail')

                warn('[RBXCORE Stealer] JSON Encoding failed:', v71)
            end
        else
            _StealerStatusLabel.Text = p47:GetText('stealer_status_notfound')

            return
        end
    else
        p47.GUI.StealerStatusLabel.Text = 'writefile is not supported'

        return
    end
end
function u8.DestroyLastBuild(p75)
    if #p75.State.builtParts ~= 0 then
        u11:FireServer('Delete', p75.State.builtParts)
        table.clear(p75.State.builtParts)

        p75.GUI.InfoLabel.Text = p75:GetText('status_destroyed')
    else
        p75.GUI.InfoLabel.Text = p75:GetText('status_nothing_to_destroy')
    end
end
function u8.BuildModel(p76)
    if p76.State.isBuilding or not (p76.State.currentSourceModel and u11) then
        return
    end

    local _State = p76.State

    p76.State.stopRequested = false
    _State.isBuilding = true

    p76:UpdateGUIState()

    local v78 = u14()
    local v79, v80, v81 = ipairs(p76.State.currentSourceModel:GetDescendants())
    local v82 = {}

    while true do
        local v83

        v81, v83 = v79(v80, v81)

        if v81 == nil then
            break
        end
        if v83:IsA('BasePart') then
            table.insert(v82, v83)
        end
    end

    local v84 = #v82

    if not v78 or v84 == 0 then
        p76.State.isBuilding = false

        p76:UpdateGUIState()

        p76.GUI.InfoLabel.Text = v84 == 0 and p76:GetText('status_error_no_parts') or p76:GetText('status_error_no_player')

        return
    end

    local v85 = CFrame.Angles(0, math.rad(p76.Settings.BuildRotation), 0)
    local v86 = CFrame.new(p76.Settings.BuildOffset)
    local v87 = v78.CFrame * v85 * v86

    if not p76.State.currentSourceModel.PrimaryPart then
        p76.State.currentSourceModel.PrimaryPart = p76.State.currentSourceModel:FindFirstChildOfClass('BasePart')
    end

    local v88 = p76.State.currentSourceModel:GetPivot()

    if not v88 then
        p76.State.isBuilding = false

        p76:UpdateGUIState()
        warn('Build failed: Model has no valid pivot/primary part.')

        return
    end

    table.clear(p76.State.builtParts)

    local v89, v90, v91 = ipairs(v82)

    while true do
        local v92

        v91, v92 = v89(v90, v91)

        if v91 == nil or p76.State.stopRequested then
            break
        end

        local v93 = v91

        while p76.State.isPaused do
            p76.GUI.StatusLabel.Text = p76:GetText('status_paused')

            task.wait(0.1)

            if p76.State.stopRequested then
                break
            end
        end

        if p76.State.stopRequested then
            break
        end

        p76.GUI.StatusLabel.Text = p76:GetText('status_building', v93, v84)
        p76.GUI.ProgressBar.Size = UDim2.fromScale(v93 / v84, 1)

        local v94 = v87 * v88:ToObjectSpace(v92.CFrame)

        u11:FireServer('Create', v92:IsA('WedgePart') and 'Wedge' or (v92:IsA('TrussPart') and 'Truss' or 'Part'), v94.Position)

        local v95 = p76:waitForNewPart(2)

        if v95 then
            u11:FireServer('Move', {
                {
                    v95,
                    v94,
                    v92.Size,
                },
            })
            u11:FireServer('Color', {v95}, v92.Color)
            u11:FireServer('Material', {v95}, v92.Material.Name)
            u11:FireServer('Transparency', {v95}, tostring(v92.Transparency))
            table.insert(p76.State.builtParts, v95)
        end
        if p76.Settings.BuildDelay > 0 then
            task.wait(p76.Settings.BuildDelay)
        end
    end

    local v96 = p76.State.stopRequested and p76:GetText('status_stopped') or p76:GetText('status_complete')

    if v96 == p76:GetText('status_complete') and p76.State.currentSourceModel then
        p76.State.currentSourceModel:Destroy()

        p76.State.currentSourceModel = nil
    end

    p76.GUI.InfoLabel.Text = v96
    p76.GUI.StatusLabel.Text = p76:GetText('status_idle')

    local _State2 = p76.State

    p76.State.isPaused = false
    _State2.isBuilding = false
    p76.GUI.ProgressBar.Size = UDim2.fromScale(0, 1)

    p76:UpdateInfoTab()
    p76:UpdateGUIState()
end

local u146 = {
    Create = function(_, p98, p99)
        local v100 = Instance.new(p98)
        local v101, v102, v103 = pairs(p99 or {})

        while true do
            local v104

            v103, v104 = v101(v102, v103)

            if v103 == nil then
                break
            end

            v100[v103] = v104
        end

        return v100
    end,
    RegisterTranslatable = function(_, p105, p106, p107)
        u8.GUIElementsToTranslate[p105] = {
            key = p106,
            isPlaceholder = p107,
        }
    end,
    MakeDraggable = function(_, p108)
        local u109 = false
        local u110 = nil
        local u111 = nil

        table.insert(u8.Connections, p108.InputBegan:Connect(function(p112)
            if p112.UserInputType == Enum.UserInputType.MouseButton1 or p112.UserInputType == Enum.UserInputType.Touch then
                local _Position = p112.Position

                u111 = p108.Parent.Position
                u110 = _Position
                u109 = true

                local u114 = nil
                local u117 = _UserInputService.InputChanged:Connect(function(p115)
                    if u109 and (p115.UserInputType == Enum.UserInputType.MouseMovement or p115.UserInputType == Enum.UserInputType.Touch) then
                        local v116 = p115.Position - u110

                        p108.Parent.Position = UDim2.new(u111.X.Scale, u111.X.Offset + v116.X, u111.Y.Scale, u111.Y.Offset + v116.Y)
                    end
                end)

                u114 = p112.Changed:Connect(function()
                    if p112.UserInputState == Enum.UserInputState.End then
                        u109 = false

                        u117:Disconnect()
                        u114:Disconnect()
                    end
                end)

                table.insert(u8.Connections, u117)
                table.insert(u8.Connections, u114)
            end
        end))
    end,
    CreateSlider = function(p118, p119, p120, p121, p122, p123, p124, p125)
        local _Frame = p118:Create('Frame', {
            Parent = p119,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 55),
        })

        p118:RegisterTranslatable(p118:Create('TextLabel', {
            Parent = _Frame,
            Size = UDim2.new(1, 0, 0, 20),
            BackgroundTransparency = 1,
            Font = Enum.Font.SourceSans,
            TextColor3 = Color3.fromRGB(200, 200, 200),
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
        }), p120)

        local _TextBox = p118:Create('TextBox', {
            Parent = _Frame,
            Size = UDim2.new(0.5, -10, 0, 20),
            Position = UDim2.fromScale(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
            Font = Enum.Font.SourceSansBold,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Right,
            ClearTextOnFocus = false,
        })

        p118:Create('UICorner', {
            Parent = _TextBox,
            CornerRadius = UDim.new(0, 4),
        })

        local _Frame2 = p118:Create('Frame', {
            Parent = _Frame,
            Size = UDim2.new(1, 0, 0, 8),
            Position = UDim2.new(0, 0, 0, 25),
            BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        })

        p118:Create('UICorner', {
            Parent = _Frame2,
            CornerRadius = UDim.new(1, 0),
        })

        local _Frame3 = p118:Create('Frame', {
            Parent = _Frame2,
            BackgroundColor3 = Color3.fromRGB(0, 120, 255),
            BorderSizePixel = 0,
        })

        p118:Create('UICorner', {
            Parent = _Frame3,
            CornerRadius = UDim.new(1, 0),
        })

        local _Frame4 = p118:Create('Frame', {
            Parent = _Frame2,
            Size = UDim2.new(0, 16, 0, 16),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            ZIndex = 2,
        })

        p118:Create('UICorner', {
            Parent = _Frame4,
            CornerRadius = UDim.new(1, 0),
        })

        local u131 = p123
        local u132 = false

        local function u139(p133, p134)
            u131 = math.clamp(p133, p121, p122)

            if p124 then
                u131 = math.round(u131)
            end

            local v135 = (u131 - p121) / (p122 - p121)
            local v136 = _Frame3
            local v137 = _Frame4
            local v138 = UDim2.fromScale(v135, 1)

            v137.Position = UDim2.fromScale(v135, 0.5)
            v136.Size = v138

            if not p134 then
                _TextBox.Text = p124 and tostring(u131) or string.format('%.2f', u131)
            end

            p125(u131)
        end

        u139(p123)
        table.insert(u8.Connections, _TextBox.FocusLost:Connect(function(p140)
            if p140 then
                local v141 = tonumber(_TextBox.Text)

                if v141 then
                    u139(v141, true)
                else
                    _TextBox.Text = tostring(u131)
                end
            end
        end))
        table.insert(u8.Connections, _Frame4.InputBegan:Connect(function(p142)
            if p142.UserInputType == Enum.UserInputType.MouseButton1 or p142.UserInputType == Enum.UserInputType.Touch then
                u132 = true
            end
        end))
        table.insert(u8.Connections, _UserInputService.InputEnded:Connect(function(p143)
            if p143.UserInputType == Enum.UserInputType.MouseButton1 or p143.UserInputType == Enum.UserInputType.Touch then
                u132 = false
            end
        end))
        table.insert(u8.Connections, _UserInputService.InputChanged:Connect(function(p144)
            if u132 and (p144.UserInputType == Enum.UserInputType.MouseMovement or p144.UserInputType == Enum.UserInputType.Touch) then
                local v145 = math.clamp((p144.Position.X - _Frame2.AbsolutePosition.X) / _Frame2.AbsoluteSize.X, 0, 1)

                u139(p121 + (p122 - p121) * v145)
            end
        end))
    end,
}

function u8.CreateGUI(p147)
    p147.GUI = {}

    local _GUI = p147.GUI
    local u149 = u146

    _GUI.ScreenGui = u149:Create('ScreenGui', {
        Name = 'RobloxCore',
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = _CoreGui,
    })
    _GUI.MainFrame = u149:Create('Frame', {
        Parent = _GUI.ScreenGui,
        Size = UDim2.new(0, 300, 0, 380),
        Position = UDim2.new(0.5, -150, 0.5, -190),
        BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        BorderSizePixel = 0,
    })

    u149:Create('UICorner', {
        Parent = _GUI.MainFrame,
        CornerRadius = UDim.new(0, 6),
    })
    u149:Create('UIStroke', {
        Parent = _GUI.MainFrame,
        Color = Color3.fromRGB(80, 80, 80),
        Thickness = 1,
    })

    local _Frame5 = u149:Create('Frame', {
        Parent = _GUI.MainFrame,
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        BorderSizePixel = 0,
    })

    u149:RegisterTranslatable(u149:Create('TextLabel', {
        Parent = _Frame5,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 16,
    }), 'title')
    u149:MakeDraggable(_Frame5)

    local _Frame6 = u149:Create('Frame', {
        Parent = _GUI.MainFrame,
        Size = UDim2.new(1, -20, 1, -40),
        Position = UDim2.new(0, 10, 0, 30),
        BackgroundTransparency = 1,
    })
    local _Frame7 = u149:Create('Frame', {
        Parent = _Frame6,
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
    })
    local _Frame8 = u149:Create('Frame', {
        Parent = _Frame5,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Visible = _UserInputService.TouchEnabled,
    })
    local _TextButton = u149:Create('TextButton', {
        Parent = _Frame8,
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(0, 5, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.SourceSansBold,
        Text = '<',
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 20,
    })
    local _TextButton2 = u149:Create('TextButton', {
        Parent = _Frame8,
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(1, -35, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.SourceSansBold,
        Text = '>',
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 20,
    })

    frames = {}
    _GUI.Tabs = {}

    local u156 = {
        'build_tab',
        'stealer_tab',
        'options_tab',
        'info_tab',
    }
    local u157 = 1

    local function u164(p158)
        if p147.State.isBuilding then
            return
        end

        local v159 = nil
        local v160

        if type(p158) ~= 'number' then
            local v161, v162

            v161, v162, v160 = ipairs(u156)

            while true do
                local v163

                v160, v163 = v161(v162, v160)

                if v160 == nil then
                    v160 = v159

                    break
                end
                if v163 == p158 then
                    break
                end
            end
        else
            v160 = p158
        end
        if v160 then
            _GUI.Tabs[u156[u157] ].BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            frames[u156[u157] ].Visible = false
            u157 = v160
            _GUI.Tabs[u156[u157] ].BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            frames[u156[u157] ].Visible = true
        end
    end

    table.insert(p147.Connections, _TextButton.MouseButton1Click:Connect(function()
        u164((u157 - 2 + #u156) % #u156 + 1)
    end))
    table.insert(p147.Connections, _TextButton2.MouseButton1Click:Connect(function()
        u164(u157 % #u156 + 1)
    end))

    local v165, v166, u167 = ipairs(u156)
    local v168 = u157
    local u169 = u164
    local u170 = _GUI

    while true do
        local v171

        u167, v171 = v165(v166, u167)

        if u167 == nil then
            break
        end

        local _TextButton3 = u149:Create('TextButton', {
            Parent = _Frame7,
            Size = UDim2.new(0.25, -2, 1, 0),
            Position = UDim2.new(0.25 * (u167 - 1), 0, 0, 0),
            BackgroundColor3 = Color3.fromRGB(40, 40, 40),
            Font = Enum.Font.SourceSansSemibold,
            TextColor3 = Color3.fromRGB(200, 200, 200),
            TextSize = 14,
            BorderSizePixel = 0,
        })

        u170.Tabs[v171] = _TextButton3

        u149:RegisterTranslatable(_TextButton3, v171)

        frames[v171] = u149:Create('Frame', {
            Parent = _Frame6,
            Size = UDim2.new(1, 0, 1, -35),
            Position = UDim2.new(0, 0, 0, 35),
            BackgroundTransparency = 1,
            Visible = false,
        })

        table.insert(p147.Connections, _TextButton3.MouseButton1Click:Connect(function()
            u169(u167)
        end))
    end

    u169(v168)

    local _build_tab = frames.build_tab
    local _Frame9 = u149:Create('Frame', {
        Parent = _build_tab,
        Size = UDim2.new(1, 0, 0, 30),
        Position = UDim2.new(0, 0, 0, 5),
        BackgroundTransparency = 1,
    })

    u170.AssetIdBox = u149:Create('TextBox', {
        Parent = _Frame9,
        Size = UDim2.new(1, -55, 1, 0),
        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        TextColor3 = Color3.fromRGB(255, 255, 255),
    })

    u149:RegisterTranslatable(u170.AssetIdBox, 'asset_id_placeholder', true)

    u170.ListFilesButton = u149:Create('TextButton', {
        Parent = _Frame9,
        Size = UDim2.new(0, 50, 1, 0),
        Position = UDim2.new(1, -50, 0, 0),
        BackgroundColor3 = Color3.fromRGB(60, 60, 60),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u149:RegisterTranslatable(u170.ListFilesButton, 'list_files_button')

    local _Frame10 = u149:Create('Frame', {
        Parent = _build_tab,
        Size = UDim2.new(1, 0, 0, 30),
        Position = UDim2.new(0, 0, 0, 40),
        BackgroundTransparency = 1,
    })

    u149:Create('UIListLayout', {
        Parent = _Frame10,
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 5),
    })

    u170.LoadIdButton = u149:Create('TextButton', {
        Parent = _Frame10,
        Size = UDim2.new(0.5, -3, 1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 120, 255),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u149:RegisterTranslatable(u170.LoadIdButton, 'load_id_button')

    u170.LoadFileButton = u149:Create('TextButton', {
        Parent = _Frame10,
        Size = UDim2.new(0.5, -2, 1, 0),
        BackgroundColor3 = Color3.fromRGB(20, 140, 20),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u149:RegisterTranslatable(u170.LoadFileButton, 'load_file_button')

    local _Frame11 = u149:Create('Frame', {
        Parent = _build_tab,
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.new(0, 0, 0, 75),
        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
    })

    u149:Create('UICorner', {
        Parent = _Frame11,
        CornerRadius = UDim.new(0, 4),
    })

    u170.ProgressBar = u149:Create('Frame', {
        Parent = _Frame11,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3.fromRGB(0, 120, 255),
        BorderSizePixel = 0,
    })

    u149:Create('UICorner', {
        Parent = u170.ProgressBar,
        CornerRadius = UDim.new(0, 4),
    })

    u170.StatusLabel = u149:Create('TextLabel', {
        Parent = _Frame11,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Enum.Font.SourceSansSemibold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 12,
    })

    u149:RegisterTranslatable(u170.StatusLabel, 'status_idle')

    u170.BuildButton = u149:Create('TextButton', {
        Parent = _build_tab,
        Size = UDim2.new(1, 0, 0, 40),
        Position = UDim2.new(0, 0, 0, 100),
        BackgroundColor3 = Color3.fromRGB(0, 180, 100),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 20,
    })

    u149:RegisterTranslatable(u170.BuildButton, 'build_button')

    local _Frame12 = u149:Create('Frame', {
        Parent = _build_tab,
        Size = UDim2.new(1, 0, 0, 30),
        Position = UDim2.new(0, 0, 0, 150),
        BackgroundTransparency = 1,
    })

    u149:Create('UIListLayout', {
        Parent = _Frame12,
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 5),
    })

    u170.PauseButton = u149:Create('TextButton', {
        Parent = _Frame12,
        Size = UDim2.new(0.3, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 165, 0),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u149:RegisterTranslatable(u170.PauseButton, 'pause_button')

    u170.StopButton = u149:Create('TextButton', {
        Parent = _Frame12,
        Size = UDim2.new(0.3, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(230, 60, 60),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u149:RegisterTranslatable(u170.StopButton, 'stop_button')

    u170.DestroyButton = u149:Create('TextButton', {
        Parent = _Frame12,
        Size = UDim2.new(0.3, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(180, 40, 180),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u149:RegisterTranslatable(u170.DestroyButton, 'destroy_button')

    u170.InfoLabel = u149:Create('TextLabel', {
        Parent = _build_tab,
        Size = UDim2.new(1, 0, 1, -190),
        Position = UDim2.new(0, 0, 0, 190),
        BackgroundTransparency = 1,
        Font = Enum.Font.SourceSansItalic,
        TextColor3 = Color3.fromRGB(150, 150, 150),
        TextSize = 12,
        Text = '',
    })
    u170.FileListFrame = u149:Create('ScrollingFrame', {
        Parent = u170.ScreenGui,
        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        BorderSizePixel = 1,
        BorderColor3 = Color3.fromRGB(80, 80, 80),
        Visible = false,
        ZIndex = 11,
    })

    u149:Create('UIListLayout', {
        Parent = u170.FileListFrame,
    })
    u149:Create('UICorner', {
        Parent = u170.FileListFrame,
        CornerRadius = UDim.new(0, 4),
    })

    local _stealer_tab = frames.stealer_tab

    u149:Create('UIListLayout', {
        Parent = _stealer_tab,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    })

    u170.StealButton = u149:Create('TextButton', {
        Parent = _stealer_tab,
        Size = UDim2.new(0.9, 0, 0, 50),
        BackgroundColor3 = Color3.fromRGB(200, 50, 50),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 18,
    })

    u149:RegisterTranslatable(u170.StealButton, 'steal_button')

    u170.StealerStatusLabel = u149:Create('TextLabel', {
        Parent = _stealer_tab,
        Size = UDim2.new(0.9, 0, 0.5, 0),
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        TextColor3 = Color3.fromRGB(200, 200, 200),
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        BackgroundTransparency = 1,
    })

    u149:RegisterTranslatable(u170.StealerStatusLabel, 'stealer_status_idle')

    local _options_tab = frames.options_tab

    u149:Create('UIListLayout', {
        Parent = _options_tab,
        Padding = UDim.new(0, 2),
    })
    u149:RegisterTranslatable(u149:Create('TextLabel', {
        Parent = _options_tab,
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Font = Enum.Font.SourceSans,
        TextColor3 = Color3.fromRGB(200, 200, 200),
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
    }), 'language_setting')

    u170.LangDropdown = u149:Create('TextButton', {
        Parent = _options_tab,
        Size = UDim2.new(1, 0, 0, 25),
        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        Font = Enum.Font.SourceSansSemibold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
        Text = p147.State.currentLanguage,
    })

    local _ScrollingFrame = u149:Create('ScrollingFrame', {
        Parent = u170.ScreenGui,
        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 10,
        ClipsDescendants = true,
        ScrollBarThickness = 4,
    })

    u149:Create('UIListLayout', {
        Parent = _ScrollingFrame,
        Padding = UDim.new(0, 2),
    })
    u149:Create('UICorner', {
        Parent = _ScrollingFrame,
        CornerRadius = UDim.new(0, 4),
    })

    u170.ClickOff = u149:Create('TextButton', {
        Parent = u170.ScreenGui,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = 9,
        Visible = false,
        Text = '',
    })

    table.insert(p147.Connections, u170.ClickOff.MouseButton1Click:Connect(function()
        _ScrollingFrame.Visible = false
        u170.FileListFrame.Visible = false
        u170.ClickOff.Visible = false
    end))
    table.insert(p147.Connections, u170.LangDropdown.MouseButton1Click:Connect(function()
        local v181 = not _ScrollingFrame.Visible

        _ScrollingFrame.Visible = v181
        u170.ClickOff.Visible = v181

        if v181 then
            _ScrollingFrame.Size = UDim2.new(0, u170.LangDropdown.AbsoluteSize.X, 0, math.min(#u10 * 27, 200))
            _ScrollingFrame.Position = UDim2.new(0, u170.LangDropdown.AbsolutePosition.X, 0, u170.LangDropdown.AbsolutePosition.Y + u170.LangDropdown.AbsoluteSize.Y)
        end
    end))

    local v182, v183, v184 = ipairs(u10)
    local u185 = _ScrollingFrame

    while true do
        local u186

        v184, u186 = v182(v183, v184)

        if v184 == nil then
            break
        end

        local _TextButton4 = u149:Create('TextButton', {
            Parent = u185,
            Size = UDim2.new(1, -4, 0, 25),
            BackgroundColor3 = Color3.fromRGB(50, 50, 50),
            Text = u186,
            Font = Enum.Font.SourceSans,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(255, 255, 255),
        })

        table.insert(p147.Connections, _TextButton4.MouseButton1Click:Connect(function()
            p147.State.currentLanguage = u186
            u170.LangDropdown.Text = u186

            p147:UpdateAllTexts()

            u185.Visible = false
            u170.ClickOff.Visible = false
        end))
    end

    u149:CreateSlider(_options_tab, 'build_delay_setting', 0, 0.5, p147.Settings.BuildDelay, false, function(p188)
        p147.Settings.BuildDelay = p188
    end)
    u149:CreateSlider(_options_tab, 'rotation_setting', -180, 180, p147.Settings.BuildRotation, true, function(p189)
        p147.Settings.BuildRotation = p189
    end)
    u149:CreateSlider(_options_tab, 'offset_z_setting', -100, 100, p147.Settings.BuildOffset.Z, true, function(p190)
        p147.Settings.BuildOffset = Vector3.new(p147.Settings.BuildOffset.X, p147.Settings.BuildOffset.Y, p190)
    end)

    local _info_tab = frames.info_tab

    u149:Create('UIListLayout', {
        Parent = _info_tab,
        Padding = UDim.new(0, 5),
    })

    local function v194(p192)
        local _Frame13 = u149:Create('Frame', {
            Parent = _info_tab,
            Size = UDim2.new(1, 0, 0, 20),
            BackgroundTransparency = 1,
        })

        u149:RegisterTranslatable(u149:Create('TextLabel', {
            Parent = _Frame13,
            Size = UDim2.fromScale(0.5, 1),
            BackgroundTransparency = 1,
            Font = Enum.Font.SourceSans,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(200, 200, 200),
            TextXAlignment = Enum.TextXAlignment.Left,
        }), p192)

        return u149:Create('TextLabel', {
            Parent = _Frame13,
            Size = UDim2.new(0.5, -5, 1, 0),
            Position = UDim2.fromScale(0.5, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.SourceSansBold,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Right,
            Text = p147:GetText('not_available'),
        })
    end

    local _model_name_label = v194('model_name_label')
    local _part_count_label = v194('part_count_label')

    u170.ScriptCount = v194('script_count_label')
    u170.PartCount = _part_count_label
    u170.ModelName = _model_name_label

    local _TextButton5 = u149:Create('TextButton', {
        Parent = u170.ScreenGui,
        Size = UDim2.new(0, 50, 0, 25),
        Position = UDim2.new(1, -60, 1, -35),
        BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u149:RegisterTranslatable(_TextButton5, 'gui_toggle_label')
    table.insert(p147.Connections, _TextButton5.MouseButton1Click:Connect(function()
        p147.State.guiVisible = not p147.State.guiVisible
        u170.MainFrame.Visible = p147.State.guiVisible
    end))
    p147:UpdateAllTexts()
    p147:UpdateGUIState()
end
function u8.UpdateGUIState(p198)
    local _GUI2 = p198.GUI
    local _State3 = p198.State
    local v201 = _State3.currentSourceModel ~= nil
    local _isBuilding = _State3.isBuilding

    local function v207(p203, p204, p205, p206)
        if p203 then
            p203.Selectable = p204
            p203.BackgroundColor3 = p204 and p205 and p205 or p206
        end
    end

    v207(_GUI2.LoadIdButton, not _isBuilding, Color3.fromRGB(0, 120, 255), Color3.fromRGB(80, 80, 80))

    local _LoadFileButton = _GUI2.LoadFileButton
    local v209

    if _isBuilding then
        v209 = false
    else
        v209 = listfiles
    end

    v207(_LoadFileButton, v209, Color3.fromRGB(20, 140, 20), Color3.fromRGB(80, 80, 80))

    local _BuildButton = _GUI2.BuildButton

    if v201 then
        v201 = not _isBuilding
    end

    v207(_BuildButton, v201, Color3.fromRGB(0, 180, 100), Color3.fromRGB(80, 80, 80))
    v207(_GUI2.PauseButton, _isBuilding, _State3.isPaused and Color3.fromRGB(0, 180, 100) or Color3.fromRGB(255, 165, 0), Color3.fromRGB(80, 80, 80))

    p198.GUIElementsToTranslate[_GUI2.PauseButton].key = _State3.isPaused and 'resume_button' or 'pause_button'

    v207(_GUI2.StopButton, _isBuilding, Color3.fromRGB(230, 60, 60), Color3.fromRGB(80, 80, 80))
    v207(_GUI2.DestroyButton, not _isBuilding and #_State3.builtParts > 0 and true or false, Color3.fromRGB(180, 40, 180), Color3.fromRGB(80, 80, 80))

    _GUI2.LangDropdown.Selectable = not _isBuilding
    _GUI2.LangDropdown.BackgroundColor3 = not _isBuilding and Color3.fromRGB(40, 40, 40) or Color3.fromRGB(80, 80, 80)

    local v211, v212, v213 = pairs(_GUI2.Tabs)

    while true do
        local v214

        v213, v214 = v211(v212, v213)

        if v213 == nil then
            break
        end

        v214.Selectable = not _isBuilding
        v214.TextColor3 = not _isBuilding and Color3.fromRGB(200, 200, 200) or Color3.fromRGB(100, 100, 100)
    end

    p198:UpdateAllTexts()
end
function u8.UpdateInfoTab(p215)
    local _currentSourceModel = p215.State.currentSourceModel
    local _GUI3 = p215.GUI

    if _currentSourceModel then
        local v218, v219, v220 = ipairs(_currentSourceModel:GetDescendants())
        local v221 = 0
        local v222 = 0

        while true do
            local v223

            v220, v223 = v218(v219, v220)

            if v220 == nil then
                break
            end
            if v223:IsA('BasePart') then
                v222 = v222 + 1
            elseif v223:IsA('Script') or v223:IsA('LocalScript') then
                v221 = v221 + 1
            end
        end

        _GUI3.ModelName.Text = _currentSourceModel.Name:sub(1, 25)
        _GUI3.PartCount.Text = tostring(v222)
        _GUI3.ScriptCount.Text = tostring(v221)
    else
        local _ModelName = _GUI3.ModelName
        local _PartCount = _GUI3.PartCount
        local _ScriptCount = _GUI3.ScriptCount
        local _not_available = p215:GetText('not_available')
        local _not_available2 = p215:GetText('not_available')

        _ScriptCount.Text = p215:GetText('not_available')
        _PartCount.Text = _not_available2
        _ModelName.Text = _not_available
    end
end
function u8.UpdateAllTexts(p229)
    local v230, v231, v232 = pairs(p229.GUIElementsToTranslate)

    while true do
        local v233

        v232, v233 = v230(v231, v232)

        if v232 == nil then
            break
        end

        local v234 = p229:GetText(v233.key)

        if v233.isPlaceholder then
            v232.PlaceholderText = v234
        else
            v232.Text = v234
        end
    end
end
function u8.ConnectEvents(p235)
    local _GUI4 = p235.GUI

    table.insert(p235.Connections, _GUI4.LoadIdButton.MouseButton1Click:Connect(function()
        p235:LoadAsset(_GUI4.AssetIdBox.Text)
    end))
    table.insert(p235.Connections, _GUI4.LoadFileButton.MouseButton1Click:Connect(function()
        p235:LoadFromFile(_GUI4.AssetIdBox.Text)
    end))
    table.insert(p235.Connections, _GUI4.StealButton.MouseButton1Click:Connect(function()
        task.spawn(function()
            p235:StealBuild()
        end)
    end))
    table.insert(p235.Connections, _GUI4.ListFilesButton.MouseButton1Click:Connect(function()
        local _FileListFrame = _GUI4.FileListFrame
        local _ClickOff = _GUI4.ClickOff
        local v239 = not _FileListFrame.Visible

        _FileListFrame.Visible = v239
        _ClickOff.Visible = v239

        if v239 then
            local v240, v241, v242 = ipairs(_FileListFrame:GetChildren())

            while true do
                local v243

                v242, v243 = v240(v241, v242)

                if v242 == nil then
                    break
                end
                if not v243:IsA('UILayout') then
                    v243:Destroy()
                end
            end

            local _AbsolutePosition = _GUI4.AssetIdBox.AbsolutePosition
            local _AbsoluteSize = _GUI4.AssetIdBox.AbsoluteSize

            _FileListFrame.Size = UDim2.new(0, _AbsoluteSize.X, 0, 150)
            _FileListFrame.Position = UDim2.new(0, _AbsolutePosition.X, 0, _AbsolutePosition.Y + _AbsoluteSize.Y + 2)

            local v246, v247 = pcall(listfiles, '')
            local v248 = {}

            if v246 and type(v247) == 'table' then
                local v249, v250, v251 = ipairs(v247)

                while true do
                    local v252

                    v251, v252 = v249(v250, v251)

                    if v251 == nil then
                        break
                    end
                    if v252:match('%.txt$') then
                        table.insert(v248, v252)
                    end
                end
            else
                warn('[RobloxCore] listfiles() Error:', tostring(v247))
            end
            if #v248 <= 0 then
                local v253 = u146
                local _Create = v253.Create
                local v255 = {
                    Parent = _FileListFrame,
                    Size = UDim2.new(1, -4, 0, 25),
                    BackgroundTransparency = 1,
                    TextColor3 = Color3.fromRGB(200, 200, 200),
                    Text = p235:GetText('status_no_files_found'),
                    TextSize = 12,
                }

                _Create(v253, 'TextLabel', v255)
            else
                local v256, v257, v258 = ipairs(v248)

                while true do
                    local u259

                    v258, u259 = v256(v257, v258)

                    if v258 == nil then
                        break
                    end

                    local _TextButton6 = u146:Create('TextButton', {
                        Parent = _FileListFrame,
                        Size = UDim2.new(1, -4, 0, 25),
                        BackgroundColor3 = Color3.fromRGB(50, 50, 50),
                        Text = u259,
                        Font = Enum.Font.SourceSans,
                        TextSize = 12,
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                    })

                    table.insert(p235.Connections, _TextButton6.MouseButton1Click:Connect(function()
                        _GUI4.AssetIdBox.Text = u259:gsub('%.txt$', ''):gsub('%.json$', '')
                        _FileListFrame.Visible = false
                        _ClickOff.Visible = false
                    end))
                end
            end
        end
    end))
    table.insert(p235.Connections, _GUI4.BuildButton.MouseButton1Click:Connect(function()
        task.spawn(function()
            p235:BuildModel()
        end)
    end))
    table.insert(p235.Connections, _GUI4.DestroyButton.MouseButton1Click:Connect(function()
        p235:DestroyLastBuild()
    end))
    table.insert(p235.Connections, _GUI4.PauseButton.MouseButton1Click:Connect(function()
        if p235.State.isBuilding then
            p235.State.isPaused = not p235.State.isPaused

            p235:UpdateGUIState()
        end
    end))
    table.insert(p235.Connections, _GUI4.StopButton.MouseButton1Click:Connect(function()
        if p235.State.isBuilding then
            p235.State.stopRequested = true
        end
    end))
    table.insert(p235.Connections, _UserInputService.InputBegan:Connect(function(p261, p262)
        if not p262 then
            if p261.KeyCode == Enum.KeyCode.RightControl then
                p235.State.guiVisible = not p235.State.guiVisible
                _GUI4.MainFrame.Visible = p235.State.guiVisible
            end
        end
    end))
end
function u8.Destroy(p263)
    if p263.State.currentSourceModel then
        p263.State.currentSourceModel:Destroy()
    end
    if p263.GUI and p263.GUI.ScreenGui then
        p263.GUI.ScreenGui:Destroy()
    end

    local v264, v265, v266 = ipairs(p263.Connections)

    while true do
        local v267

        v266, v267 = v264(v265, v266)

        if v266 == nil then
            break
        end

        v267:Disconnect()
    end

    table.clear(p263.Connections)
    table.clear(p263.GUIElementsToTranslate)

    getgenv().RobloxCore = nil
end

local v268 = u8

u8.CreateGUI(v268)

local v269 = u8

u8.ConnectEvents(v269)
