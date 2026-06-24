# --- Parancs: AFK ---
parancs_afk:
    type: command
    name: afk
    description: Elteleportál a helyre, ahol tudsz afkolni és még jutalom is jár érte.
    usage: /afk
    script:
    - execute as_op 'warp afk'
	- narrate '§4§lEldobtalak az §f§lAFK §4§lhelyre, ahol még pénzt is kapsz, ha itt afkolsz.'
	- narrate '§4§lHa vissza szeretnél jutni, akkor azt a §f§l/vissza §4§lparanccsal tudod megtenni.'



# --- Parancs: BACK ---
parancs_back:
    type: command
    name: vissza
    description: Visszavisz az előző helyre, ahonnan teleportálál.
    usage: /vissza
    script:
    - execute as_op 'back'



# --- Parancs: HOME ---
parancs_haza:
    type: command
    name: haza
    description: Hazateleportál, ha több otthonod van, akkor írd utána, hogy melyikre teleportáljon.
    usage: /haza
    script:
    - execute as_op 'home <context.raw_args>'



# --- Parancs: SETHAZA ---
parancs_sethaza:
    type: command
    name: sethaza
    description: Beállítja az otthonod.
    usage: /sethaza
    script:
    - execute as_op 'sethome <context.raw_args>'



# --- Parancs: DELHAZA ---
parancs_delhaza:
    type: command
    name: delhaza
    description: Kitörli az otthonod.
    usage: /delhaza
    script:
    - execute as_op 'delhome <context.raw_args>'



# --- Parancs: parancs_parancsok.dsc ---
parancs_parancsok:
    type: command
    name: parancsok
    description: Parancsok listázása.
    usage: /parancsok
    script:
    - narrate '§4§lParancsok:'
    - narrate '§l- §4§l/afk§f§l - Eldob az AFK helyre (pénzt kapsz, ha ott afkolsz).'
    - narrate '§l- §4§l/discord§f§l - Discord link.'
    - narrate '§l- §4§l/elhagy§f§l - Kitörlöd a területed, amiben állsz.'
    - narrate '§l- §4§l/fekves§f§l - Hátrafekszel.'
    - narrate '§l- §4§l/fontos§f§l - Kezdőknek jól jön.'
    - narrate '§l- §4§l/hasrafekszik§f§l - Hasrafekszel.'
    - narrate '§l- §4§l/haza§f§l - Hazateleportálsz.'
    - narrate '§l- §4§l/kit§f§l - Kilistázod az elérhető kiteket. Ezzel a paranccsal tudod kivenni a kitet is.'
    - narrate '§l- §4§l/lefoglal§f§l - Ezzel a paranccsal tudsz lefoglalni területet.'
    - narrate '§l- §4§l/lefoglallimit§f§l - Ezzel a paranccsal tudod megnézni, hogy mennyi blokkot foglalhatsz még le.'
    - narrate '§l- §4§l/leul§f§l - Leülsz. c:'
    - narrate '§l- §4§l/link§f§l - Ezzel a paranccsal tudod összekötni a Minecraft fiókod és a Discord fiókod.'
    - narrate '§l- §4§l/login§f§l - Bejelentkezési parancs.'
    - narrate '§l- §4§l/logout§f§l - Kijelentkezési parancs.'
    - narrate '§l- §4§l/megbiz§f§l - Ezzel a paranccsal tudsz hozzáadni a terüledethez személyt, aki utána tud építeni a területeden.'
    - narrate '§l- §4§l/megbizlista§f§l -  Kilistázza, hogy kik azok, akik építhetnek/rombolhatnak a területeden.'
    - narrate '§l- §4§l/mindentelhagy§f§l - Minden területed kitörlöd.'
    - narrate '§l- §4§l/napi§f§l - Beszeded a napi betevőt.'
    - narrate '§l- §4§l/nemmegbiz§f§l - Ezzel a paranccsal tudsz eltávolítani személyt a területedről, így nem tud már építeni/rombolni.'
    - narrate '§l- §4§l/pay§f§l - Így tudsz utalni a másik játékosnak.'
    - narrate '§l- §4§l/penz§f§l - Így tudod megnézni, hogy mennyi pénzed van. Ha a játékos nevét utánaírod, akkor meg tudod nézni, hogy annak az adott játékosnak mennyi pénze van.'
    - narrate '§l- §4§l/parancsok§f§l - Parancsok listája.'
    - narrate '§l- §4§l/register§f§l - Regisztrációs parancs.'
    - narrate '§l- §4§l/rtp§f§l - Véletlenszerűen elteleportál egy helyre a körzetben.'
    - narrate '§l- §4§l/sethaza§f§l - Beállítod az otthonod.'
    - narrate '§l- §4§l/sirok§f§l - Kilistázza a sírjaid.'
    - narrate '§l- §4§l/spawn§f§l - Elvisz a spawnpointra.'
    - narrate '§l- §4§l/staffok§f§l - Kilistázza, hogy kik az adminok a szerveren.'
    - narrate '§l- §4§l/szabalyzat§f§l - Így tudod megnézni a szabályzatot.'
    - narrate '§l- §4§l/tpa§f§l - TPA parancs.'
    - narrate '§l- §4§l/tpacancel§f§l - TPA parancs visszavonása.'
    - narrate '§l- §4§l/tpaccept§f§l - TPA elfogadása.'
    - narrate '§l- §4§l/tpahere§f§l - TPA kérés magadhoz (tehát hozzád teleportál a másik játékos).'
    - narrate '§l- §4§l/tpdeny§f§l - TPA visszautasítása.'
    - narrate '§l- §4§l/unlink§f§l - Discord és Minecraft fiók szétkapcsolása.'
    - narrate '§l- §4§l/verhold§f§l - Kiírja, hogy hány nap van hátra a vérholdig.'
    - narrate '§l- §4§l/vissza§f§l - Visszaugrás.'
    - narrate '§l- §4§l/warp§f§l - Warpok listázása/használata.'



# --- Parancs: NAPI ---
parancs_napi:
   type: command
   name: napi
   description: Napi bevetvő beszedése.
   usage: /napi
   script:
    - if <player.has_flag[per_napi_cooldown_v4]>:
      - narrate '<&4><&l>Még nem tudod újra beszedni a napit!'
      - stop
    - else:
      - flag player per_napi_cooldown_v4 expire:23h
      - money give quantity:100000
      - narrate '<&f><&l>Beszedted a napi <&4><&l>100 000 <&f><&l>dollárt!'



# --- Parancs: PENZ ---
parancs_penz:
    type: command
    name: penz
    description: Kiírja, hogy mennyi pénzed van.
    usage: /penz
    script:
    - execute as_op 'money <context.raw_args>'



# --- Parancs: SIROK ---
parancs_sirok:
    type: command
    name: sirok
    description: Kilistázza a sírjaid.
    usage: /sirok
    script:
    - execute as_op 'deaths'



# --- Parancs: SPLEEF ---
parancs_spleefv:
    type: command
    name: spleefv
    description: Spleef arénába lépsz.
    permission: spleef_join_perm
    usage: /spleefv
    script:
    - execute as_op 'spleef join Spleef'



# --- Parancs: FONTOS ---
parancs_fontos:
    type: command
    name: fontos
    description: Kezdőnek segítség.
    usage: /fontos
    script:
    - give book_fontos



# --- Parancs: book_fontos.dsc ---
book_fontos:

    type: book

    # The 'custom name' can be anything you wish.
    # | All book scripts MUST have this key!
    title: SMP kézikönyv

    # The 'custom name' can be anything you wish.
    # | All book scripts MUST have this key!
    author: SMP

    # Defaults to true. Set to false to spawn a 'book and quill' instead of a 'written book'.
    # | Some book scripts might have this key!
    signed: true

    # Each -line in the text section represents an entire page.
    # To create a newline, use the tag <n>. To create a paragraph, use <p>.
    # | All book scripts MUST have this key!
    text:
    - <bold>Kezdő tipppek:<n><n>- <black>A kezdőnél (<dark_red>/spawn<black>) találsz egy Nether portált és egy portált az Amethyst világba (oda a <dark_red>/warp AmethystSpawn <black>paranccsal is el tudsz jutni). Amethyst világban több a szén és a gyémánt. Az a világ és az alap világ
    - is különböző világgenerálási módszereket használ, tehát ott máshogy néznek ki a tájak, mint az alap világban.<n><n>- A <dark_red>/rtp <black>paranccsal tudsz eltereportálni egy véletlenszerű helyre, ha nem a spawnról szeretnél elindulni.
    - - A szerverre való fellépéskor megkérdezi a szerver, hogy letöltöd-e a szerver <dark_red>resource packját<black>. Érdemes letölteni, így lesz a lehető legjobb az élményed a szerveren.<n><n>- A <dark_red>/kit foglalo <black>paranccsal tudsz lekérni eszközöket
    - a területlevédéshez.<n><n>- A <dark_red>/warp Piac <black>paranccsal tudsz eljutni a Piacra, ahol tudsz eladni és venni tárgyakat.<n><n>- A <dark_red>/warp NapiKuldetesek <black>paranccsal tudsz felvenni küldetéseket minden nap, hogy pénzt szerezz.
    - - Ha szeretnél pénzt gyűjteni miközben afkolsz, akkor írd be, hogy <dark_red>/afk<black>, ami egy olyan területre repít, ahol 30 másodpercenként kapsz pénzt.<n><n>- Bármilyen tárgyad meg tudod javítani a Kovácsnál, akihez a <dark_red>/warp Kovacs
    - paranccsal tudsz eljutni.<n><n>- A szerveren vannak egyedi receptek, amiket a <dark_red>/warp Receptek <black>paranccsal tudsz megnézni!<n><n>- A <dark_red>/napi <black>paranccsal tudsz minden nap<n>50 000 dollárhoz jutni.
    - <bold>Karakter-<n>fejlesztés:<n><n><black> A Piacnál (/warp piac) van egy Varázsló, akinél tudsz venni életerőt és tudsz Prestige-elni is. A fejlődés menete úgy zajlik, hogy el kell érned a 60 életerőt, azaz 30 szívednek kell lennie, majd ez után tudsz
    - Prestige-elni egyet, ami levisz újra 20 életerőre, azaz 10 szívre, de cserébe kapsz az alap statisztikáidhoz plusszokat, a neved után pedig kiírja, hogy hanyas Prestige-ben vagy. 100 a max Prestige egyelőre. Ha eléred a 100-as szintet, akkor már armort sem kell
    - viselned, mert olyan, mintha teljes szettben lennél (persze enchantok nélkül), de ha még is úgy döntesz, hogy viselsz armort, akkor még kevesebb sebzést tudsz kapni.<n><n><dark_red><bold>Jó szórakozást!