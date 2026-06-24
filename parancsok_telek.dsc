# --- Parancs: CLAIM ---
parancs_claim:
    type: command
    name: lefoglal
    description: Ezzel a paranccsal tudsz lefoglalni egy területed magad körül.
    usage: /lefoglal
    script:
    - execute as_op 'claim'



# --- Parancs: CLAIMLIST ---
parancs_claimlist:
    type: command
    name: lefoglallimit
    description: Ezzel a paranccsal tudod megnézni, hogy hány blokkot foglalhatsz még le.
    usage: /lefoglallimit
    script:
    - execute as_op 'claimlist'



# --- Parancs: ABANDONCLAIM ---
parancs_abandonclaims:
    type: command
    name: elhagy
    description: Ezzel a paranccsal elhagyod azt a területed, amiben állsz.
    usage: /elhagy
    script:
    - execute as_op abandonclaim



# --- Parancs: ABANDONALLCLAIMS ---
parancs_abandonallclaims:
    type: command
    name: mindentelhagy
    description: Ezzel a paranccsal az összes lefoglalt területed kitörlöd.
    usage: /mindentelhagy
    script:
    - execute as_op 'abandonallclaims confirm'



# --- Parancs: MEGBIZ ---
parancs_megbiz:
    type: command
    name: megbiz
    description: Ezzel a paranccsal tudsz hozzáadni a területedhez egy másik személyt.
    usage: /megbiz
    script:
    - execute as_op 'trust <context.raw_args>'



# --- Parancs: NEMMEGBIZ ---
parancs_nemmegbiz:
    type: command
    name: nemmegbiz
    description: Ezzel a paranccsal tudod eltávolítani a területedhez hozzáadott embereket.
    usage: /nemmegbiz
    script:
    - execute as_op 'untrust <context.raw_args>'



# --- Parancs: MEGBIZLISTA ---
parancs_megbizlista:
    type: command
    name: megbizlista
    description: Ezzel a paranccsal tudod kilistázni a játékosokat, akik tudnak a területeden építeni.
    usage: /megbizlista
    script:
    - execute as_op 'trustlist'