# --- Parancs: HASRAFEKVES ---
parancs_crawl:
    type: command
    name: hasrafekszik
    description: Ezzel a paranccsal tudsz hasrafeküdni.
    usage: /hasrafekszik
    script:
    - execute as_op 'bellyflop'



# --- Parancs: FEKVES ---
parancs_lay:
    type: command
    name: fekves
    description: Ezzel a paranccsal tudsz hátrafeküdni.
    usage: /fekves
    script:
    - execute as_op 'lay'



# --- Parancs: LEUL ---
parancs_leul:
    type: command
    name: leul
    description: Ezzel a paranccsal tudsz leülni.
    usage: /leul
    script:
    - execute as_op 'sit'



# --- Parancs: VERHOLD ---
parancs_verhold:
    type: command
    name: verhold
    description: Kiírja, hogy hány nap van hátra a vérholdig.
    usage: /verhold
    script:
    - execute as_op 'bloodmoon show'



