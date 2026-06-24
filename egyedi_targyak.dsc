# --- Targy: copper axe ---
copper_axe:
    type: item
    mechanisms:
      custom_model_data: 100008
    material: stone_axe
    display name: <&[item]>Copper Balta
    enchantments:
    - efficiency:2
    - unbreaking:2
    lore:
    - <&[lore]>Van
    - <&[lore]>Copper cucc is! :P
    recipes:
        1:
            type: shaped
            input:
            - air|copper_ingot|copper_ingot
            - air|stick|copper_ingot
            - air|stick|air



# --- Targy: copper hoe ---
copper_hoe:
    type: item
    mechanisms:
      custom_model_data: 100009
    material: stone_hoe
    display name: <&[item]>Copper Kapa
    enchantments:
    - efficiency:2
    - unbreaking:2
    lore:
    - <&[lore]>Van
    - <&[lore]>Copper cucc is! :P
    recipes:
        1:
            type: shaped
            input:
            - air|copper_ingot|copper_ingot
            - air|stick|air
            - air|stick|air



# --- Targy: copper pickaxe ---
copper_pickaxe:
    type: item
    mechanisms:
      custom_model_data: 100006
    material: stone_pickaxe
    display name: <&[item]>Copper Csákány
    enchantments:
    - efficiency:2
    - unbreaking:2
    lore:
    - <&[lore]>Van
    - <&[lore]>Copper cucc is! :P
    recipes:
        1:
            type: shaped
            input:
            - copper_ingot|copper_ingot|copper_ingot
            - air|stick|air
            - air|stick|air



# --- Targy: copper shovel ---
copper_shovel:
    type: item
    mechanisms:
      custom_model_data: 100010
    material: stone_shovel
    display name: <&[item]>Copper Ásó
    enchantments:
    - efficiency:2
    - unbreaking:2
    lore:
    - <&[lore]>Van
    - <&[lore]>Copper cucc is! :P
    recipes:
        1:
            type: shaped
            input:
            - air|copper_ingot|air
            - air|stick|air
            - air|stick|air



# --- Targy: copper sword ---
copper_sword:
    type: item
    mechanisms:
      custom_model_data: 100007
    material: stone_sword
    display name: <&[item]>Copper Kard
    enchantments:
    - sharpness:2
    - unbreaking:2
    lore:
    - <&[lore]>Van
    - <&[lore]>Copper cucc is! :P
    recipes:
        1:
            type: shaped
            input:
            - air|copper_ingot|air
            - air|copper_ingot|air
            - air|stick|air



# --- Targy: ganaj kardja ---
"Ganaj Kardja":
    type: item
    mechanisms:
      custom_model_data: 100004
      nbt_attributes:
        - generic.attackSpeed/mainhand/1/3
        - generic.attackDamage/mainhand/0/25.0
    material: netherite_sword
    display name: <&[item]>Ganaj Kardja
    enchantments:
    - unbreaking:10
    - looting:5
    - sharpness:10
	- DAMAGE_UNDEAD:10
	- DAMAGE_ARTHROPODS:10
	- FIRE_ASPECT:5
    lore:
    - <&[lore]> (}
    - <&[lore]> /Y\`;,
    - <&[lore]> /^\  ;:,

    recipes:
        1:
            type: shaped
            input:
            - air|tiltott_netherite_block|air
            - air|tiltott_netherite_block|air
            - air|tiltott_netherite|air



# --- Targy: hibas csakany ---
hiba_a_rendszerben:
    type: item
    mechanisms:
      custom_model_data: 100005
    material: netherite_pickaxe
    display name: <&[item]>§kHiBa A rEnDsZeRbEn
    enchantments:
    - efficiency:20
    - unbreaking:20
    - fortune:20
    lore:
    - <&[lore]>
    - <&[lore]>§kHiBa A rEnDsZeRbEn
    - <&[lore]>Kijátszottam
    - <&[lore]>             a
    - <&[lore]>               rendszert!
    - <&[lore]>§kHiBa A rEnDsZeRbEn
    - <&[lore]>
    recipes:
        1:
            type: shaped
            input:
            - csakanya|csakanya|csakanya
            - csakanya|csakanya|csakanya
            - csakanya|csakanya|csakanya



# --- Targy: perfi szivlapatja ---
perfi_szivlapatja:
    type: item
    mechanisms:
      custom_model_data: 100011
    material: netherite_shovel
    display name: <&[item]>Perfi Szívlapátja
    enchantments:
    - efficiency:10
    - unbreaking:10
    - fortune:10
    lore:
    - <&[lore]>Perfi Szeret! <3

    recipes:
        1:
            type: shaped
            input:
            - air|tiltott_netherite_block|air
            - air|tiltott_netherite|air
            - air|tiltott_netherite|air



# --- Targy: torpe baltaja ---
torpe_baltaja:
    type: item
    mechanisms:
      custom_model_data: 100012
    material: netherite_axe
    display name: <&[item]>Törpe Baltája
    enchantments:
    - efficiency:10
    - unbreaking:10
    - silk_touch:1
    lore:
    - <&[lore]>Dobby kedvence

    recipes:
        1:
            type: shaped
            input:
            - tiltott_netherite_block|tiltott_netherite_block|air
            - tiltott_netherite_block|tiltott_netherite|air
            - air|tiltott_netherite|air



# --- Targy: fonok csakanya ---
csakanya:
    type: item
    mechanisms:
      custom_model_data: 100001
    material: netherite_pickaxe
    display name: <&[item]>Főnök Csákánya
    enchantments:
    - efficiency:10
    - unbreaking:10
    - fortune:10
    lore:
    - <&[lore]>Hihetetlen erőket tartalmaz.
    - <&[lore]>Twitch Prime-od van?
    recipes:
        1:
            type: shaped
            input:
            - tiltott_netherite_block|tiltott_netherite_block|tiltott_netherite_block
            - air|tiltott_netherite|air
            - air|tiltott_netherite|air



# --- Targy: tiltott ij ---
tiltott_ij:
    type: item
    mechanisms:
      custom_model_data: 100012
    material: bow
    display name: <&[item]>Tiltott Íj
    enchantments:
    - power:10
    - unbreaking:10
    - infinity:1
	- ARROW_KNOCKBACK:5
	- ARROW_FIRE:1
	- LOOT_BONUS_MOBS:5
	- DAMAGE_UNDEAD:10
    lore:
    - <&[lore]>
    - <&[lore]>Ezt honnan szerezted?
    - <&[lore]>
    recipes:
        1:
            type: shaped
            input:
            - air|tiltott_netherite_block|tiltott_netherite
            - tiltott_netherite_block|air|tiltott_netherite
            - air|tiltott_netherite_block|tiltott_netherite