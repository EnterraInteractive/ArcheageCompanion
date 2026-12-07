RAC.Config = {
    -- Initial values for a character with no saved Companion data.
    tradeProfitCopper = 0,
    sheepMinutes = 180,
    cropMinutes = 60,
    recipe = {
        name = "New recipe",
        materialCostCopper = 0,
        laborCostCopper = 0,
        saleValueCopper = 0
    },
    -- Add priceCopper to an item if you want it to have a starting price.
    watchlist = {
        { name = "Wool" },
        { name = "Cotton" },
        { name = "Beautifully Colored Fabric" },
        { name = "Small Root Pigment" },
        { name = "Clover" },
        { name = "Rose" },
        { name = "Onyx Archeum Essence" }
    },
    gearSlots = {
        "Main hand", "Bow", "Head", "Chest", "Hands", "Legs",
        "Feet", "Neck", "Earrings", "Rings", "Belt", "Undergarments"
    },
    inventoryCategories = { "Materials", "Trade goods", "Crafting", "Fishing", "Gear", "Other" }
}
