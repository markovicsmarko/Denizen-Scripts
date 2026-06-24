# --- System: armor ---
prest_armor_save:
    type: command
    name: prest_armor_save
    permission: prest_armor
    usage: /prest_armor_save
    description: prest_armor_save
    debug: false
    script:
        - flag <player> armor:<player.equipment>
        - repeat 41 from:37:
            - inventory set o:air slot:<[value]>

prest_armor_load:
    type: command
    name: prest_armor_load
    permission: prest_armor
    usage: /prest_armor_load
    description: prest_armor_load
    debug: false
    script:
        - if <player.equipment_map.any>:
            - stop
        - repeat 4:
            - inventory set o:<player.flag[armor].get[<[value]>]> slot:<[value].add[36]>



# --- System: attribute - armor ---
prest_attribute_armor:
   type: command
   name: prest_attribute_armor
   description: prest_attribute_armor
   usage: /prest_attribute_armor
   permission: prestige.prest_attribute_armor
   script:
      - define ATTRIBUTE_GENERIC_ARMOR_ERTEK <player.attribute_value[GENERIC_ARMOR]>
      - if <[ATTRIBUTE_GENERIC_ARMOR_ERTEK]> == 30:
         - narrate "§4§lAlap páncélod nem növelhető tovább."
         - stop
      - else:
         - define ATTRIBUTE_GENERIC_ARMOR_ERTEK:+:0.3
         - adjust <player> attribute_base_values:[GENERIC_ARMOR=<[ATTRIBUTE_GENERIC_ARMOR_ERTEK]>]
         - narrate "§4§lAlap páncélod növelve ennyire: §f§l<[ATTRIBUTE_GENERIC_ARMOR_ERTEK]>"



# --- System: attribute - damage ---
prest_attribute_damage:
   type: command
   name: prest_attribute_damage
   description: prest_attribute_damage
   usage: /prest_attribute_damage
   permission: prestige.prest_attribute_damage
   script:
      - define ATTRIBUTE_GENERIC_DAMAGE_ERTEK <player.attribute_value[GENERIC_ATTACK_DAMAGE]>
      - if <[ATTRIBUTE_GENERIC_DAMAGE_ERTEK]> == 101:
         - narrate "§4§lSebzésed nem növelhető tovább."
         - stop
      - else:
         - define ATTRIBUTE_GENERIC_DAMAGE_ERTEK:+:1
         - adjust <player> attribute_base_values:[GENERIC_ATTACK_DAMAGE=<[ATTRIBUTE_GENERIC_DAMAGE_ERTEK]>]
         - narrate "§4§lSebzésed növelve ennyire: §f§l<[ATTRIBUTE_GENERIC_DAMAGE_ERTEK]>"



# --- System: attribute - fullhp ---
prest_attribute_fullhp:
   type: command
   name: prest_attribute_fullhp
   description: prest_attribute_fullhp
   usage: /prest_attribute_fullhp
   permission: prestige.prest_attribute_fullhp
   script:
      - adjust <player> attribute_base_values:[GENERIC_MAX_HEALTH=60]
      - narrate "Életerőd átállítva ennyire: <player.attribute_value[GENERIC_MAX_HEALTH]>"



# --- System: attribute - hp ---
prest_attribute_hp:
   type: command
   name: prest_attribute_hp
   description: prest_attribute_hp
   usage: /prest_attribute_hp
   permission: prestige.prest_attribute_hp
   script:
      - adjust <player> attribute_base_values:[GENERIC_MAX_HEALTH=20]
      - narrate "§4§lÉleterőd visszaállítva ennyire: §f§l<player.attribute_value[GENERIC_MAX_HEALTH]>"



# --- System: attribute - knockback ---
prest_attribute_knockback:
   type: command
   name: prest_attribute_knockback
   description: prest_attribute_knockback
   usage: /prest_attribute_knockback
   permission: prestige.prest_attribute_knockback
   script:
      - define ATTRIBUTE_GENERIC_KNOCKBACK_ERTEK <player.attribute_value[GENERIC_KNOCKBACK_RESISTANCE]>
      - if <[ATTRIBUTE_GENERIC_KNOCKBACK_ERTEK]> == 1:
         - narrate "§4§lKnockbacked nem növelhető tovább."
         - stop
      - else:
         - define ATTRIBUTE_GENERIC_KNOCKBACK_ERTEK:+:0.01
         - adjust <player> attribute_base_values:[GENERIC_KNOCKBACK_RESISTANCE=<[ATTRIBUTE_GENERIC_KNOCKBACK_ERTEK]>]
         - narrate "§4§lKnockbacked növelve ennyire: §f§l<[ATTRIBUTE_GENERIC_KNOCKBACK_ERTEK]>"



# --- System: attribute - lekeres ---
prest_attribute_lekeres:
   type: command
   name: prest_attribute_lekeres
   description: prest_attribute_lekeres
   usage: /prest_attribute_lekeres
   permission: prestige.prest_attribute_lekeres
   script:
      - narrate "§4§lAlap páncélod: §f§l<player.attribute_value[GENERIC_ARMOR]>"
      - narrate "§4§lSebzésed: §f§l<player.attribute_value[GENERIC_ATTACK_DAMAGE]>"
      - narrate "§4§lKnockbacked: §f§l<player.attribute_value[GENERIC_KNOCKBACK_RESISTANCE]>"
      - narrate "§4§lSzerencséd: §f§l<player.attribute_value[GENERIC_LUCK]>"
      - narrate "§4§lÁllóképességed: §f§l<player.attribute_value[GENERIC_ARMOR_TOUGHNESS]>"



# --- System: attribute - luck ---
prest_attribute_luck:
   type: command
   name: prest_attribute_luck
   description: prest_attribute_luck
   usage: /prest_attribute_luck
   permission: prestige.prest_attribute_luck
   script:
      - define ATTRIBUTE_GENERIC_LUCK_ERTEK <player.attribute_value[GENERIC_LUCK]>
      - if <[ATTRIBUTE_GENERIC_LUCK_ERTEK]> == 100:
         - narrate "§4§lSzerencséd nem növelhető tovább."
         - stop
      - else:
         - define ATTRIBUTE_GENERIC_LUCK_ERTEK:+:1
         - adjust <player> attribute_base_values:[GENERIC_LUCK=<[ATTRIBUTE_GENERIC_LUCK_ERTEK]>]
         - narrate "§4§lSzerencséd növelve ennyire: §f§l<[ATTRIBUTE_GENERIC_LUCK_ERTEK]>"



# --- System: attribute - toughness ---
prest_attribute_toughness:
   type: command
   name: prest_attribute_toughness
   description: prest_attribute_toughness
   usage: /prest_attribute_toughness
   permission: prestige.prest_attribute_toughness
   script:
      - define ATTRIBUTE_GENERIC_THOUGHNESS_ERTEK <player.attribute_value[GENERIC_ARMOR_TOUGHNESS]>
      - if <[ATTRIBUTE_GENERIC_THOUGHNESS_ERTEK]> == 20:
         - narrate "§4§lÁllóképességed nem növelhető tovább."
         - stop
      - else:
         - define ATTRIBUTE_GENERIC_THOUGHNESS_ERTEK:+:0.2
         - adjust <player> attribute_base_values:[GENERIC_ARMOR_TOUGHNESS=<[ATTRIBUTE_GENERIC_THOUGHNESS_ERTEK]>]
         - narrate "§4§lÁllóképességed növelve ennyire: §f§l<[ATTRIBUTE_GENERIC_THOUGHNESS_ERTEK]>"






# --- System: prestige ---
prest_prestige:
   type: command
   name: prest_prestige
   description: prest_prestige
   usage: /prest_prestige
   permission: prestige.prest_prestige
   script:
    - if <player.flag[prestige_flag]> == 100:
      - narrate '§4§lElérted a §f§lmaximális §4§lPrestige számot.'
      - stop
    - if <player.attribute_value[GENERIC_MAX_HEALTH]> == 60 && <player.money> >= 2000000:
      - execute as_op 'prest_armor_save'
      - wait 1s
      - execute as_op 'prest_attribute_armor'
      - execute as_op 'prest_attribute_damage'
      - execute as_op 'prest_attribute_knockback'
      - execute as_op 'prest_attribute_luck'
      - execute as_op 'prest_attribute_toughness'
      - execute as_op 'prest_attribute_hp'
      - money take quantity:2000000
      - execute as_server 'lp user <player.name> meta clear suffixes'
      - flag player prestige_flag:++
      - execute as_server 'lp user <player.name> meta addsuffix <player.flag[prestige_flag]> " &f[&ePrestige <player.flag[prestige_flag]>&f]"'
      - narrate '§4§lPrestige sikeresen megtörtént. §f§l<player.flag[prestige_flag]>. §4§lprestige szintre léptél!'
      - execute as_op 'prest_armor_load'
    - else:
      - narrate '§4§lNem felelsz meg minden kritériumnak. Biztos megvan §f§l60 életerőd §4§lés §f§l2 000 000 dollárod§4§l?'



# --- System: prestige_gui ---
prest_prestige_gui:
#PARANCS: /ex inventory open d:prest_prestige_gui
    type: inventory
    inventory: chest
    title: <&4><bold>Prestige menü
    gui: true
    slots:
    - [prest_prestige_gui_info_icon] [] [] [] [] [] [] [] []
    - [] [] [] [] [prest_prestige_gui_icon_prestige] [] [] [] []
    - [] [] [] [] [] [] [] [] [prest_prestige_gui_icon_exit]

prest_prestige_gui_info_icon:
    type: item
    material: diamond
    display name: <&4>Információk
    lore:
    - <&4>Ha megvan a <&f>60 <&4>életerőd és
    - <&f>20 millió <&4>dollárod, akkor
    - <&4>meg tudod növelni az alap statisztikáid,
    - <&4>viszont az életerőd újra 20 lesz.

prest_prestige_gui_icon_prestige:
    type: item
    material: enchanted_golden_apple
    display name: <&4>Prestige
    lore:
    - <&4>Biztos készen állsz?

prest_prestige_gui_icon_exit:
    type: item
    material: barrier
    display name: <&4>Kilépés

prest_prestige_gui_world:
    type: world
    events:
        after player clicks prest_prestige_gui_icon_prestige in prest_prestige_gui:
        - inventory close
        - execute as_op 'prest_prestige'
        after player clicks prest_prestige_gui_icon_exit in prest_prestige_gui:
        - inventory close



# --- System: prestige_statisztikak_player ---
prest_prestige_statisztikak_player:
   type: command
   name: statisztikak
   description: Kiírja a Prestige statisztikáidat.
   permission: prest_attribute_lekeres
   usage: /statisztikak
   script:
      - narrate "§4§lAlap páncélod: §f§l<player.attribute_value[GENERIC_ARMOR]>"
      - narrate "§4§lSebzésed: §f§l<player.attribute_value[GENERIC_ATTACK_DAMAGE]>"
      - narrate "§4§lKnockbacked: §f§l<player.attribute_value[GENERIC_KNOCKBACK_RESISTANCE]>"
      - narrate "§4§lSzerencséd: §f§l<player.attribute_value[GENERIC_LUCK]>"
      - narrate "§4§lÁllóképességed: §f§l<player.attribute_value[GENERIC_ARMOR_TOUGHNESS]>"
      - narrate "§4§lPrestiged: §f§l<player.flag[prestige_flag]>"



# --- System: reset_prestige ---
prest_reset_prestige:
   type: command
   name: prest_reset_prestige
   description: prest_reset_prestige
   usage: /prest_reset_prestige
   permission: prestige.prest_reset_prestige
   script:
      - adjust <player> attribute_base_values:[GENERIC_ARMOR=0]
      - adjust <player> attribute_base_values:[GENERIC_ATTACK_DAMAGE=1]
      - adjust <player> attribute_base_values:[GENERIC_KNOCKBACK_RESISTANCE=0]
      - adjust <player> attribute_base_values:[GENERIC_LUCK=0]
      - adjust <player> attribute_base_values:[GENERIC_ARMOR_TOUGHNESS=0]
      - flag player prestige_flag:0
      - execute as_server 'lp user <player.name> meta clear suffixes'
      - narrate "Alap páncélod: <player.attribute_value[GENERIC_ARMOR]>"
      - narrate "Sebzésed: <player.attribute_value[GENERIC_ATTACK_DAMAGE]>"
      - narrate "Knockbacked: <player.attribute_value[GENERIC_KNOCKBACK_RESISTANCE]>"
      - narrate "Szerencséd: <player.attribute_value[GENERIC_LUCK]>"
      - narrate "Állóképességed: <player.attribute_value[GENERIC_ARMOR_TOUGHNESS]>"
      - narrate "Életerőd: <player.attribute_value[GENERIC_MAX_HEALTH]>"
      - narrate "Prestige: <player.flag[prestige_flag]>"



# --- System: suffix ---
prest_suffix:
   type: command
   name: prest_suffix
   description: prest_suffix
   usage: /prest_suffix
   permission: prestige.prest_suffix
   script:
    - execute as_server 'lp user <player.name> meta addsuffix <player.flag[prestige_flag]> " &f[&ePrestige <player.flag[prestige_flag]>&f]"'



# --- System: remove_suffix ---
prest_remove_suffix:
   type: command
   name: prest_remove_suffix
   description: prest_remove_suffix
   usage: /prest_remove_suffix
   permission: prestige.prest_remove_suffix
   script:
    - execute as_server 'lp user <player.name> meta clear suffixes'



# --- System: wizard_gui ---
prest_wizard_gui:
#PARANCS: /ex inventory open d:prest_wizard_gui
    type: inventory
    inventory: chest
    title: <&4><bold>Életerőnövelő menü
    gui: true
    slots:
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [prest_wizard_gui_hp_icon] [] [] [] []
    - [] [] [] [] [] [] [] [] [prest_wizard_gui_icon_exit]

prest_wizard_gui_hp_icon:
    type: item
    material: apple
    display name: <&4>Életerő növelés
    lore:
    - <&4>Plusz egy szív
    - <&4>egy kis pénzért.
    - <&4>Jelenlegi életerőd: <&f><player.attribute_value[GENERIC_MAX_HEALTH]><&4>.
    - <&4>Maximális életerő: <&f>60 (30 szív).

prest_wizard_gui_icon_exit:
    type: item
    material: barrier
    display name: <&4>Kilépés

prest_wizard_gui_world:
    type: world
    events:
        after player clicks prest_wizard_gui_hp_icon in prest_wizard_gui:
        - inventory close
        - execute as_op 'prest_attribute_wizardhp'
        after player clicks prest_wizard_gui_icon_exit in prest_wizard_gui:
        - inventory close



# --- System: wizard_hp ---
prest_attribute_wizardhp:
   type: command
   name: prest_attribute_wizardhp
   description: prest_attribute_wizardhp
   usage: /prest_attribute_wizardhp
   permission: prestige.prest_attribute_wizardhp
   script:
      - define ATTRIBUTE_GENERIC_MAX_HEALTH_ERTEK <player.attribute_value[GENERIC_MAX_HEALTH]>
      - if <[ATTRIBUTE_GENERIC_MAX_HEALTH_ERTEK]> == 60:
         - narrate "§4§lNem növelhető tovább az életerőd. Irány prestige-elni!"
         - stop
      - if <player.money> < 2000000:
         - narrate "§4§lNincs elég pénzed, hogy növeld az életerőd,"
         - narrate "§4§lmivel §f§l2 000 000 §4§ldollára van szükséged hozzá."
         - stop
      - else:
         - define ATTRIBUTE_GENERIC_MAX_HEALTH_ERTEK:+:2
         - adjust <player> attribute_base_values:[GENERIC_MAX_HEALTH=<[ATTRIBUTE_GENERIC_MAX_HEALTH_ERTEK]>]
         - money take quantity:2000000
         - narrate "§4§lSikeresen megnövelted az életerőd §f§legy §4§lszívvel."



# --- System: wizard_prestige_gui ---
prest_wizard_prestige_gui:
#PARANCS: /ex inventory open d:prest_wizard_prestige_gui
    type: inventory
    inventory: chest
    title: <&4><bold>Karakterfejlesztés menü
    gui: true
    slots:
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [prest_wizard_prestige_gui_icon_hp] [] [prest_wizard_prestige_gui_icon_prestige] [] [] []
    - [] [] [] [] [] [] [] [] [prest_wizard_prestige_gui_icon_exit]

prest_wizard_prestige_gui_icon_hp:
    type: item
    material: apple
    display name: <&4>Életerő növelés
    lore:
    - <&f>Életerő növelő menü megnyitása.

prest_wizard_prestige_gui_icon_prestige:
    type: item
    material: enchanted_golden_apple
    display name: <&4>Prestige menü
    lore:
    - <&f>Prestige menü megnyitása.

prest_wizard_prestige_gui_icon_exit:
    type: item
    material: barrier
    display name: <&4>Kilépés

prest_wizard_prestige_gui_world:
    type: world
    events:
        after player clicks prest_wizard_prestige_gui_icon_hp in prest_wizard_prestige_gui:
        - inventory open d:prest_wizard_gui
        after player clicks prest_wizard_prestige_gui_icon_prestige in prest_wizard_prestige_gui:
        - inventory open d:prest_prestige_gui
        after player clicks prest_wizard_prestige_gui_icon_exit in prest_wizard_prestige_gui:
        - inventory close



# --- System: parancs_attribute_prestige ---
parancs_attribute_prestige:
   type: command
   name: attribute_prestige
   description: Kitörli az otthonod.
   usage: /attribute_prestige
   permission: prest.attribute_prestige
   script:
      - define ATTRIBUTE_GENERIC_AMOR_ERTEK <player.attribute_value[GENERIC_ARMOR]>
      - if <[ATTRIBUTE_GENERIC_AMOR_ERTEK]> == 30:
         - narrate "Armorod nem növelhető tovább."
         - stop
      - else:
         - define ATTRIBUTE_GENERIC_AMOR_ERTEK:+:2
         - adjust <player> attribute_base_values:[generic_armor=<[ATTRIBUTE_GENERIC_AMOR_ERTEK]>]
         - narrate "Armorod növelve ennyire: <[ATTRIBUTE_GENERIC_AMOR_ERTEK]>"



# --- System: book_join ---
prest_book_join:
   type: world
   events:
    on player joins:
      - if <player.has_flag[prest_book_join_received_6]>:
         - stop
      - else:
         - flag player prest_book_join_received_6
         - give book_fontos



