# --- Quest: SKELETON ---
skeleton_kill_kuldetes:
    type: assignment
    actions:
        on assignment:
        - trigger name:click state:true
        - trigger name:chat state:true
    interact scripts:
    - skeleton_kill_kuldetes_interact

cchat_skeleton:
    type: format
    format: <&4><&l>CSONTVÁZ KÜLDETÉS: <[text]>

# Ez olyan kód, amire már kb. nincs is szükség.
instruction_format:
    type: format
    format: <&f><&l>[<[text]><&4><&l>]

skeleton_kill_kuldetes_interact:
    type: interact
    steps:
        waiting*:
            click trigger:
                script:
                - if <player.has_flag[npc_engaged_skeleton]>:
                    - stop
                - if <player.has_flag[kill_skeleton_kuldetes_cooldown_v3]>:
                    - narrate format:cchat_skeleton "Ennyi idő múlva tudod újra felvenni a küldetést <player.flag_expiration[kill_skeleton_kuldetes_cooldown_v3].from_now.formatted>."
                    - stop
                - flag player npc_engaged_skeleton expire:1m
                #- engage
                - narrate format:cchat_skeleton "Ölj meg 50 csontvázat."
                - wait 5t
                - narrate format:cchat_skeleton "<&f><&l>Elfogadáshoz írd be, hogy <&4><&l><element[Igen].click_chat[igen]><&f><&l>, elutasításhoz pedig, hogy <&4><&l><element[Nem].click_chat[nem]><&f><&l>."
                - zap accept_question 5m
                - flag player npc_engaged_skeleton:!
                #- disengage
        accept_question:
            chat trigger:
                1:
                    trigger: "/Igen/, elfogadom."
                    script:
                    - if <player.has_flag[npc_engaged_skeleton]>:
                        - stop
                    - flag player npc_engaged_skeleton expire:1m
                    #- engage
                    - narrate format:cchat_skeleton "Küldetés elfogadva."
                    - flag player kill_skeleton_kuldetes_count:0
                    - zap kuldetes_befejezese_skeleton
                    - flag player npc_engaged_skeleton:!
                    #- disengage
                2:
                    trigger: "/Nem/ fogadom el."
                    script:
                    - if <player.has_flag[npc_engaged_skeleton]>:
                        - stop
                    - random:
                        - narrate format:cchat_skeleton "Küldetés nem lett elfogadva."
                    - zap *

        kuldetes_befejezese_skeleton:
            click trigger:
                script:
                - if <player.has_flag[kill_skeleton_kuldetes_complete]>:
                    - narrate format:cchat_skeleton "A küldetés teljesítéséért kaptál 100 000 dollárt."
                    - money give quantity:100000
                    - flag player kill_skeleton_kuldetes_complete:!
                    - flag player kill_skeleton_kuldetes_cooldown_v3 expire:24h
                    - zap *
                - else:
                    - random:
                        - narrate format:cchat_skeleton "Eddig <player.flag[kill_skeleton_kuldetes_count]> csontvázat öltél meg."
killquest_skeleton_world:
    type: world
    events:
        after player kills skeleton flagged:kill_skeleton_kuldetes_count:
        - flag player kill_skeleton_kuldetes_count:++
        - if <player.flag[kill_skeleton_kuldetes_count]> == 50:
            - narrate format:cchat_skeleton "Sikeresen megöltél 50 csontvázat! Most már le tudod adni a küldetést."
            - flag player kill_skeleton_kuldetes_count:!
            - flag player kill_skeleton_kuldetes_complete



# --- Quest: SPIDER ---
spider_kill_kuldetes:
    type: assignment
    actions:
        on assignment:
        - trigger name:click state:true
        - trigger name:chat state:true
    interact scripts:
    - spider_kill_kuldetes_interact

cchat_spider:
    type: format
    format: <&4><&l>PÓK KÜLDETÉS: <[text]>


spider_kill_kuldetes_interact:
    type: interact
    steps:
        waiting*:
            click trigger:
                script:
                - if <player.has_flag[npc_engaged_spider]>:
                    - stop
                - if <player.has_flag[kill_spider_kuldetes_cooldown_v3]>:
                    - narrate format:cchat_spider "Ennyi idő múlva tudod újra felvenni a küldetést <player.flag_expiration[kill_spider_kuldetes_cooldown_v3].from_now.formatted>."
                    - stop
                - flag player npc_engaged_spider expire:1m
                #- engage
                - narrate format:cchat_spider "Ölj meg 100 pókot."
                - wait 5t
                - narrate format:cchat_spider "<&f><&l>Elfogadáshoz írd be, hogy <&4><&l><element[Igen].click_chat[igen]><&f><&l>, elutasításhoz pedig, hogy <&4><&l><element[Nem].click_chat[nem]><&f><&l>."
                - zap accept_question 5m
                - flag player npc_engaged_spider:!
                #- disengage
        accept_question:
            chat trigger:
                1:
                    trigger: "/Igen/, elfogadom."
                    script:
                    - if <player.has_flag[npc_engaged_spider]>:
                        - stop
                    - flag player npc_engaged_spider expire:1m
                    #- engage
                    - narrate format:cchat_spider "Küldetés elfogadva."
                    - flag player kill_spider_kuldetes_count:0
                    - zap kuldetes_befejezese_spider
                    - flag player npc_engaged_spider:!
                    #- disengage
                2:
                    trigger: "/Nem/ fogadom el."
                    script:
                    - if <player.has_flag[npc_engaged_spider]>:
                        - stop
                    - random:
                        - narrate format:cchat_spider "Küldetés nem lett elfogadva."
                    - zap *

        kuldetes_befejezese_spider:
            click trigger:
                script:
                - if <player.has_flag[kill_spider_kuldetes_complete]>:
                    - narrate format:cchat_spider "A küldetés teljesítéséért kaptál 100 000 dollárt."
                    - money give quantity:100000
                    - flag player kill_spider_kuldetes_complete:!
                    - flag player kill_spider_kuldetes_cooldown_v3 expire:24h
                    - zap *
                - else:
                    - random:
                        - narrate format:cchat_spider "Eddig <player.flag[kill_spider_kuldetes_count]> pókot öltél meg."
killquest_spider_world:
    type: world
    events:
        after player kills spider flagged:kill_spider_kuldetes_count:
        - flag player kill_spider_kuldetes_count:++
        - if <player.flag[kill_spider_kuldetes_count]> == 100:
            - narrate format:cchat_spider "Sikeresen megöltél 100 pókot! Most már le tudod adni a küldetést."
            - flag player kill_spider_kuldetes_count:!
            - flag player kill_spider_kuldetes_complete



# --- Quest: ZOMBIE ---
zombie_kill_kuldetes:
    type: assignment
    actions:
        on assignment:
        - trigger name:click state:true
        - trigger name:chat state:true
    interact scripts:
    - zombie_kill_kuldetes_interact

cchat_zombie:
    type: format
    format: <&4><&l>ZOMBIE KÜLDETÉS: <[text]>


zombie_kill_kuldetes_interact:
    type: interact
    steps:
        waiting*:
            click trigger:
                script:
                - if <player.has_flag[npc_engaged_zombie]>:
                    - stop
                - if <player.has_flag[kill_zombie_kuldetes_cooldown_v3]>:
                    - narrate format:cchat_zombie "Ennyi idő múlva tudod újra felvenni a küldetést <player.flag_expiration[kill_zombie_kuldetes_cooldown_v3].from_now.formatted>."
                    - stop
                - flag player npc_engaged_zombie expire:1m
                #- engage
                - narrate format:cchat_zombie "Ölj meg 100 zombit."
                - wait 5t
                - narrate format:cchat_zombie "<&f><&l>Elfogadáshoz írd be, hogy <&4><&l><element[Igen].click_chat[igen]><&f><&l>, elutasításhoz pedig, hogy <&4><&l><element[Nem].click_chat[nem]><&f><&l>."
                - zap accept_question 5m
                - flag player npc_engaged_zombie:!
                #- disengage
        accept_question:
            chat trigger:
                1:
                    trigger: "/Igen/, elfogadom."
                    script:
                    - if <player.has_flag[npc_engaged_zombie]>:
                        - stop
                    - flag player npc_engaged_zombie expire:1m
                    #- engage
                    - narrate format:cchat_zombie "Küldetés elfogadva."
                    - flag player kill_zombie_kuldetes_count:0
                    - zap kuldetes_befejezese_zombie
                    - flag player npc_engaged_zombie:!
                    #- disengage
                2:
                    trigger: "/Nem/ fogadom el."
                    script:
                    - if <player.has_flag[npc_engaged_zombie]>:
                        - stop
                    - random:
                        - narrate format:cchat_zombie "Küldetés nem lett elfogadva."
                    - zap *

        kuldetes_befejezese_zombie:
            click trigger:
                script:
                - if <player.has_flag[kill_zombie_kuldetes_complete]>:
                    - narrate format:cchat_zombie "A küldetés teljesítéséért kaptál 100 000 dollárt."
                    - money give quantity:100000
                    - flag player kill_zombie_kuldetes_complete:!
                    - flag player kill_zombie_kuldetes_cooldown_v3 expire:24h
                    - zap *
                - else:
                    - random:
                        - narrate format:cchat_zombie "Eddig <player.flag[kill_zombie_kuldetes_count]> zombit öltél meg."
killquest_zombie_world:
    type: world
    events:
        after player kills zombie flagged:kill_zombie_kuldetes_count:
        - flag player kill_zombie_kuldetes_count:++
        - if <player.flag[kill_zombie_kuldetes_count]> == 100:
            - narrate format:cchat_zombie "Sikeresen megöltél 100 zombit! Most már le tudod adni a küldetést."
            - flag player kill_zombie_kuldetes_count:!
            - flag player kill_zombie_kuldetes_complete