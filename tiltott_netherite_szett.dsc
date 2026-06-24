# --- Targy: NETHERITE ---
tiltott_netherite:
    type: item
    mechanisms:
      custom_model_data: 100002
    material: netherite_ingot
    display name: <&[item]>Tiltott Netherite
    enchantments:
    - unbreaking:1
    recipes:
        1:
            type: shaped
            input:
            - air|netherite_ingot|air
            - netherite_ingot|netherite_ingot|netherite_ingot
            - air|netherite_ingot|air
    lore:
    - <&[lore]>Ezt vajon mire lehet használni?



# --- Targy: BLOCK ---
tiltott_netherite_block:
    type: item
    mechanisms:
      custom_model_data: 100003
    material: netherite_block
    display name: <&[item]>Tiltott Netherite Block
    enchantments:
    - unbreaking:1
    recipes:
        1:
            type: shaped
            input:
            - tiltott_netherite|tiltott_netherite|tiltott_netherite
            - tiltott_netherite|tiltott_netherite|tiltott_netherite
            - tiltott_netherite|tiltott_netherite|tiltott_netherite
    lore:
    - <&[lore]>Kezdem kapizsgálni!



# --- Targy: CIPO ---
tiltott_netherite_boots:
    type: item
    mechanisms:
      custom_model_data: 100012
    material: netherite_boots
    display name: <&[item]>Tiltott Netherite Cipő
    enchantments:
    - unbreaking:10
    - PROTECTION_ENVIRONMENTAL:10
    - THORNS:5
    - PROTECTION_FALL:5
    recipes:
        1:
            type: shaped
            input:
            - air|air|air
            - tiltott_netherite|air|tiltott_netherite
            - tiltott_netherite_block|air|tiltott_netherite_block



# --- Targy: MELLVERT ---
tiltott_netherite_chestplate:
    type: item
    mechanisms:
      custom_model_data: 100014
    material: netherite_chestplate
    display name: <&[item]>Tiltott Netherite Mellvért
    enchantments:
    - unbreaking:10
    - PROTECTION_ENVIRONMENTAL:10
    - THORNS:5
    recipes:
        1:
            type: shaped
            input:
            - tiltott_netherite_block|air|tiltott_netherite_block
            - tiltott_netherite|tiltott_netherite|tiltott_netherite
            - tiltott_netherite_block|tiltott_netherite|tiltott_netherite_block



# --- Targy: SISAK ---
tiltott_netherite_helmet:
    type: item
    mechanisms:
      custom_model_data: 100015
    material: netherite_helmet
    display name: <&[item]>Tiltott Netherite Sisak
    enchantments:
    - unbreaking:10
    - PROTECTION_ENVIRONMENTAL:10
    - THORNS:5
    - OXYGEN:10
    - WATER_WORKER:10
    recipes:
        1:
            type: shaped
            input:
            - tiltott_netherite_block|tiltott_netherite|tiltott_netherite_block
            - tiltott_netherite|air|tiltott_netherite
            - air|air|air



# --- Targy: NADRAG ---
tiltott_netherite_leggings:
    type: item
    mechanisms:
      custom_model_data: 100013
    material: netherite_leggings
    display name: <&[item]>Tiltott Netherite Nadrág
    enchantments:
    - unbreaking:10
    - PROTECTION_ENVIRONMENTAL:10
    - THORNS:5
    recipes:
        1:
            type: shaped
            input:
            - tiltott_netherite_block|tiltott_netherite|tiltott_netherite_block
            - tiltott_netherite|air|tiltott_netherite
            - tiltott_netherite_block|air|tiltott_netherite_block