# --- Parancs: Banyasz ---
banyasz_npc_click_command:
    type: assignment
    debug: false
    actions:
        on assignment:
        - trigger name:click state:true
        on click:
        - execute as_op 'shop Ores'



# --- Parancs: Bela ---
bela_npc_click_command:
    type: assignment
    debug: false
    actions:
        on assignment:
        - trigger name:click state:true
        on click:
        - execute as_op 'shop Miscellaneous'



# --- Parancs: Erdesz ---
erdesz_npc_click_command:
    type: assignment
    debug: false
    actions:
        on assignment:
        - trigger name:click state:true
        on click:
        - execute as_op 'shop Erdesz'



# --- Parancs: Hentes ---
hentes_npc_click_command:
    type: assignment
    debug: false
    actions:
        on assignment:
        - trigger name:click state:true
        on click:
        - execute as_op 'shop Food'



# --- Parancs: Kertesz ---
kertesz_npc_click_command:
    type: assignment
    debug: false
    actions:
        on assignment:
        - trigger name:click state:true
        on click:
        - execute as_op 'shop Farming'



# --- Parancs: Spawner NPC ---
spawner_npc_click_command:
    type: assignment
    debug: false
    actions:
        on assignment:
        - trigger name:click state:true
        on click:
        - execute as_op 'shop Spawners'



# --- Parancs: Varazslo ---
wizard_npc_click_command:
    type: assignment
    debug: false
    actions:
        on assignment:
        - trigger name:click state:true
        on click:
        - inventory open d:wizard_prestige_gui