// Every text has a key. The code and the room only use keys, tr() returns the text in the
// selected language. A new text needs the same key in both tables.
// Settings rows use "opt_<setting>" for their name and "desc_<setting>" for their description.

// The Language row pages through these in this order
global.lang_list = ["hu", "en"];

global.lang_names = {
    hu: "Magyar",
    en: "English"
};

global.lang_table = {
    hu: {
        title: "Beállítások",
        subtitle: "Mielőtt átveszed a határállomást, állítsd be a játékot!",
        tab_video: "Videó",
        tab_audio: "Hang",
        tab_language: "Nyelv",
        tab_access: "Színlátás",

        opt_fullscreen: "Teljes képernyő",
        opt_resolution: "Felbontás",
        opt_vsync: "VSync",
        opt_brightness: "Fényerő",
        opt_vol_master: "Fő hangerő",
        opt_vol_music: "Zene",
        opt_vol_sfx: "Effektek",
        opt_language: "Nyelv",
        opt_cb_type: "Színtévesztés",
        opt_cb_severity: "Erősség",
        opt_cb_correct: "Színkorrekció",
        opt_cb_simulate: "Szimuláció",

        desc_fullscreen: "A játék kitölti az egész képernyőt, vagy ablakban fut.",
        desc_resolution: "Az ablak mérete. Teljes képernyőn a monitor saját felbontását használja.",
        desc_vsync: "A képfrissítést a monitorhoz igazítja, így nem szakad a kép.",
        desc_brightness: "Állítsd úgy, hogy a bal oldali jel épp csak látsszon.",
        desc_vol_master: "Az összes hang hangereje.",
        desc_vol_music: "A háttérzene hangereje.",
        desc_vol_sfx: "Pecsételés, ajtócsapódás, papírzörgés és minden más effekt.",
        desc_language: "A játék szövegeinek nyelve.",
        desc_cb_type: "Válaszd ki, milyen színtévesztésed van. A korrekció ehhez igazodik.",
        desc_cb_severity: "Mennyire erős a színtévesztés. 10 = teljes színvakság.",
        desc_cb_correct: "A nehezen megkülönböztethető színeket jobban elkülönülő árnyalatok felé tolja.",
        desc_cb_simulate: "Megmutatja, hogyan lát egy színtévesztő játékos. Korrekcióval együtt azt is látod, mennyit segít.",

        val_on: "Be",
        val_off: "Ki",
        cb_none: "Nincs",
        cb_protan: "Protanópia",
        cb_deutan: "Deuteranópia",
        cb_tritan: "Tritanópia",

        btn_default: "Alapértelmezett",
        btn_continue: "Tovább",
        hint: "Fel/Le: választás    Bal/Jobb: módosítás    Q/E: fülek    Enter: tovább",

        lang_sample: "Üdv a határon!",
        col_white: "FEHÉR",
        col_purple: "LILA",
        col_orange: "NARANCS",
        col_blue: "KÉK",
        col_black: "FEKETE",
        col_red: "PIROS",
        col_yellow: "SÁRGA",
        col_green: "ZÖLD",
        stamp_ok: "ENGEDÉLYEZVE",
        stamp_no: "ELUTASÍTVA",
		
		opt_dyslexic_font: "Diszlexiás betűtípus",
		desc_dyslexic_font: "Könnyebben olvasható betűtípusra váltja a játék szövegeit.",

        // GameRoom: the notebook on the left
        notebook_title: "JEGYZETFÜZET",
        notebook_rules: "Szabályok:",
        rule_photo: "- A fotónak egyeznie kell",
        rule_stamp: "- A pecsét mindig kerek",
        rule_story: "- A történetnek stimmelnie kell",
        notebook_notes: "Kulturális jegyzetek:",
    },

    en: {
        title: "Settings",
        subtitle: "Set up the game before you take over the checkpoint!",
        tab_video: "Video",
        tab_audio: "Audio",
        tab_language: "Language",
        tab_access: "Colour",

        opt_fullscreen: "Fullscreen",
        opt_resolution: "Resolution",
        opt_vsync: "VSync",
        opt_brightness: "Brightness",
        opt_vol_master: "Master volume",
        opt_vol_music: "Music",
        opt_vol_sfx: "Effects",
        opt_language: "Language",
        opt_cb_type: "Deficiency type",
        opt_cb_severity: "Severity",
        opt_cb_correct: "Correct deficiency",
        opt_cb_simulate: "Simulate",

        desc_fullscreen: "The game fills the whole screen, or runs in a window.",
        desc_resolution: "Window size. In fullscreen the monitor's own resolution is used.",
        desc_vsync: "Syncs frames to your monitor to stop screen tearing.",
        desc_brightness: "Adjust until the left symbol is barely visible.",
        desc_vol_master: "Volume of every sound.",
        desc_vol_music: "Background music volume.",
        desc_vol_sfx: "Stamps, slamming doors, rustling papers and every other effect.",
        desc_language: "Language of the game's text.",
        desc_cb_type: "Pick the type of colour blindness you have. The correction adapts to it.",
        desc_cb_severity: "How strong the deficiency is. 10 = full colour blindness.",
        desc_cb_correct: "Shifts colours that are hard to tell apart towards shades that stand out.",
        desc_cb_simulate: "Shows how a colour-blind player sees the game. With correction on, you see how much it helps.",

        val_on: "On",
        val_off: "Off",
        cb_none: "None",
        cb_protan: "Protanopia",
        cb_deutan: "Deuteranopia",
        cb_tritan: "Tritanopia",

        btn_default: "Defaults",
        btn_continue: "Continue",
        hint: "Up/Down: select    Left/Right: change    Q/E: tabs    Enter: continue",

        lang_sample: "Welcome to the border!",
        col_white: "WHITE",
        col_purple: "PURPLE",
        col_orange: "ORANGE",
        col_blue: "BLUE",
        col_black: "BLACK",
        col_red: "RED",
        col_yellow: "YELLOW",
        col_green: "GREEN",
        stamp_ok: "APPROVED",
        stamp_no: "DENIED",
		
		opt_dyslexic_font: "Dyslexic font",
		desc_dyslexic_font: "Makes it easier to read for dyslexic persons.",

        // GameRoom: the notebook on the left
        notebook_title: "NOTEBOOK",
        notebook_rules: "Rules:",
        rule_photo: "- Photo must match",
        rule_stamp: "- Stamps are always round",
        rule_story: "- Story must make sense",
        notebook_notes: "Culture notes:",
    }
};

// Falls back to English if the key is missing, and to the key itself if it's missing there too,
// so an untranslated text shows up on screen as its key
function tr(_key) {
    // before settings_load() has run there is no language setting yet
    var _lang = is_struct(global.settings) ? global.settings.language : "hu";
    var _table = global.lang_table[$ _lang];

    var _text = is_struct(_table) ? _table[$ _key] : undefined;
    if (is_undefined(_text)) {
        _text = global.lang_table.en[$ _key];
    }
    if (is_undefined(_text)) {
        _text = _key;
    }
    return _text;
}
