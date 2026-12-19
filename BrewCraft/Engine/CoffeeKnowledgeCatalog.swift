import Foundation

/// Curated specialty coffee reference datasets: Flavor Wheel, Drinks Atlas, Origins, Guided Timers, Dial-In Challenges & Glossary.
enum CoffeeKnowledgeCatalog {

    // MARK: - 1. Interactive Coffee Flavor Wheel (9 Families)

    static let flavorFamilies: [FlavorFamily] = [
        FlavorFamily(
            id: "fruity",
            name: "Fruity",
            colorHex: 0xC9464E,
            iconName: "leaf.arrow.triangle.circlepath",
            overview: "Bright, juicy notes spanning berries, citrus zest, stone fruit, and tropical sweetness—the hallmark of vibrant light-to-medium specialty coffees.",
            originDriver: "High-altitude East African varietals (Ethiopia, Kenya) and Natural or Honey processing.",
            notes: [
                FlavorNote(id: "blueberry", name: "Blueberry", category: "Berry", chemicalCause: "Fruity ethyl esters boosted during whole-cherry Natural sun drying.", classicOrigins: "Ethiopia Guji & Sidama (Natural)"),
                FlavorNote(id: "strawberry", name: "Strawberry Jam", category: "Berry", chemicalCause: "Furaneol & ripe fruit volatiles concentrated in anaerobic and natural lots.", classicOrigins: "Colombia Pink Bourbon (Natural), Ethiopia"),
                FlavorNote(id: "blackcurrant", name: "Blackcurrant", category: "Berry", chemicalCause: "Thiol & phosphoric acidity synergy unique to Kenyan SL28/SL34 genetics.", classicOrigins: "Kenya Nyeri & Kirinyaga (Double-Washed)"),
                FlavorNote(id: "bergamot", name: "Bergamot", category: "Citrus", chemicalCause: "Linalool & limonene terpenes giving fragrant Earl Grey citrus peel aroma.", classicOrigins: "Ethiopia Yirgacheffe, Panama Gesha"),
                FlavorNote(id: "blood_orange", name: "Blood Orange", category: "Citrus", chemicalCause: "Sweet citric acidity paired with medium caramel development.", classicOrigins: "Colombia Huila, Costa Rica Tarrazú"),
                FlavorNote(id: "white_peach", name: "White Peach", category: "Stone Fruit", chemicalCause: "Lactones & delicate malic acidity in clean high-grown washed lots.", classicOrigins: "Ethiopia Yirgacheffe, Panama Boquete")
            ]
        ),
        FlavorFamily(
            id: "floral",
            name: "Floral",
            colorHex: 0xC65D8D,
            iconName: "camera.macro",
            overview: "Delicate perfume-like aromatics reminiscent of white blossoms, chamomile, and jasmine tea—best experienced as the cup cools.",
            originDriver: "Heirloom Ethiopian & Gesha genetics grown above 1,800 meters and cleanly washed.",
            notes: [
                FlavorNote(id: "jasmine", name: "Jasmine", category: "White Blossom", chemicalCause: "Linalool & benzyl acetate aromatics preserved in light filter roasts.", classicOrigins: "Panama Gesha, Ethiopia Yirgacheffe"),
                FlavorNote(id: "orange_blossom", name: "Orange Blossom", category: "Blossom", chemicalCause: "Terpene alcohol interplay between citrus zest and soft florals.", classicOrigins: "Ethiopia Guji, Washed Colombia Gesha"),
                FlavorNote(id: "hibiscus", name: "Hibiscus", category: "Floral Tea", chemicalCause: "Crisp red-berry acidity paired with delicate botanical tannins.", classicOrigins: "Rwanda Bourbon, Burundi Washed"),
                FlavorNote(id: "chamomile", name: "Chamomile", category: "Herbal Floral", chemicalCause: "Gentle honeyed floral aroma in delicate high-altitude washed lots.", classicOrigins: "Peru Cajamarca, Honduras Marcala")
            ]
        ),
        FlavorFamily(
            id: "sweet",
            name: "Sweet",
            colorHex: 0xD99B26,
            iconName: "drop.halffull",
            overview: "Warm, comforting caramelized sugars—from brown sugar and honey to toffee and vanilla—creating balance and drinkability.",
            originDriver: "Peak ripe cherry sucrose transformed by gentle caramelization & Honey processing.",
            notes: [
                FlavorNote(id: "caramel", name: "Caramel", category: "Brown Sugar", chemicalCause: "Thermal breakdown of natural sucrose between 170°C and 200°C.", classicOrigins: "Colombia Huila, Guatemala Antigua"),
                FlavorNote(id: "wildflower_honey", name: "Honey", category: "Sweet", chemicalCause: "Phenylacetaldehyde + sweet fruit mucilage retention.", classicOrigins: "Costa Rica Yellow/Red Honey, El Salvador"),
                FlavorNote(id: "maple_syrup", name: "Maple Syrup", category: "Brown Sugar", chemicalCause: "Sotolon and caramelized lactones in medium-developed washed beans.", classicOrigins: "Guatemala Huehuetenango, Mexico Chiapas"),
                FlavorNote(id: "vanilla", name: "Vanilla", category: "Sweet Aromatic", chemicalCause: "Vanillin formed from phenolic lignin breakdown during clean roasting.", classicOrigins: "Brazil Pulped Natural, Colombia Caturra")
            ]
        ),
        FlavorFamily(
            id: "nutty_cocoa",
            name: "Nutty / Cocoa",
            colorHex: 0x7A4928,
            iconName: "cube.fill",
            overview: "Classic, crowd-pleasing café comfort—toasted hazelnuts, almond praline, creamy milk chocolate, and rich bittersweet cacao.",
            originDriver: "Maillard reaction pyrazines in Latin American medium roasts (Brazil, Guatemala, Colombia).",
            notes: [
                FlavorNote(id: "milk_chocolate", name: "Milk Chocolate", category: "Cocoa", chemicalCause: "Balanced Maillard pyrazines + creamy sweet body.", classicOrigins: "Brazil Sul de Minas, Colombia Antioquia"),
                FlavorNote(id: "dark_chocolate", name: "Dark Chocolate", category: "Cocoa", chemicalCause: "Deeper roast development past First Crack amplifying bittersweet cacao notes.", classicOrigins: "Guatemala Antigua, Sumatra Mandheling"),
                FlavorNote(id: "toasted_hazelnut", name: "Toasted Hazelnut", category: "Nutty", chemicalCause: "Filbertone & alkylpyrazines created during medium Maillard browning.", classicOrigins: "Brazil Cerrado, Peru Amazonas"),
                FlavorNote(id: "almond_praline", name: "Almond Praline", category: "Nutty", chemicalCause: "Benzaldehyde + caramelized sugar notes in balanced medium profiles.", classicOrigins: "El Salvador Bourbon, Nicaragua")
            ]
        ),
        FlavorFamily(
            id: "spices",
            name: "Spices",
            colorHex: 0xB35A2E,
            iconName: "flame",
            overview: "Warming baking spices and savory botanicals—cinnamon bark, cardamom, clove, and black pepper—adding intrigue to the finish.",
            originDriver: "Wet-hulled Indonesian origins, Yemen Mokha, and modern anaerobic fermentations.",
            notes: [
                FlavorNote(id: "cinnamon", name: "Cinnamon", category: "Brown Spice", chemicalCause: "Cinnamaldehyde-like aromatics amplified in anaerobic fermentation.", classicOrigins: "Colombia Anaerobic, Costa Rica"),
                FlavorNote(id: "cardamom", name: "Cardamom", category: "Aromatic Spice", chemicalCause: "Sweet herbal terpenes found in classic Yemeni and East African lots.", classicOrigins: "Yemen Mokha, Ethiopia Harrar"),
                FlavorNote(id: "clove", name: "Clove", category: "Brown Spice", chemicalCause: "Eugenol-related phenolic compounds prominent in wet-hulled coffees.", classicOrigins: "Indonesia Sumatra & Sulawesi"),
                FlavorNote(id: "black_pepper", name: "Black Pepper", category: "Pungent Spice", chemicalCause: "Spicy sesquiterpenes adding lively warmth to dense medium-dark roasts.", classicOrigins: "India Monsooned Malabar, Papua New Guinea")
            ]
        ),
        FlavorFamily(
            id: "roasted",
            name: "Roasted",
            colorHex: 0x4A2E20,
            iconName: "smoke.fill",
            overview: "Roast-driven notes ranging from pleasant toasted malt and graham cracker to smoky dark-roast tobacco and charcoal.",
            originDriver: "Extended roast development nearing or passing Second Crack (~220°C+).",
            notes: [
                FlavorNote(id: "toasted_malt", name: "Toasted Malt", category: "Cereal", chemicalCause: "Gentle Maillard crust notes in classic medium espresso roasts.", classicOrigins: "Italian-style Brazil/Colombia Blends"),
                FlavorNote(id: "graham_cracker", name: "Graham Cracker", category: "Cereal", chemicalCause: "Warm baked grain aroma from extended Maillard phase.", classicOrigins: "Honduras, Brazil Mogiana"),
                FlavorNote(id: "smoky_cedar", name: "Smoky Cedar", category: "Burnt / Wood", chemicalCause: "Guaiacol wood-smoke phenols formed at high dark-roast temperatures.", classicOrigins: "French Roast, Vienna Roast, Sumatra Dark")
            ]
        ),
        FlavorFamily(
            id: "fermented",
            name: "Winey / Acid",
            colorHex: 0x8C3B68,
            iconName: "wineglass.fill",
            overview: "Complex fermented fruit and lively acids—from celebratory champagne sparkle and red wine to over-fermented vinegar if unchecked.",
            originDriver: "Controlled anaerobic/natural fermentation vs. accidental over-fermentation defects.",
            notes: [
                FlavorNote(id: "red_wine", name: "Red Wine", category: "Winey", chemicalCause: "Controlled ester & organic acid development in high-elevation Naturals.", classicOrigins: "Ethiopia Harrar, Yemen, Kenya"),
                FlavorNote(id: "cider_apple", name: "Apple Cider", category: "Lively Acid", chemicalCause: "Crisp malic + gentle acetic brightness in washed high-grown lots.", classicOrigins: "Rwanda, Guatemala"),
                FlavorNote(id: "boozy_rum", name: "Rum Raisin", category: "Fermented", chemicalCause: "Extended oxygen-free anaerobic cherry fermentation.", classicOrigins: "Colombia Thermal Shock / Anaerobic")
            ]
        ),
        FlavorFamily(
            id: "green_herbal",
            name: "Herbal / Tea",
            colorHex: 0x4C8055,
            iconName: "leaf.fill",
            overview: "Pleasant delicate notes like green tea, lemongrass, and sweet mint—versus raw grassy or peapod flaws from under-roasting.",
            originDriver: "Delicate light roasts and fresh crops (pleasant tea-like); under-developed roasts (raw grass).",
            notes: [
                FlavorNote(id: "black_tea", name: "Black Tea", category: "Tea-like", chemicalCause: "Clean delicate tannins giving silky, crisp structure.", classicOrigins: "Washed Ethiopia, Washed Panama"),
                FlavorNote(id: "lemongrass", name: "Lemongrass", category: "Fresh Herbal", chemicalCause: "Citral aromatic notes in crisp, bright light filter roasts.", classicOrigins: "Papua New Guinea, Washed Ethiopia"),
                FlavorNote(id: "raw_grass", name: "Fresh Hay (Flaw)", category: "Under-Developed", chemicalCause: "Dropped too soon before First Crack; unfinished Maillard conversion.", classicOrigins: "Under-roasted beans (roast defect)")
            ]
        ),
        FlavorFamily(
            id: "earthy_savory",
            name: "Earthy / Wood",
            colorHex: 0x6D6353,
            iconName: "mountain.2.fill",
            overview: "Deep forest-floor, sandalwood, cedar, and pipe tobacco nuances—prized in classic Indonesian coffees when clean and sweet.",
            originDriver: "Wet-hulled Sumatran processing, volcanic soil, and aged monsoon traditions.",
            notes: [
                FlavorNote(id: "cedarwood", name: "Sweet Cedar", category: "Woody", chemicalCause: "Earthy aromatic profile from Sumatra's Giling Basah wet-hulling.", classicOrigins: "Sumatra Gayo & Mandheling"),
                FlavorNote(id: "sweet_tobacco", name: "Sweet Tobacco", category: "Earthy", chemicalCause: "Deep rich aromatic complexity in medium-dark single origins.", classicOrigins: "Java Estate, Sulawesi Toraja"),
                FlavorNote(id: "papery_stale", name: "Cardboard (Flaw)", category: "Stale / Aged", chemicalCause: "Oxidation of lipids and loss of aromatics in old green or roasted coffee.", classicOrigins: "Past-crop or stale pre-ground bags")
            ]
        )
    ]

    // MARK: - 2. Espresso Drinks Atlas (10 Café Classics)

    static let espressoDrinks: [EspressoDrinkSpec] = [
        EspressoDrinkSpec(
            id: "espresso",
            name: "Espresso (Doppio)",
            italianOrigin: "Italian: 'pressed out'",
            servingSize: "1.5–2 oz (36–40g)",
            ratioLabel: "1:2 Brew Ratio",
            milkTexture: "None (Golden Crema only)",
            flavorProfile: "Concentrated, syrupy, intense sweetness & origin punch.",
            orderingTip: "Most modern specialty cafés pull a double shot (doppio) by default—stir gently before sipping!",
            layers: [
                DrinkLayer(id: "esp_crema", label: "Golden Crema", proportion: 0.22, colorHex: 0xD4934E, isTextLight: false),
                DrinkLayer(id: "esp_body", label: "Double Espresso (36g)", proportion: 0.78, colorHex: 0x3D2114, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "ristretto",
            name: "Ristretto",
            italianOrigin: "Italian: 'restricted'",
            servingSize: "1 oz (24–28g)",
            ratioLabel: "1:1.3 – 1:1.5 Short Pull",
            milkTexture: "None (Dense Velvet Crema)",
            flavorProfile: "Ultra-syrupy, heavy chocolate body, lower bitterness.",
            orderingTip: "Fantastic foundation for small milk drinks like Flat Whites when using medium-dark blends.",
            layers: [
                DrinkLayer(id: "ris_crema", label: "Thick Crema", proportion: 0.28, colorHex: 0xC67B38, isTextLight: true),
                DrinkLayer(id: "ris_body", label: "Short Espresso (26g)", proportion: 0.72, colorHex: 0x2A150C, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "macchiato",
            name: "Espresso Macchiato",
            italianOrigin: "Italian: 'stained / marked'",
            servingSize: "2–2.5 oz (65 ml)",
            ratioLabel: "Espresso + Dollop of Foam",
            milkTexture: "1–2 tbsp silky microfoam",
            flavorProfile: "Bold, punchy espresso softened with just a kiss of sweet milk.",
            orderingTip: "Ask for a 'Traditional Macchiato' if you want 2 oz—not a giant sweet caramel latte!",
            layers: [
                DrinkLayer(id: "mac_foam", label: "Microfoam Dollop", proportion: 0.30, colorHex: 0xF7EFE6, isTextLight: false),
                DrinkLayer(id: "mac_esp", label: "Double Espresso", proportion: 0.70, colorHex: 0x422416, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "cortado",
            name: "Cortado",
            italianOrigin: "Spanish: 'cut'",
            servingSize: "4–4.5 oz (120 ml)",
            ratioLabel: "1 : 1 Espresso to Milk",
            milkTexture: "Warm, very thin microfoam",
            flavorProfile: "Equally balanced bold espresso and silky milk sweetness.",
            orderingTip: "The barista's favorite midday drink—served in a 4.5 oz Gibraltar glass.",
            layers: [
                DrinkLayer(id: "cor_foam", label: "Thin Foam", proportion: 0.12, colorHex: 0xFBF6F0, isTextLight: false),
                DrinkLayer(id: "cor_milk", label: "Steamed Milk (2 oz)", proportion: 0.44, colorHex: 0xEAD9C5, isTextLight: false),
                DrinkLayer(id: "cor_esp", label: "Double Espresso (2 oz)", proportion: 0.44, colorHex: 0x4A2919, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "flat_white",
            name: "Flat White",
            italianOrigin: "Australia & New Zealand",
            servingSize: "5.5–6 oz (165 ml)",
            ratioLabel: "1 : 2.5 Espresso to Milk",
            milkTexture: "Thin, glossy wet-paint microfoam (~0.5 cm)",
            flavorProfile: "Velvety, espresso-forward yet luxuriously creamy.",
            orderingTip: "Order this whenever you want Latte smoothness with much stronger coffee character.",
            layers: [
                DrinkLayer(id: "fw_foam", label: "Glossy Microfoam", proportion: 0.14, colorHex: 0xFAF4EC, isTextLight: false),
                DrinkLayer(id: "fw_milk", label: "Velvety Steamed Milk", proportion: 0.54, colorHex: 0xE8D5BF, isTextLight: false),
                DrinkLayer(id: "fw_esp", label: "Double Espresso", proportion: 0.32, colorHex: 0x4A2919, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "cappuccino",
            name: "Cappuccino",
            italianOrigin: "Italian: Capuchin hood brown",
            servingSize: "5.5–6 oz (170 ml)",
            ratioLabel: "1 : 1 : 1 Espresso · Milk · Foam",
            milkTexture: "Thick, pillowy sweet microfoam (~1.5–2 cm)",
            flavorProfile: "Rich espresso framed by an airy, spoonable blanket of sweet foam.",
            orderingTip: "Ask for 'wet' for less foam or 'dry' for extra thick, airy foam.",
            layers: [
                DrinkLayer(id: "cap_foam", label: "Plush Microfoam", proportion: 0.34, colorHex: 0xFCF8F2, isTextLight: false),
                DrinkLayer(id: "cap_milk", label: "Steamed Milk", proportion: 0.34, colorHex: 0xE9D7C2, isTextLight: false),
                DrinkLayer(id: "cap_esp", label: "Double Espresso", proportion: 0.32, colorHex: 0x4A2919, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "latte",
            name: "Caffè Latte",
            italianOrigin: "Italian: 'coffee & milk'",
            servingSize: "8–12 oz (240–350 ml)",
            ratioLabel: "1 : 4+ Espresso to Milk",
            milkTexture: "Generous steamed milk + thin foam cap",
            flavorProfile: "Mild, comforting, milky sweetness with gentle roasted coffee undertone.",
            orderingTip: "In Italy, always say 'Caffè Latte'—ordering just 'Latte' gets you a glass of plain milk!",
            layers: [
                DrinkLayer(id: "lat_foam", label: "Thin Microfoam Cap", proportion: 0.12, colorHex: 0xFCF8F2, isTextLight: false),
                DrinkLayer(id: "lat_milk", label: "Steamed Milk (6–9 oz)", proportion: 0.66, colorHex: 0xECDCC8, isTextLight: false),
                DrinkLayer(id: "lat_esp", label: "Double Espresso", proportion: 0.22, colorHex: 0x4A2919, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "americano",
            name: "Americano / Long Black",
            italianOrigin: "WWII Italy / Australia",
            servingSize: "6–8 oz (180–240 ml)",
            ratioLabel: "1 : 3 Espresso to Hot Water",
            milkTexture: "None (Pure Black Coffee)",
            flavorProfile: "Clean, filter-like drinkability with espresso's rich aromatics and crema.",
            orderingTip: "For a Long Black, water goes in first and espresso pulls on top to preserve intact crema.",
            layers: [
                DrinkLayer(id: "ame_esp", label: "Espresso + Crema", proportion: 0.28, colorHex: 0x5C331E, isTextLight: true),
                DrinkLayer(id: "ame_water", label: "Hot Filtered Water (85–90°C)", proportion: 0.72, colorHex: 0x8D674F, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "mocha",
            name: "Caffè Mocha",
            italianOrigin: "Named after Yemen's Port of Mokha",
            servingSize: "8–10 oz (250–300 ml)",
            ratioLabel: "Espresso + Cocoa + Steamed Milk",
            milkTexture: "Silky latte microfoam",
            flavorProfile: "Velvety hot chocolate elevated with rich espresso depth.",
            orderingTip: "Top cafés whisk real single-origin dark chocolate ganache into the hot espresso before pouring milk.",
            layers: [
                DrinkLayer(id: "moc_foam", label: "Silky Foam", proportion: 0.12, colorHex: 0xFCF8F2, isTextLight: false),
                DrinkLayer(id: "moc_milk", label: "Steamed Milk", proportion: 0.52, colorHex: 0xE6D0B8, isTextLight: false),
                DrinkLayer(id: "moc_esp", label: "Double Espresso", proportion: 0.20, colorHex: 0x4A2919, isTextLight: true),
                DrinkLayer(id: "moc_choc", label: "Dark Chocolate Ganache", proportion: 0.16, colorHex: 0x2B150D, isTextLight: true)
            ]
        ),
        EspressoDrinkSpec(
            id: "affogato",
            name: "Affogato",
            italianOrigin: "Italian: 'drowned'",
            servingSize: "4–5 oz Dessert",
            ratioLabel: "Hot Espresso over Gelato",
            milkTexture: "Melting Fior di Latte / Vanilla Gelato",
            flavorProfile: "Hot-and-cold alchemy: bittersweet crema melting into sweet cream.",
            orderingTip: "Pull a slightly ristretto shot directly over frozen vanilla gelato and serve immediately with a spoon!",
            layers: [
                DrinkLayer(id: "aff_esp", label: "Hot Espresso Pour-Over", proportion: 0.36, colorHex: 0x4A2919, isTextLight: true),
                DrinkLayer(id: "aff_gelato", label: "Vanilla Gelato Scoop", proportion: 0.64, colorHex: 0xF9E9C8, isTextLight: false)
            ]
        )
    ]

    // MARK: - 3. Origins & Terroir Guide (10 Iconic Regions)

    static let originProfiles: [OriginProfile] = [
        OriginProfile(
            id: "ethiopia",
            country: "Ethiopia",
            regionHighlight: "Yirgacheffe · Guji · Sidama",
            beltZone: "East Africa",
            elevationMeters: "1,750 – 2,200 m",
            dominantProcess: "Washed & Natural",
            flagshipVarietals: "Ethiopian Heirloom, 74110, 74158",
            tastingNotes: ["Jasmine", "Bergamot", "Blueberry", "White Peach"],
            characterSummary: "The botanical birthplace of Arabica. Washed lots dazzle with floral Earl Grey tea elegance; Naturals explode with wild blueberry jam.",
            accentHex: 0xC9464E
        ),
        OriginProfile(
            id: "kenya",
            country: "Kenya",
            regionHighlight: "Nyeri · Kirinyaga · Murang'a",
            beltZone: "East Africa",
            elevationMeters: "1,600 – 2,100 m",
            dominantProcess: "Double-Washed (72h)",
            flagshipVarietals: "SL28, SL34, Ruiru 11",
            tastingNotes: ["Blackcurrant", "Pink Grapefruit", "Hibiscus", "Brown Sugar"],
            characterSummary: "Famous for electric, sparkling phosphoric acidity and rich berry sweetness developed in deep red volcanic soils.",
            accentHex: 0x8C3B68
        ),
        OriginProfile(
            id: "colombia",
            country: "Colombia",
            regionHighlight: "Huila · Cauca · Tolima · Nariño",
            beltZone: "Latin America",
            elevationMeters: "1,500 – 2,100 m",
            dominantProcess: "Washed, Honey & Experimental",
            flagshipVarietals: "Pink Bourbon, Caturra, Castillo, Gesha",
            tastingNotes: ["Caramel", "Blood Orange", "Red Apple", "Milk Chocolate"],
            characterSummary: "Andean microclimates harvest twice yearly, producing silky, balanced sweetness alongside cutting-edge anaerobic innovations.",
            accentHex: 0xD99B26
        ),
        OriginProfile(
            id: "panama",
            country: "Panama",
            regionHighlight: "Boquete · Volcán",
            beltZone: "Central America",
            elevationMeters: "1,400 – 1,950 m",
            dominantProcess: "Washed & Natural",
            flagshipVarietals: "Gesha, Catuai, Pacamara",
            tastingNotes: ["Jasmine", "Bergamot", "Honey", "White Peach"],
            characterSummary: "Home to the legendary Boquete Gesha—celebrated worldwide for intoxicating perfume aromatics and crystalline tea-like structure.",
            accentHex: 0xC65D8D
        ),
        OriginProfile(
            id: "guatemala",
            country: "Guatemala",
            regionHighlight: "Antigua · Huehuetenango · Atitlán",
            beltZone: "Central America",
            elevationMeters: "1,400 – 2,000 m",
            dominantProcess: "Washed",
            flagshipVarietals: "Bourbon, Caturra, Typica",
            tastingNotes: ["Dark Chocolate", "Crisp Apple", "Toffee", "Warm Spice"],
            characterSummary: "Volcanic pumice soils and cool highland breezes create structured cocoa richness balanced by bright malic apple acidity.",
            accentHex: 0x3B7A57
        ),
        OriginProfile(
            id: "costa_rica",
            country: "Costa Rica",
            regionHighlight: "Tarrazú · West Valley",
            beltZone: "Central America",
            elevationMeters: "1,300 – 1,900 m",
            dominantProcess: "Yellow / Red / Black Honey",
            flagshipVarietals: "Caturra, Catuai, Villa Sarchí",
            tastingNotes: ["Honey", "Apricot", "Orange Zest", "Milk Chocolate"],
            characterSummary: "Micro-mill pioneers who perfected Honey processing, crafting impossibly clean, brown-sugar-sweet cups with stone fruit warmth.",
            accentHex: 0xC67B38
        ),
        OriginProfile(
            id: "brazil",
            country: "Brazil",
            regionHighlight: "Sul de Minas · Cerrado · Mogiana",
            beltZone: "Latin America",
            elevationMeters: "850 – 1,350 m",
            dominantProcess: "Natural & Pulped Natural",
            flagshipVarietals: "Yellow Bourbon, Mundo Novo, Catuai",
            tastingNotes: ["Toasted Hazelnut", "Milk Chocolate", "Caramel", "Low Acidity"],
            characterSummary: "The world's largest coffee producer and backbone of espresso blends—delivering creamy body, roasted nuttiness, and comforting fudge sweetness.",
            accentHex: 0x7A4928
        ),
        OriginProfile(
            id: "sumatra",
            country: "Indonesia (Sumatra)",
            regionHighlight: "Gayo Highlands · Mandheling · Lintong",
            beltZone: "Asia-Pacific",
            elevationMeters: "1,100 – 1,650 m",
            dominantProcess: "Wet-Hulled (Giling Basah)",
            flagshipVarietals: "Abyssinia, Catimor, Typica",
            tastingNotes: ["Sweet Cedar", "Dark Chocolate", "Clove", "Syrupy Body"],
            characterSummary: "Traditional wet-hulling crafts unmistakably plush, full-bodied cups with low acidity, warm spice, and bittersweet cocoa depth.",
            accentHex: 0x4C8055
        ),
        OriginProfile(
            id: "rwanda",
            country: "Rwanda",
            regionHighlight: "Nyamasheke · Lake Kivu",
            beltZone: "East Africa",
            elevationMeters: "1,700 – 2,100 m",
            dominantProcess: "Washed & Natural",
            flagshipVarietals: "Red Bourbon",
            tastingNotes: ["Hibiscus", "Black Tea", "Mandarin", "Red Plum"],
            characterSummary: "'Land of a Thousand Hills' produces silky Red Bourbon coffees brimming with orange marmalade, black tea elegance, and floral sweetness.",
            accentHex: 0x3D6B82
        ),
        OriginProfile(
            id: "yemen",
            country: "Yemen",
            regionHighlight: "Haraz · Bani Matar · Sana'a",
            beltZone: "Arabian Peninsula",
            elevationMeters: "1,800 – 2,400 m",
            dominantProcess: "Traditional Rooftop Natural",
            flagshipVarietals: "Ancient Yemeni Heritage (Udaini, Dawairi)",
            tastingNotes: ["Cardamom", "Dried Fig", "Dark Cocoa", "Red Wine"],
            characterSummary: "Steep terraced mountains and centuries-old dry farming create exotic, wild, deeply spiced chocolatey cups unlike anywhere else on earth.",
            accentHex: 0x6D6353
        )
    ]

    // MARK: - 4. Guided Brew Timer Recipes (6 Scalable Methods)

    static let brewRecipes: [BrewRecipeTemplate] = [
        BrewRecipeTemplate(
            id: "v60_single",
            name: "V60 Single-Cup Classic",
            method: .v60,
            subtitle: "3-pour crisp & sweet percolation (1:16)",
            defaultDoseGrams: 15,
            minDoseGrams: 12,
            maxDoseGrams: 30,
            ratio: 16.0,
            waterTempC: 94,
            grindLabel: "Medium-Fine (550–700 μm · Fine sand)",
            steps: [
                BrewRecipeStep(id: "v60_1", title: "Bloom & Gently Swirl", instruction: "Pour 2.5× coffee weight evenly over all grounds, then give the V60 one gentle swirl to saturate dry pockets.", startSecond: 0, endSecond: 45, cumulativeWaterFraction: 0.16),
                BrewRecipeStep(id: "v60_2", title: "First Spiral Pour", instruction: "Pour smoothly in concentric circles from center outward up to 60% of total water weight. Keep flow steady.", startSecond: 45, endSecond: 90, cumulativeWaterFraction: 0.60),
                BrewRecipeStep(id: "v60_3", title: "Final Top-Up Pour", instruction: "Pour the remaining water gently in the center-mid zone, avoiding the bare paper walls.", startSecond: 90, endSecond: 125, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "v60_4", title: "Gentle Swirl & Drawdown", instruction: "Give one small clockwise swirl to wash grounds off the walls, then let it drain to a flat bed.", startSecond: 125, endSecond: 180, cumulativeWaterFraction: 1.00)
            ]
        ),
        BrewRecipeTemplate(
            id: "espresso_normale",
            name: "Modern Espresso 1:2",
            method: .espresso,
            subtitle: "Balanced specialty double shot (1:2 in 28s)",
            defaultDoseGrams: 18,
            minDoseGrams: 14,
            maxDoseGrams: 22,
            ratio: 2.0,
            waterTempC: 93,
            grindLabel: "Fine (220–320 μm · Powdered sugar)",
            steps: [
                BrewRecipeStep(id: "esp_1", title: "Pre-Infusion & Saturation", instruction: "Engage brew lever. Gently saturate the puck; first dark drops should appear around 6–8 seconds.", startSecond: 0, endSecond: 8, cumulativeWaterFraction: 0.10),
                BrewRecipeStep(id: "esp_2", title: "Honey-Stream Extraction", instruction: "Watch for a centered, tiger-striped viscous stream steadily building weight on your scale.", startSecond: 8, endSecond: 22, cumulativeWaterFraction: 0.72),
                BrewRecipeStep(id: "esp_3", title: "Blonding & Cut Shot", instruction: "Cut pump 1–2g early to account for final drips and land cleanly at your 1:2 target yield. Stir before sipping!", startSecond: 22, endSecond: 29, cumulativeWaterFraction: 1.00)
            ]
        ),
        BrewRecipeTemplate(
            id: "aeropress_everyday",
            name: "AeroPress Everyday",
            method: .aeroPress,
            subtitle: "Clean, sweet hybrid steep (1:14)",
            defaultDoseGrams: 15,
            minDoseGrams: 11,
            maxDoseGrams: 20,
            ratio: 14.0,
            waterTempC: 91,
            grindLabel: "Medium-Fine (500–650 μm · Table salt)",
            steps: [
                BrewRecipeStep(id: "ap_1", title: "Pour All Water & Seal", instruction: "Pour all water evenly over coffee within 15 seconds, then insert plunger 1 cm to create a vacuum seal so it won't drip.", startSecond: 0, endSecond: 20, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "ap_2", title: "Calm Immersion Steep", instruction: "Let the slurry steep undisturbed while aromas build smoothly.", startSecond: 20, endSecond: 90, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "ap_3", title: "Gentle Swirl & Settle", instruction: "Give the brewer a quick gentle swirl to knock floating grounds down, then let settle 15 seconds.", startSecond: 90, endSecond: 105, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "ap_4", title: "Slow, Gentle Plunge", instruction: "Press smoothly with steady light arm weight over 25 seconds; stop right when you hear the first hiss.", startSecond: 105, endSecond: 130, cumulativeWaterFraction: 1.00)
            ]
        ),
        BrewRecipeTemplate(
            id: "french_press_clean",
            name: "Clean-Cup French Press",
            method: .frenchPress,
            subtitle: "Plush body without muddy grit (1:15)",
            defaultDoseGrams: 20,
            minDoseGrams: 15,
            maxDoseGrams: 45,
            ratio: 15.0,
            waterTempC: 94,
            grindLabel: "Coarse (950–1150 μm · Sea salt)",
            steps: [
                BrewRecipeStep(id: "fp_1", title: "Pour & Steep Crust", instruction: "Pour all hot water evenly over coarse grounds. Leave lid off and let steep undisturbed.", startSecond: 0, endSecond: 240, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "fp_2", title: "Break & Skim Foam", instruction: "Gently stir the top floating crust so grounds fall to the bottom, then scoop off bitter foam bubbles with two spoons.", startSecond: 240, endSecond: 270, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "fp_3", title: "Quiet Gravity Settle", instruction: "Wait patiently without stirring so fine silt sinks cleanly to the bottom of the carafe.", startSecond: 270, endSecond: 360, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "fp_4", title: "Surface Plunge & Pour", instruction: "Rest the mesh plunger just at the top surface of the coffee (do NOT push to bottom!) and pour gently into warm mugs.", startSecond: 360, endSecond: 390, cumulativeWaterFraction: 1.00)
            ]
        ),
        BrewRecipeTemplate(
            id: "chemex_carafe",
            name: "Chemex 2-Cup Carafe",
            method: .chemex,
            subtitle: "Ultra-clean bonded paper clarity (1:16)",
            defaultDoseGrams: 30,
            minDoseGrams: 20,
            maxDoseGrams: 45,
            ratio: 16.0,
            waterTempC: 94,
            grindLabel: "Medium-Coarse (750–900 μm · Kosher salt)",
            steps: [
                BrewRecipeStep(id: "ch_1", title: "Generous Bloom", instruction: "Rinse thick Chemex filter thoroughly first! Pour 2× coffee weight to wet all grounds and vent CO₂.", startSecond: 0, endSecond: 45, cumulativeWaterFraction: 0.15),
                BrewRecipeStep(id: "ch_2", title: "Steady Center-Spiral Pour", instruction: "Pour smoothly in slow circles up to 65% of total water weight, keeping slurry level steady.", startSecond: 45, endSecond: 120, cumulativeWaterFraction: 0.65),
                BrewRecipeStep(id: "ch_3", title: "Final Top-Up", instruction: "Finish pouring the remaining water cleanly in the middle without hitting bare paper.", startSecond: 120, endSecond: 165, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "ch_4", title: "Final Drawdown", instruction: "Allow crisp liquid to finish dripping cleanly; remove filter before serving.", startSecond: 165, endSecond: 240, cumulativeWaterFraction: 1.00)
            ]
        ),
        BrewRecipeTemplate(
            id: "japanese_iced",
            name: "Japanese Iced Flash Brew",
            method: .v60,
            subtitle: "Sparkling floral iced filter (60% hot + 40% ice)",
            defaultDoseGrams: 20,
            minDoseGrams: 15,
            maxDoseGrams: 32,
            ratio: 15.0,
            waterTempC: 95,
            grindLabel: "Medium-Fine (1–2 clicks finer than hot V60)",
            steps: [
                BrewRecipeStep(id: "ji_1", title: "Load 40% Ice in Server", instruction: "Place 40% of your total water weight as clear ice cubes inside the carafe BEFORE brewing, then bloom with hot water.", startSecond: 0, endSecond: 45, cumulativeWaterFraction: 0.56),
                BrewRecipeStep(id: "ji_2", title: "Concentrated Hot Pour 1", instruction: "Pour hot water slowly in tight spirals so the reduced hot volume extracts rich sweetness.", startSecond: 45, endSecond: 95, cumulativeWaterFraction: 0.80),
                BrewRecipeStep(id: "ji_3", title: "Final Hot Pour", instruction: "Pour the last of your hot water fraction gently over the bed.", startSecond: 95, endSecond: 130, cumulativeWaterFraction: 1.00),
                BrewRecipeStep(id: "ji_4", title: "Swirl Over Fresh Ice", instruction: "Let finish draining, swirl carafe vigorously to chill and melt ice evenly, then serve over fresh ice cubes!", startSecond: 130, endSecond: 165, cumulativeWaterFraction: 1.00)
            ]
        )
    ]

    // MARK: - 5. Interactive Brew Lab Dial-In Challenges (5 Missions)

    static let dialInChallenges: [DialInChallenge] = [
        DialInChallenge(
            id: "ch_sour_v60",
            title: "Rescue the Sour Ethiopian V60",
            customerStory: "This light-roast Yirgacheffe drained way too fast and tastes sharp, salty, and thin like watery lemon juice.",
            targetSummary: "Tune grind, temperature, or brew time until your cup hits the green Ideal Sweet Spot!",
            xpReward: 60,
            startingParams: BrewParameters(method: .v60, roast: .light, grindSetting: 7.8, waterTempC: 85, ratio: 17.5, brewTimeSeconds: 115)
        ),
        DialInChallenge(
            id: "ch_gushing_espresso",
            title: "Fix a 16-Second Gushing Espresso",
            customerStory: "The morning double shot sprayed out in 16 seconds with pale thin crema and puckering sour acidity.",
            targetSummary: "Dial Grind Size, Time, and Ratio into the balanced espresso sweet spot.",
            xpReward: 70,
            startingParams: BrewParameters(method: .espresso, roast: .medium, grindSetting: 4.5, waterTempC: 88, ratio: 1.5, brewTimeSeconds: 16)
        ),
        DialInChallenge(
            id: "ch_bitter_dark_v60",
            title: "Tame a Bitter Dark-Roast Pour-Over",
            customerStory: "A dark-roast Sumatran V60 stalled past 4:30 at boiling heat and tastes harsh, smoky, and chalky dry.",
            targetSummary: "Coarsen the grind, cool the water, and speed up drawdown to unlock velvety dark chocolate.",
            xpReward: 65,
            startingParams: BrewParameters(method: .v60, roast: .dark, grindSetting: 2.8, waterTempC: 99, ratio: 15.0, brewTimeSeconds: 280)
        ),
        DialInChallenge(
            id: "ch_choked_espresso",
            title: "Unchoke a 46-Second Syrupy Burn",
            customerStory: "Your espresso dripped agonizingly slowly for 46 seconds and leaves a harsh burnt-cocoa dryness.",
            targetSummary: "Open up the grind and tighten shot duration to recover syrupy sweetness.",
            xpReward: 70,
            startingParams: BrewParameters(method: .espresso, roast: .dark, grindSetting: 1.2, waterTempC: 96, ratio: 2.8, brewTimeSeconds: 46)
        ),
        DialInChallenge(
            id: "ch_weak_french_press",
            title: "Save a Hollow, Weak French Press",
            customerStory: "Steeped too briefly with way too much water—tastes hollow, grassy, and tea-thin.",
            targetSummary: "Tighten the ratio, dial coarse grind, and give it a proper 4–5 minute immersion steep.",
            xpReward: 60,
            startingParams: BrewParameters(method: .frenchPress, roast: .medium, grindSetting: 9.6, waterTempC: 84, ratio: 19.5, brewTimeSeconds: 130)
        )
    ]

    // MARK: - 6. Barista English Glossary (30 Essential Terms)

    static let glossaryTerms: [GlossaryTerm] = [
        GlossaryTerm(id: "g_acidity", term: "Acidity", pronunciation: "uh-SID-ih-tee", category: "Sensory", definition: "Pleasant, lively brightness reminiscent of citrus, apple, or berries—distinct from unpleasant sourness.", exampleUsage: "This washed Kenyan has sparkling grapefruit acidity."),
        GlossaryTerm(id: "g_agitation", term: "Agitation", pronunciation: "aj-ih-TAY-shun", category: "Brewing", definition: "Stirring, swirling, or pouring turbulence that speeds up extraction by exposing grounds to fresh water.", exampleUsage: "A gentle swirl after the final pour levels the coffee bed."),
        GlossaryTerm(id: "g_anaerobic", term: "Anaerobic Fermentation", pronunciation: "an-uh-ROH-bik", category: "Processing", definition: "Fermenting coffee inside sealed, oxygen-free tanks to encourage unique fruity and spiced flavor compounds.", exampleUsage: "The anaerobic Colombia bursts with cinnamon and passionfruit."),
        GlossaryTerm(id: "g_astringency", term: "Astringency", pronunciation: "uh-STRIN-jen-see", category: "Sensory", definition: "A dry, chalky, mouth-puckering sensation (like over-steeped black tea) caused by over-extraction or channeling.", exampleUsage: "Grind one click coarser to clear that dry astringency on the finish."),
        GlossaryTerm(id: "g_bloom", term: "Bloom", pronunciation: "bloom", category: "Brewing", definition: "The initial 30–45s pour (~2–3× coffee weight) that releases trapped CO₂ gas from freshly roasted grounds.", exampleUsage: "Watch the fresh grounds swell up during the 45-second bloom."),
        GlossaryTerm(id: "g_body", term: "Body (Mouthfeel)", pronunciation: "BAH-dee", category: "Sensory", definition: "The tactile weight, richness, and viscosity of coffee on the tongue—from tea-like to syrupy.", exampleUsage: "French Press emphasizes a creamy, full-bodied mouthfeel."),
        GlossaryTerm(id: "g_bypass", term: "Bypass", pronunciation: "BY-pass", category: "Brewing", definition: "Water that enters the server without passing through the coffee bed—either accidentally along filter walls or intentionally added after brewing to dilute strength.", exampleUsage: "We added a 20g hot water bypass to open up the sweet finish."),
        GlossaryTerm(id: "g_cascara", term: "Cascara", pronunciation: "kah-SKAH-rah", category: "Botany", definition: "Sun-dried outer skins of coffee cherries brewed like a naturally sweet, rosehip-and-hibiscus herbal tea.", exampleUsage: "Try iced sparkling cascara for a fruity, lightly caffeinated refresher."),
        GlossaryTerm(id: "g_chaff", term: "Chaff (Silverskin)", pronunciation: "chaf", category: "Roasting", definition: "Thin papery skin clinging to the green coffee seed that flakes off during roasting.", exampleUsage: "Blowing excess chaff off light-roast grounds reduces papery bitterness."),
        GlossaryTerm(id: "g_channeling", term: "Channeling", pronunciation: "CHAN-ul-ing", category: "Espresso", definition: "When pressurized espresso water blasts through weak cracks in an uneven puck, creating simultaneous sourness and harsh bitterness.", exampleUsage: "Using WDT needles eliminated sideways channeling sprays."),
        GlossaryTerm(id: "g_crema", term: "Crema", pronunciation: "KREH-muh", category: "Espresso", definition: "The golden-brown micro-foam topping a fresh espresso, formed by emulsified oils and pressurized CO₂ bubbles.", exampleUsage: "Fresh medium roasts pour with thick, tiger-striped crema."),
        GlossaryTerm(id: "g_cupping", term: "Cupping", pronunciation: "KUP-ing", category: "Sensory", definition: "The standardized international protocol for evaluating coffee flavor side by side using simple immersion bowls and slurping spoons.", exampleUsage: "Every Friday we host a blind cupping of four East African lots."),
        GlossaryTerm(id: "g_degassing", term: "Degassing", pronunciation: "dee-GAS-ing", category: "Roasting", definition: "The natural release of trapped CO₂ from freshly roasted coffee over the first 4–14 days.", exampleUsage: "Let espresso beans degas at least 7 days for stable shots."),
        GlossaryTerm(id: "g_dialing_in", term: "Dialing In", pronunciation: "DY-ul-ing in", category: "Espresso", definition: "Iteratively adjusting grind size, dose, yield, and temperature until a coffee tastes balanced and sweet.", exampleUsage: "Baristas dial in the house espresso every morning before opening."),
        GlossaryTerm(id: "g_dtr", term: "Development Time Ratio (DTR)", pronunciation: "dee-tee-ahr", category: "Roasting", definition: "The percentage of total roast duration spent after First Crack; shapes sweetness vs. acidity.", exampleUsage: "A 17% DTR preserved jasmine aromatics while building honey sweetness."),
        GlossaryTerm(id: "g_ey", term: "Extraction Yield (EY %)", pronunciation: "ek-STRAK-shun yeeld", category: "Science", definition: "The percentage of dry coffee mass dissolved into the brew—typically aiming for 18%–22%.", exampleUsage: "Our V60 hit 20.4% extraction yield right in the sweet spot."),
        GlossaryTerm(id: "g_fines", term: "Fines", pronunciation: "fynz", category: "Grinding", definition: "Microscopic powdery coffee dust (<100 μm) produced during grinding that can clog filters and add bitterness.", exampleUsage: "Upgrading to precision flat burrs dramatically reduced excess fines."),
        GlossaryTerm(id: "g_first_crack", term: "First Crack", pronunciation: "furst krak", category: "Roasting", definition: "The audible popping stage (~196°C) when trapped steam expands the bean—marking the threshold of light roast.", exampleUsage: "We dropped the Ethiopian filter roast 75 seconds after First Crack."),
        GlossaryTerm(id: "g_gesha", term: "Gesha (Geisha)", pronunciation: "GAY-shuh", category: "Botany", definition: "A prized heirloom Arabica varietal originating in Ethiopia and famed in Panama for explosive jasmine and bergamot notes.", exampleUsage: "This washed Boquete Gesha drinks like floral peach iced tea."),
        GlossaryTerm(id: "g_honey", term: "Honey Process", pronunciation: "HUN-ee", category: "Processing", definition: "Drying depulped coffee with its sticky, honey-like fruit mucilage still intact—zero bee honey involved.", exampleUsage: "Red Honey Costa Rican lots bring lush stone-fruit sweetness."),
        GlossaryTerm(id: "g_maillard", term: "Maillard Reaction", pronunciation: "my-YAHR", category: "Roasting", definition: "Chemical browning between amino acids and sugars starting around 150°C that creates nutty, toasted, and chocolate aromatics.", exampleUsage: "Extending the Maillard phase adds creamy body and caramel depth."),
        GlossaryTerm(id: "g_microfoam", term: "Microfoam", pronunciation: "MY-kroh-fohm", category: "Milk", definition: "Silky, glossy steamed milk made of microscopic uniform bubbles that pours like wet white paint.", exampleUsage: "Glossy microfoam at 60°C is essential for crisp latte art."),
        GlossaryTerm(id: "g_natural", term: "Natural (Dry) Process", pronunciation: "NACH-ur-ul", category: "Processing", definition: "Drying whole coffee cherries intact under the sun before hulling, yielding jammy berry aromatics and syrupy body.", exampleUsage: "Natural Ethiopian coffees are famous for blueberry jam notes."),
        GlossaryTerm(id: "g_peaberry", term: "Peaberry", pronunciation: "PEE-beh-ree", category: "Botany", definition: "A single round coffee seed formed inside a cherry instead of the usual twin flat-sided beans (~5% of harvests).", exampleUsage: "Tanzanian Peaberry lots often shine with bright citrus punch."),
        GlossaryTerm(id: "g_preinfusion", term: "Pre-Infusion", pronunciation: "pree-in-FYOO-zhun", category: "Espresso", definition: "Wetting the espresso puck at gentle low pressure (2–3 bars) before full 9-bar extraction to reduce channeling.", exampleUsage: "A 6-second pre-infusion smoothed out our light-roast shots."),
        GlossaryTerm(id: "g_qgrader", term: "Q-Grader", pronunciation: "kyoo GRAY-der", category: "Sensory", definition: "A coffee professional certified by the Coffee Quality Institute to objectively score specialty coffee on the 100-point scale.", exampleUsage: "Certified Q-Graders scored this lot 88.5 points."),
        GlossaryTerm(id: "g_tds", term: "TDS (Total Dissolved Solids)", pronunciation: "tee-dee-es", category: "Science", definition: "Measures brew strength/concentration—how much of the liquid cup is dissolved coffee (~1.3% filter, ~9% espresso).", exampleUsage: "Using a refractometer, the pour-over measured 1.38% TDS."),
        GlossaryTerm(id: "g_terroir", term: "Terroir", pronunciation: "tehr-WAHR", category: "Origin", definition: "The complete natural environment—altitude, volcanic soil, rainfall, and microclimate—shaping an origin's signature taste.", exampleUsage: "Washed processing showcases pure highland terroir."),
        GlossaryTerm(id: "g_varietal", term: "Varietal (Cultivar)", pronunciation: "vuh-RY-uh-tul", category: "Botany", definition: "A distinct subspecies or genetic lineage of the coffee plant (e.g., Bourbon, Typica, SL28, Caturra, Gesha).", exampleUsage: "Pink Bourbon is prized for juicy citrus and floral sweetness."),
        GlossaryTerm(id: "g_wdt", term: "WDT (Weiss Distribution)", pronunciation: "dub-ul-yoo dee tee", category: "Espresso", definition: "Stirring dry grounds in the portafilter with ultra-fine needles before tamping to eliminate clumps and channeling.", exampleUsage: "Five seconds of WDT made every morning shot far more consistent.")
    ]
}
