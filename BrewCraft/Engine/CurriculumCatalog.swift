import Foundation

/// Complete 8-unit, 24-lesson specialty coffee curriculum in idiomatic English.
enum CurriculumCatalog {
    static let allUnits: [CoffeeUnit] = foundationUnits + CurriculumCatalogAdvanced.advancedUnits

    static var allLessons: [CoffeeLesson] {
        allUnits.flatMap { $0.lessons }
    }

    static var allQuestions: [CoffeeQuestion] {
        allLessons.flatMap { $0.questions }
    }

    static func lesson(by id: String) -> CoffeeLesson? {
        allLessons.first { $0.id == id }
    }

    static func question(by id: String) -> CoffeeQuestion? {
        allQuestions.first { $0.id == id }
    }

    // MARK: - Units 1 to 4 (Foundations, Processing, Roasting, Extraction Physics)

    static let foundationUnits: [CoffeeUnit] = [
        // MARK: Unit 1 — Seed to Cup Foundations
        CoffeeUnit(
            id: "u1",
            number: 1,
            title: "Seed to Cup Foundations",
            subtitle: "Coffee cherries, botanical species, varietals, and the Coffee Belt.",
            accentHex: 0x3B7A57,
            iconName: "leaf.fill",
            lessons: [
                CoffeeLesson(
                    id: "u1_l1",
                    unitId: "u1",
                    orderIndex: 1,
                    title: "Inside the Coffee Cherry",
                    subtitle: "Why coffee beans are actually roasted fruit seeds.",
                    estimatedMinutes: 4,
                    xpReward: 40,
                    iconName: "circle.inset.filled",
                    briefing: ConceptBriefing(
                        headline: "Coffee Begins as a Tropical Stone Fruit",
                        summary: "What we call a coffee bean is actually the seed inside a bright red (or yellow) fruit called a coffee cherry. Beneath the outer skin (exocarp) lies sweet fruit pulp (mesocarp), a sticky sugar-rich layer called mucilage, a protective papery hull called parchment (endocarp), and thin silver skin wrapping twin flat-sided seeds.",
                        keyTakeaways: [
                            "Each ripe cherry normally holds two flat-faced seeds; ~5% develop a single round seed called a Peaberry.",
                            "Mucilage is packed with pectin and sugars that drive fermentation during processing.",
                            "Ripeness at harvest directly controls sweetness—unripe green cherries taste grassy and astringent."
                        ],
                        baristaTip: "When you see 'Cascara' on a specialty café menu, it's a sweet, hibiscus-like herbal tea brewed from dried coffee cherry skins!",
                        tastingExample: "Ripe Red Bourbon cherries picked at peak Brix (20%+) yield syrupy caramel sweetness even before roasting.",
                        diagram: .cherryAnatomy,
                        labPresetMethod: nil
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u1_l1_q1",
                            lessonId: "u1_l1",
                            kind: .multipleChoice,
                            prompt: "Which sticky, sugar-rich layer surrounds the parchment inside a coffee cherry and fuels fermentation during processing?",
                            choices: [
                                "Mucilage",
                                "Silver skin (chaff)",
                                "Exocarp (outer skin)",
                                "Endosperm"
                            ],
                            correctIndex: 0,
                            hint: "Think of the honey-like pectin coating left on beans during 'Honey' processing.",
                            explanation: "Mucilage is the sugary, pectin-rich layer beneath the pulp. Leaving it on during drying creates Honey-processed coffees with pronounced fruit sweetness."
                        ),
                        CoffeeQuestion(
                            id: "u1_l1_q2",
                            lessonId: "u1_l1",
                            kind: .multipleChoice,
                            prompt: "About 5% of coffee cherries grow a single round oval seed instead of two flat halves. What is this seed called?",
                            choices: [
                                "Geisha",
                                "Peaberry",
                                "Maragogipe",
                                "Quaker"
                            ],
                            correctIndex: 1,
                            hint: "Named after its small, pea-like spherical shape.",
                            explanation: "A Peaberry (caracolillo in Spanish) occurs when only one ovule is fertilized inside the cherry. Roasters often separate peaberries because their dense round shape roasts differently and can taste wonderfully bright."
                        ),
                        CoffeeQuestion(
                            id: "u1_l1_q3",
                            lessonId: "u1_l1",
                            kind: .sequenceOrder,
                            prompt: "Order the layers of a coffee cherry from the OUTSIDE in toward the roasted seed:",
                            expectedSequence: ["Skin (Exocarp)", "Pulp & Mucilage", "Parchment", "Green Seed"],
                            hint: "Start with the red fruit exterior you can touch on the tree.",
                            explanation: "Peeling inward goes: Skin (Exocarp) → Pulp & Mucilage → Parchment (Endocarp) → Silver Skin → Green Seed (the coffee bean)."
                        ),
                        CoffeeQuestion(
                            id: "u1_l1_q4",
                            lessonId: "u1_l1",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: Green coffee beans picked slightly under-ripe still roast into sweet specialty coffee as long as you roast them darker.",
                            choices: [
                                "Myth — under-ripe beans lack sugars and become bitter, papery 'quakers'",
                                "Fact — dark roasting converts green starches into sweet caramel"
                            ],
                            correctIndex: 0,
                            hint: "Roasting can only caramelize sugars that already developed on the branch.",
                            explanation: "Myth! Under-ripe cherries lack developed sucrose and amino acids. They fail to brown properly during roasting (called 'quakers') and taste like raw peanuts, straw, or harsh astringency."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u1_l2",
                    unitId: "u1",
                    orderIndex: 2,
                    title: "Arabica, Robusta & Varietals",
                    subtitle: "Why species and plant genetics shape every sip.",
                    estimatedMinutes: 4,
                    xpReward: 40,
                    iconName: "sparkles",
                    briefing: ConceptBriefing(
                        headline: "Species Sets the Baseline; Varietal Paints the Nuance",
                        summary: "Over 98% of the world's coffee comes from two botanical species: Coffea arabica (~60%) and Coffea canephora, commonly called Robusta (~40%). Just like wine grapes (Pinot Noir vs. Cabernet), Arabica splits into prized varietals such as Bourbon, Typica, SL28, Pacamara, and Gesha.",
                        keyTakeaways: [
                            "Arabica grows at higher elevations, holds ~60% more lipids and nearly twice the sugars of Robusta, yielding floral, fruity, nuanced cups.",
                            "Robusta has almost double the caffeine (a natural insect defense), heavy syrupy crema, and earthy dark-chocolate punch.",
                            "Iconic Arabica varietals: Gesha (jasmine & bergamot), SL28 (Kenyan blackcurrant), Bourbon (caramel sweetness), Caturra (crisp citrus)."
                        ],
                        baristaTip: "Classic Italian espresso blends often sneak 10–20% high-grade Robusta in for thick tiger-striped crema and punchy milk-cutting body.",
                        tastingExample: "A washed Panama Gesha tastes almost like jasmine iced tea with peach, whereas an Indonesian Robusta tastes like bittersweet dark cocoa and toasted nuts.",
                        diagram: nil,
                        labPresetMethod: nil
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u1_l2_q1",
                            lessonId: "u1_l2",
                            kind: .multipleChoice,
                            prompt: "Compared to Coffea arabica, why does Coffea canephora (Robusta) taste more bitter and resist lowland pests better?",
                            choices: [
                                "It contains nearly twice the caffeine and higher chlorogenic acid",
                                "It grows only above 2,200 meters in volcanic soil",
                                "It has double the sucrose and fruit lipids",
                                "It contains zero natural oils"
                            ],
                            correctIndex: 0,
                            hint: "Caffeine evolved in coffee plants as a natural chemical deterrent against insects.",
                            explanation: "Robusta packs roughly 2.2–2.7% caffeine (vs. ~1.2–1.5% in Arabica) plus more chlorogenic acids. That protects the hardy lowland plant from pests while producing a bold, earthy bitterness and dense crema."
                        ),
                        CoffeeQuestion(
                            id: "u1_l2_q2",
                            lessonId: "u1_l2",
                            kind: .multipleChoice,
                            prompt: "You see 'SL28' printed on a bag of Kenyan specialty coffee. What does 'SL28' refer to?",
                            choices: [
                                "A renowned Arabica varietal prized for blackcurrant and bright acidity",
                                "A roast curve reaching 28% development time",
                                "A shipping container grading code",
                                "A water mineral standard"
                            ],
                            correctIndex: 0,
                            hint: "It was selected in the 1930s by Scott Agricultural Laboratories in Kenya.",
                            explanation: "SL28 (Scott Agricultural Laboratories selection #28) is one of the world's most celebrated Arabica varietals, famous for juicy blackcurrant, grapefruit, and wine-like acidity."
                        ),
                        CoffeeQuestion(
                            id: "u1_l2_q3",
                            lessonId: "u1_l2",
                            kind: .multipleChoice,
                            prompt: "Which rare heirloom Arabica varietal—originally from Ethiopia and made legendary in Boquete, Panama—is famous for intense jasmine and bergamot aromatics?",
                            choices: [
                                "Gesha (Geisha)",
                                "Catimor",
                                "Liberica",
                                "Conilon"
                            ],
                            correctIndex: 0,
                            hint: "Named after the Gori Gesha forest in southwest Ethiopia.",
                            explanation: "Gesha (often spelled Geisha) skyrocketed to fame at the 2004 Best of Panama auction for its extraordinary jasmine blossom, bergamot tea, and white peach aromatics."
                        ),
                        CoffeeQuestion(
                            id: "u1_l2_q4",
                            lessonId: "u1_l2",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: '100% Arabica' on a supermarket bag guarantees it is high-scoring specialty coffee.",
                            choices: [
                                "Myth — Arabica is a species, not a quality grade; defects and stale roasting still ruin it",
                                "Fact — all Arabica beans automatically score above 80 points on the SCA scale"
                            ],
                            correctIndex: 0,
                            hint: "Just like 100% wine grapes can make either fine Burgundy or box wine.",
                            explanation: "Myth! Specialty coffee requires Arabica (or fine Robusta) graded 80+ points by certified Q-Graders with minimal defects. Commodity Arabica can still be defect-heavy or over-roasted."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u1_l3",
                    unitId: "u1",
                    orderIndex: 3,
                    title: "The Coffee Belt & Terroir",
                    subtitle: "How latitude, altitude, and soil write flavor into the bean.",
                    estimatedMinutes: 4,
                    xpReward: 45,
                    iconName: "globe.americas.fill",
                    briefing: ConceptBriefing(
                        headline: "Higher Altitude = Slower Ripening = Denser Flavor",
                        summary: "Coffee thrives in the 'Coffee Belt' between the Tropic of Cancer (23.5°N) and Tropic of Capricorn (23.5°S). Within this band, cool mountain nights above 1,400 meters slow down cherry maturation, giving the plant extra weeks to pack complex organic acids and sucrose into dense, high-grown seeds.",
                        keyTakeaways: [
                            "East Africa (Ethiopia, Kenya, Rwanda): bright floral, berry, and citrus aromatics.",
                            "Latin America (Colombia, Guatemala, Brazil): balanced milk chocolate, toasted nuts, and crisp caramel.",
                            "Asia-Pacific (Sumatra, Java, Papua New Guinea): full syrupy body, spice, cedar, and earthy cocoa."
                        ],
                        baristaTip: "Look for 'SHG' (Strictly High Grown) or elevation listed in meters (e.g., 1,850 masl) on specialty bags—higher-elevation beans are harder and often reward slightly hotter brew water.",
                        tastingExample: "A 2,000m Ethiopian Yirgacheffe shines with lemon blossom, while an 800m Brazilian Mogiana delivers smooth hazelnut and fudge.",
                        diagram: .coffeeBelt,
                        labPresetMethod: nil
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u1_l3_q1",
                            lessonId: "u1_l3",
                            kind: .multipleChoice,
                            prompt: "Why do high-elevation coffees (1,600–2,100 meters) generally taste brighter and more aromatically complex than low-elevation coffees?",
                            choices: [
                                "Cooler mountain temperatures slow cherry ripening, concentrating sugars and organic acids",
                                "Lower oxygen turns the beans dark brown on the branch",
                                "High-altitude farms never receive rainfall",
                                "Thin mountain air removes caffeine from the seed"
                            ],
                            correctIndex: 0,
                            hint: "Slow maturation lets the coffee plant invest more metabolic energy into each seed.",
                            explanation: "Cool nights at high altitude slow cherry development, producing dense, hard beans (SHG/SHB) rich in sucrose and malic/citric acids that translate into vibrant sweetness and acidity."
                        ),
                        CoffeeQuestion(
                            id: "u1_l3_q2",
                            lessonId: "u1_l3",
                            kind: .dialIn,
                            prompt: "A café guest says: 'I love tea-like coffee with bright jasmine, bergamot, and juicy berry notes—nothing smoky.' Which origin should you recommend first?",
                            scenarioBanner: "Guest Palate Request: Floral · Citrus · Delicate Body",
                            choices: [
                                "Washed Ethiopia (Yirgacheffe or Guji)",
                                "Wet-Hulled Sumatra Mandheling (Dark Roast)",
                                "Low-elevation Brazilian Robusta Blend",
                                "French Roast Viennese Espresso"
                            ],
                            correctIndex: 0,
                            hint: "Think of the birthplace of Arabica in East Africa.",
                            explanation: "High-grown washed Ethiopian coffees from Yirgacheffe or Guji are world-renowned for fragrant jasmine, bergamot citrus, and delicate tea-like elegance."
                        ),
                        CoffeeQuestion(
                            id: "u1_l3_q3",
                            lessonId: "u1_l3",
                            kind: .multipleChoice,
                            prompt: "Which classic regional profile best describes traditional Brazilian Cerrado or Sul de Minas coffees?",
                            choices: [
                                "Low acidity, creamy chocolate, roasted peanut/hazelnut, and caramel sweetness",
                                "Sparkling tomato-like savory acidity and blackcurrant",
                                "Intense forest floor, cedar, and clove spice",
                                "Pronounced jasmine blossom and green tea"
                            ],
                            correctIndex: 0,
                            hint: "Brazil is the backbone of countless smooth espresso blends.",
                            explanation: "Brazil's rolling plateaus (800–1,300m) and natural/pulped-natural processing yield comforting nutty, milk-chocolate, low-acid cups that anchor espresso blends worldwide."
                        ),
                        CoffeeQuestion(
                            id: "u1_l3_q4",
                            lessonId: "u1_l3",
                            kind: .multipleChoice,
                            prompt: "What does 'Single-Origin' mean compared to a 'Blend'?",
                            choices: [
                                "Beans harvested from one specific country, region, or farm to showcase its unique terroir",
                                "Coffee brewed only using a single-cup pour-over cone",
                                "A bag containing only one type of roast level",
                                "Coffee processed without any water"
                            ],
                            correctIndex: 0,
                            hint: "Roasters use blends for year-round consistency and single-origins for seasonal character.",
                            explanation: "Single-origin coffees spotlight the distinct terroir of one region, cooperative, or micro-lot farm, while blends combine multiple origins for year-round balance and consistency."
                        )
                    ]
                )
            ]
        ),

        // MARK: Unit 2 — Harvest & Processing Methods
        CoffeeUnit(
            id: "u2",
            number: 2,
            title: "Harvest & Processing",
            subtitle: "How Washed, Natural, Honey, and Anaerobic methods transform taste.",
            accentHex: 0xB8434A,
            iconName: "sun.max.fill",
            lessons: [
                CoffeeLesson(
                    id: "u2_l1",
                    unitId: "u2",
                    orderIndex: 1,
                    title: "Washed (Wet) Process",
                    subtitle: "Precision fermentation for crystal-clear terroir and sparkling acidity.",
                    estimatedMinutes: 4,
                    xpReward: 45,
                    iconName: "drop.fill",
                    briefing: ConceptBriefing(
                        headline: "Removing the Fruit to Spotlight the Seed",
                        summary: "In the Washed (wet) process, freshly picked cherries are depulped right away, leaving the mucilage-coated parchment to ferment in water tanks for 12–48 hours. Once microbes dissolve the sticky mucilage, the beans are washed clean and dried on patios or raised African beds down to ~11% moisture.",
                        keyTakeaways: [
                            "Produces the cleanest, most transparent taste of origin and varietal.",
                            "Highlights crisp citrus, floral aromatics, and lively malic/citric acidity.",
                            "Requires abundant clean water and disciplined fermentation timing to avoid sour over-fermentation."
                        ],
                        baristaTip: "When learning to recognize country terroir (like Kenya vs. Guatemala), taste Washed coffees side by side—there's no heavy fruit-drying overlay masking the bean.",
                        tastingExample: "Washed Kenyan AA undergoes a signature 72-hour 'double-washed' soak that yields electric grapefruit and blackcurrant clarity.",
                        diagram: .processingComparison,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u2_l1_q1",
                            lessonId: "u2_l1",
                            kind: .multipleChoice,
                            prompt: "In the Washed process, what is the primary purpose of placing depulped coffee into fermentation tanks before washing?",
                            choices: [
                                "To break down and loosen the sticky mucilage layer so it rinses cleanly off the parchment",
                                "To roast the green beans slightly using warm water",
                                "To infuse artificial berry syrups into the bean",
                                "To increase the bean's moisture to 50% for shipping"
                            ],
                            correctIndex: 0,
                            hint: "Mucilage is too slippery and bonded to simply scrub off right after depulping.",
                            explanation: "Controlled microbial fermentation breaks down pectin in the sticky mucilage so it can be washed cleanly away, leaving clean parchment ready for drying."
                        ),
                        CoffeeQuestion(
                            id: "u2_l1_q2",
                            lessonId: "u2_l1",
                            kind: .sequenceOrder,
                            prompt: "Arrange the core steps of the Washed coffee process in chronological order:",
                            expectedSequence: ["Depulp Cherries", "Ferment Mucilage", "Wash Clean", "Dry to ~11%"],
                            hint: "Fruit comes off first; drying happens only after the parchment is clean.",
                            explanation: "Washed coffee flows: Harvest → Depulp → Ferment Mucilage → Wash Clean → Dry to ~10.5–11.5% moisture → Hull parchment before export."
                        ),
                        CoffeeQuestion(
                            id: "u2_l1_q3",
                            lessonId: "u2_l1",
                            kind: .multipleChoice,
                            prompt: "Which cup characteristic is MOST strongly associated with a cleanly executed Washed coffee?",
                            choices: [
                                "High clarity, crisp acidity, and pure varietal/terroir expression",
                                "Heavy boozy wine funk and dried raisin jam",
                                "Thick earthy muddiness with zero acidity",
                                "Smoky charcoal aroma"
                            ],
                            correctIndex: 0,
                            hint: "Without fruit drying on the seed, nothing covers up the bean's intrinsic character.",
                            explanation: "Washed coffees are celebrated for sparkling clarity, clean finish, and unmistakable expression of soil, elevation, and varietal."
                        ),
                        CoffeeQuestion(
                            id: "u2_l1_q4",
                            lessonId: "u2_l1",
                            kind: .multipleChoice,
                            prompt: "Why must green coffee be dried carefully down to roughly 10.5%–11.5% moisture before storage and export?",
                            choices: [
                                "Too much moisture invites mold and off-flavors; too little causes brittle, faded-tasting beans",
                                "Green beans will explode in shipping containers if moisture is below 25%",
                                "Roasters can only roast coffee that has 0% moisture",
                                "Customs laws forbid shipping beans lighter than 100 grams"
                            ],
                            correctIndex: 0,
                            hint: "Water activity determines microbial stability and shelf life.",
                            explanation: "The 10.5–11.5% moisture window stabilizes water activity so beans stay fresh across ocean transit without growing mold or going papery."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u2_l2",
                    unitId: "u2",
                    orderIndex: 2,
                    title: "Natural & Honey Processes",
                    subtitle: "Sun-dried fruit sweetness, berry bombs, and golden mucilage.",
                    estimatedMinutes: 4,
                    xpReward: 45,
                    iconName: "sun.haze.fill",
                    briefing: ConceptBriefing(
                        headline: "Drying Inside the Fruit Changes Everything",
                        summary: "In the Natural (dry) process—the oldest method on earth—whole coffee cherries dry intact under the sun for 2–4 weeks, turned constantly so the seed absorbs fruity, wine-like aromatics from the drying berry. Honey process sits right in the middle: the skin is removed, but sticky golden mucilage stays on during drying.",
                        keyTakeaways: [
                            "Natural Process: intense blueberry, strawberry jam, tropical fruit, heavy syrupy body, lower crispness.",
                            "Honey Process (White → Yellow → Red → Black): named after the color of drying sticky mucilage, NOT actual bee honey!",
                            "More mucilage left + slower shaded drying (Black Honey) = deeper fruit jam and richer body."
                        ],
                        baristaTip: "Natural-process beans are more porous and brittle after roasting—try grinding slightly coarser or lowering water temp by 1–2°C if a Natural pour-over tastes overly boozy or muddled.",
                        tastingExample: "A Natural Ethiopian Guji often smells unmistakably like fresh blueberry muffins the second you grind it!",
                        diagram: nil,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u2_l2_q1",
                            lessonId: "u2_l2",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: 'Honey-processed coffee' gets its name because farmers coat the drying beans in local bee honey.",
                            choices: [
                                "Myth — it refers to the sticky, honey-like coffee fruit mucilage left on the bean while drying",
                                "Fact — Costa Rican farms glaze parchment in raw wildflower honey"
                            ],
                            correctIndex: 0,
                            hint: "In Spanish, coffee mucilage is literally called 'miel' (honey).",
                            explanation: "Myth! No bee honey is ever added. 'Miel' (honey) describes the golden, sticky pectin-rich fruit mucilage left on the parchment during sun drying."
                        ),
                        CoffeeQuestion(
                            id: "u2_l2_q2",
                            lessonId: "u2_l2",
                            kind: .multipleChoice,
                            prompt: "Between Yellow Honey and Black Honey coffees from the same farm, what creates the richer, jammy character of Black Honey?",
                            choices: [
                                "Nearly 100% of the mucilage is left intact and dried slowly with less turning and more shade",
                                "Black Honey beans are roasted twice as dark at the farm",
                                "Black Honey is soaked in black tea before hulling",
                                "Black Honey removes all mucilage with high-pressure water"
                            ],
                            correctIndex: 0,
                            hint: "Think about how slowly caramelizing fruit sugars darken on drying beds.",
                            explanation: "Black Honey retains maximum mucilage and dries slowly under shade or thicker layers, allowing deeper sugar fermentation and darker caramelized mucilage—yielding intense jammy sweetness."
                        ),
                        CoffeeQuestion(
                            id: "u2_l2_q3",
                            lessonId: "u2_l2",
                            kind: .dialIn,
                            prompt: "A guest says: 'I want an iced filter coffee that tastes like ripe strawberry jam and tropical fruit punch!' Which processing method hits the bullseye?",
                            scenarioBanner: "Guest Request: Jammy Berry · Big Fruit Aroma · Syrupy Sweetness",
                            choices: [
                                "Natural-processed Ethiopia or Colombia",
                                "Double-washed light-bodied Peruvian coffee",
                                "Swiss Water Decaf Italian Dark Roast",
                                "Unroasted green coffee infusion"
                            ],
                            correctIndex: 0,
                            hint: "Whole-cherry sun drying infuses explosive ripe berry aromatics.",
                            explanation: "Natural-processed coffees dry inside the whole sweet cherry, creating unmistakable blueberry, strawberry jam, and lush tropical fruit aromatics."
                        ),
                        CoffeeQuestion(
                            id: "u2_l2_q4",
                            lessonId: "u2_l2",
                            kind: .multipleChoice,
                            prompt: "What major risk do farmers watch closely when drying Natural-process cherries on raised beds?",
                            choices: [
                                "Uneven drying, mold, or uncontrolled sour over-fermentation if cherries aren't turned frequently",
                                "The cherries freezing solid at midday",
                                "All caffeine evaporating into the air",
                                "The parchment turning into metal"
                            ],
                            correctIndex: 0,
                            hint: "Whole wet fruit holds a lot of moisture and sugar.",
                            explanation: "Because whole cherries trap moisture and sugar, farmers rake them every few hours on raised mesh beds for airflow so they dry evenly without molding or developing vinegary defects."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u2_l3",
                    unitId: "u2",
                    orderIndex: 3,
                    title: "Anaerobic & Wet-Hulled Crafts",
                    subtitle: "Oxygen-free fermentation, Indonesian Giling Basah, and green defects.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "testtube.2",
                    briefing: ConceptBriefing(
                        headline: "Modern Fermentation & Regional Traditions",
                        summary: "Today's producers experiment like winemakers. In Anaerobic Fermentation, cherries or depulped beans ferment inside sealed, oxygen-free tanks with one-way CO₂ valves, creating wild cinnamon, passionfruit, and winey esters. Meanwhile, Sumatra's traditional Wet-Hulling (Giling Basah) removes parchment while beans are still damp (~30% moisture), producing its famous heavy earthy body.",
                        keyTakeaways: [
                            "Anaerobic & Carbonic Maceration borrow directly from natural winemaking to amplify lactic sweetness and spice.",
                            "Wet-Hulling (Giling Basah) gives Sumatran coffees low acidity, dark cocoa, cedar, and herbal body.",
                            "Primary defects (black beans, sour beans, mold, insect damage) can ruin an entire batch if not sorted out."
                        ],
                        baristaTip: "Anaerobic coffees extract super fast! If an anaerobic pour-over tastes overwhelmingly funky or winey, drop water temp to ~90°C and shorten contact time.",
                        tastingExample: "A Colombia Anaerobic Natural can burst with spiced cinnamon apple and passionfruit, while Sumatra Mandheling wraps your palate in dark chocolate and cedar.",
                        diagram: nil,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u2_l3_q1",
                            lessonId: "u2_l3",
                            kind: .multipleChoice,
                            prompt: "What defines an 'Anaerobic Fermentation' coffee process?",
                            choices: [
                                "Fermenting coffee inside sealed, oxygen-free tanks fitted with pressure valves to guide specific microbes",
                                "Drying coffee indoors with industrial air conditioners only",
                                "Roasting coffee inside a vacuum chamber without heat",
                                "Washing coffee with carbonated sparkling water"
                            ],
                            correctIndex: 0,
                            hint: "'An-aerobic' literally means without oxygen.",
                            explanation: "Sealing cherries or mucilage in oxygen-free tanks shifts microbial activity toward lactic acid bacteria and yeasts, generating vibrant cinnamon, stone fruit, and creamy wine-like profiles."
                        ),
                        CoffeeQuestion(
                            id: "u2_l3_q2",
                            lessonId: "u2_l3",
                            kind: .multipleChoice,
                            prompt: "Which Indonesian processing tradition removes the parchment layer early while the bean is still ~30% moisture, giving Sumatra its signature heavy body and earthy spice?",
                            choices: [
                                "Wet-Hulling (Giling Basah)",
                                "Carbonic Maceration",
                                "Swiss Water Process",
                                "Double-Washed Soaking"
                            ],
                            correctIndex: 0,
                            hint: "Designed to cope with Sumatra's humid, rainy climate.",
                            explanation: "Giling Basah ('wet grinding' / wet-hulling) accelerates drying in humid tropical weather and gives Sumatran beans their bluish-green raw color and full-bodied, spicy, low-acid cup."
                        ),
                        CoffeeQuestion(
                            id: "u2_l3_q3",
                            lessonId: "u2_l3",
                            kind: .multipleChoice,
                            prompt: "How does the Swiss Water Process decaffeinate coffee without chemical solvents?",
                            choices: [
                                "Using green coffee extract saturated with flavor compounds plus activated carbon filters that trap only caffeine",
                                "Boiling roasted beans for 10 hours until all flavor and caffeine vanish",
                                "Freezing beans with liquid nitrogen so caffeine shatters",
                                "Using ethyl acetate extracted from petroleum"
                            ],
                            correctIndex: 0,
                            hint: "Osmosis pulls caffeine out while keeping flavor molecules in equilibrium.",
                            explanation: "Swiss Water uses Green Coffee Extract (water already saturated with coffee's flavor solids, minus caffeine) so osmosis selectively removes 99.9% of caffeine while preserving origin flavor."
                        ),
                        CoffeeQuestion(
                            id: "u2_l3_q4",
                            lessonId: "u2_l3",
                            kind: .multipleChoice,
                            prompt: "On a specialty grading table, why is even ONE 'full black' or 'stinker' defect bean taken so seriously?",
                            choices: [
                                "A single severe defect bean can taint an entire cup with harsh ash, rotten fruit, or medicinal bitterness",
                                "Black beans contain twice the normal weight and break scales",
                                "They refuse to absorb hot water during brewing",
                                "They turn the brew water bright red"
                            ],
                            correctIndex: 0,
                            hint: "In Q-Grading, specialty lots allow ZERO Category 1 primary defects in a 350g sample.",
                            explanation: "Just one badly fermented or moldy defect bean releases potent off-flavors that can ruin an entire pot—which is why top producers hand-sort beans multiple times."
                        )
                    ]
                )
            ]
        ),

        // MARK: Unit 3 — Roasting Science & Flavor Development
        CoffeeUnit(
            id: "u3",
            number: 3,
            title: "Roasting Science",
            subtitle: "Maillard chemistry, First Crack, roast curves, and degassing.",
            accentHex: 0x8B522E,
            iconName: "flame.fill",
            lessons: [
                CoffeeLesson(
                    id: "u3_l1",
                    unitId: "u3",
                    orderIndex: 1,
                    title: "Maillard & First Crack",
                    subtitle: "How green grass-scented seeds transform into 800+ aromatic compounds.",
                    estimatedMinutes: 5,
                    xpReward: 50,
                    iconName: "chart.xyaxis.line",
                    briefing: ConceptBriefing(
                        headline: "Roasting Is Controlled Thermal Chemistry",
                        summary: "Raw green coffee smells like hay and peas. Inside a hot roaster, beans move through three decisive phases: Drying (evaporating moisture up to ~150°C), Maillard Browning (amino acids + sugars create nutty, toasted, cocoa aromatics), and Development after First Crack (~196°C), when internal steam pops the bean open like popcorn.",
                        keyTakeaways: [
                            "Maillard Reaction (~150–195°C): builds savory sweetness, body, and hundreds of aromatic molecules.",
                            "Caramelization (~170–205°C): breaks down sucrose into sweet caramel, toffee, and eventually bittersweet compounds.",
                            "First Crack (~196°C): an audible snap as steam bursts the bean's cell walls—marking the official start of drinkable light roast."
                        ],
                        baristaTip: "Roasters track 'DTR' (Development Time Ratio)—the percentage of total roast time spent after First Crack. Filter roasts often aim for 14–20% DTR for sweetness without losing clarity.",
                        tastingExample: "Drop a roast too early before First Crack and it tastes grassy/underdeveloped; develop cleanly for 90 seconds after First Crack and vibrant peach sweetness blooms.",
                        diagram: .roastCurve,
                        labPresetMethod: nil
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u3_l1_q1",
                            lessonId: "u3_l1",
                            kind: .multipleChoice,
                            prompt: "What causes the audible popping sound known as 'First Crack' around 196°C (385°F) during roasting?",
                            choices: [
                                "Built-up steam and CO₂ pressure inside the bean bursts the cellular wall, expanding the bean",
                                "The roaster drum metal snapping from extreme heat",
                                "Surface oils igniting into open flame",
                                "Caffeine crystals shattering at boiling point"
                            ],
                            correctIndex: 0,
                            hint: "Think of why popcorn pops when heated.",
                            explanation: "First Crack is a physical exothermic release of trapped water vapor and CO₂ splitting the bean open—the bean roughly doubles in volume and loses ~12–18% of its weight."
                        ),
                        CoffeeQuestion(
                            id: "u3_l1_q2",
                            lessonId: "u3_l1",
                            kind: .multipleChoice,
                            prompt: "Which chemical reaction between amino acids and reducing sugars starting around 150°C creates coffee's rich toasted, nutty, and cocoa aromatics?",
                            choices: [
                                "The Maillard reaction",
                                "Photosynthesis",
                                "Electrolysis",
                                "Pasteurization"
                            ],
                            correctIndex: 0,
                            hint: "It's the exact same browning reaction that makes bread crust and seared steak smell incredible.",
                            explanation: "The Maillard reaction generates hundreds of volatile aroma compounds and melanoidins (which give coffee its brown color and mouthfeel)."
                        ),
                        CoffeeQuestion(
                            id: "u3_l1_q3",
                            lessonId: "u3_l1",
                            kind: .sequenceOrder,
                            prompt: "Order the major milestones of a specialty coffee roast from start to finish:",
                            expectedSequence: ["Drying Phase", "Maillard Browning", "First Crack", "Development & Drop"],
                            hint: "Water must leave before browning accelerates, and cracking comes before the final drop into the cooling tray.",
                            explanation: "Every roast progresses: Drying Phase → Maillard Browning (yellow to cinnamon) → First Crack (~196°C) → Development & Drop into the cooling tray."
                        ),
                        CoffeeQuestion(
                            id: "u3_l1_q4",
                            lessonId: "u3_l1",
                            kind: .multipleChoice,
                            prompt: "What happens if a roaster pushes beans all the way into 'Second Crack' (~224°C)?",
                            choices: [
                                "Brittle woody cellulose fractures, oils migrate to the shiny surface, and smoky roast bitterness overtakes origin notes",
                                "The coffee becomes fruitier and lighter in color",
                                "Acidity doubles while bitterness drops to zero",
                                "The beans shrink back to green size"
                            ],
                            correctIndex: 0,
                            hint: "Think of glossy dark French Roast beans.",
                            explanation: "Second Crack fractures the bean's cellulose matrix, pushing oils to the surface and creating dark-roast flavors of bittersweet chocolate, spice, and smoke."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u3_l2",
                    unitId: "u3",
                    orderIndex: 2,
                    title: "Light, Medium & Dark Profiles",
                    subtitle: "Balancing origin character, sweetness, solubility, and caffeine myths.",
                    estimatedMinutes: 4,
                    xpReward: 45,
                    iconName: "circle.lefthalf.filled",
                    briefing: ConceptBriefing(
                        headline: "Roast Level Is a Trade-Off Between Origin & Roast Flavor",
                        summary: "As coffee roasts darker, two opposing shifts occur: delicate origin-driven floral/fruity acids gradually break down, while caramelized body, solubility, and bittersweet roast aromatics climb. Understanding roast porosity also unlocks better brewing: dark roasts dissolve much faster than dense light roasts!",
                        keyTakeaways: [
                            "Light Roast: dry matte surface, dense bean, maximum origin terroir & bright acidity—needs hotter water (93–96°C).",
                            "Medium Roast: warm chestnut brown, peak caramel sweetness & balanced chocolate/citrus harmony.",
                            "Dark Roast: glossy oily surface, fragile porous bean, bold bittersweet cocoa—brew cooler (86–90°C) to curb ashiness."
                        ],
                        baristaTip: "Because dark roasts are super porous and soluble, dropping brew water temperature from 95°C down to 88°C transforms a harsh dark roast into velvety dark chocolate!",
                        tastingExample: "The exact same Colombian bean tastes like juicy red apple at Light roast, caramel milk chocolate at Medium, and smoky espresso bittersweet fudge at Dark.",
                        diagram: nil,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u3_l2_q1",
                            lessonId: "u3_l2",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: Dark roast coffee contains dramatically more caffeine than light roast coffee because it tastes stronger.",
                            choices: [
                                "Myth — caffeine is heat-stable; bean for bean they are nearly identical (and light roasts are denser per scoop!)",
                                "Fact — roasting longer creates extra caffeine molecules inside the bean"
                            ],
                            correctIndex: 0,
                            hint: "Bitterness and smoky flavor are NOT the same thing as caffeine content.",
                            explanation: "Myth! Caffeine barely degrades at roasting temperatures (~200–230°C). By bean count they're equal; by volume (a scoop) light roast actually has slightly MORE caffeine because beans are smaller and denser; by weight (grams) dark roast has a tiny edge since it lost more water."
                        ),
                        CoffeeQuestion(
                            id: "u3_l2_q2",
                            lessonId: "u3_l2",
                            kind: .dialIn,
                            prompt: "You switch from a dense light-roast Ethiopian bean to an oily dark-roast Italian blend on your V60. How should you adjust water temperature?",
                            scenarioBanner: "Bean Change: Light Roast (95°C) → Dark Roast",
                            choices: [
                                "Lower water temperature to ~86–90°C because dark roasts are porous and extract very quickly",
                                "Boil water hotter to 100°C to force oils out",
                                "Double the brew time to 6 minutes",
                                "Grind as fine as Turkish powder"
                            ],
                            correctIndex: 0,
                            hint: "Darker roasts are far more brittle and soluble than dense light roasts.",
                            explanation: "Dark roasts have fractured cell walls that surrender bitter compounds rapidly at high heat. Cooler water (~86–90°C) keeps them sweet, chocolatey, and smooth."
                        ),
                        CoffeeQuestion(
                            id: "u3_l2_q3",
                            lessonId: "u3_l2",
                            kind: .multipleChoice,
                            prompt: "Why do dark-roasted coffee beans often look shiny and oily in the bag?",
                            choices: [
                                "Prolonged heat fractures internal cell structures, allowing natural coffee lipids to migrate to the surface",
                                "Roasters spray vegetable oil onto dark roasts for shine",
                                "Dark roasts absorb humidity from the air",
                                "Water condensation forms after Second Crack"
                            ],
                            correctIndex: 0,
                            hint: "Coffee seeds naturally contain 10–17% lipids locked inside intact cells.",
                            explanation: "As roasting passes Second Crack, fragile cell walls rupture and natural internal lipids rise to the surface—which also makes dark roasts go rancid faster if exposed to oxygen."
                        ),
                        CoffeeQuestion(
                            id: "u3_l2_q4",
                            lessonId: "u3_l2",
                            kind: .multipleChoice,
                            prompt: "What does 'Omni-Roast' mean on a modern specialty coffee bag?",
                            choices: [
                                "A balanced light-to-medium profile crafted to taste great both as filter pour-over and modern espresso",
                                "A blend containing beans from all 7 continents",
                                "A roast mixed equally from light and burnt beans",
                                "Coffee roasted exclusively for cold brew"
                            ],
                            correctIndex: 0,
                            hint: "Many third-wave roasters design one versatile curve instead of separating 'filter' and 'espresso' bags.",
                            explanation: "An omni-roast targets sweet, clean development so the same bag pulls vibrant modern espresso and brews crisp pour-over effortlessly."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u3_l3",
                    unitId: "u3",
                    orderIndex: 3,
                    title: "Degassing, Freshness & Storage",
                    subtitle: "Why 'roasted today' isn't always best, and how to fight coffee's 4 enemies.",
                    estimatedMinutes: 4,
                    xpReward: 45,
                    iconName: "clock.arrow.circlepath",
                    briefing: ConceptBriefing(
                        headline: "Rest Your Beans, Then Grind Right Before Brewing",
                        summary: "Freshly roasted coffee traps huge amounts of CO₂ gas inside its pores. Brewing beans 12 hours off-roast causes violent bubbling ('bloom') that repels water and tastes metallic or gassy—especially in espresso! Let filter beans rest 4–7 days (and espresso 7–14 days) before peak enjoyment.",
                        keyTakeaways: [
                            "Coffee's 4 Enemies: Oxygen, Light, Heat, and Moisture.",
                            "Once ground, coffee loses a huge share of volatile aromatics within 15–30 minutes—always grind right before brewing!",
                            "Store whole beans in an opaque, airtight valve bag at cool room temperature (skip the humid daily-opened fridge!)."
                        ],
                        baristaTip: "That tiny round button on specialty coffee bags is a one-way degassing valve—it lets CO₂ escape without letting staling oxygen back in.",
                        tastingExample: "Pulling an espresso shot on Day 2 off-roast creates frothy pale foam that collapses fast and tastes harsh; on Day 10 the exact same bean pours like warm honey.",
                        diagram: nil,
                        labPresetMethod: .espresso
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u3_l3_q1",
                            lessonId: "u3_l3",
                            kind: .multipleChoice,
                            prompt: "What is the purpose of the small circular one-way valve embedded in most specialty coffee bags?",
                            choices: [
                                "It lets trapped CO₂ gas escape after roasting while blocking staling oxygen from entering",
                                "It is purely a scratch-and-sniff vent for supermarket shoppers",
                                "It sprays nitrogen into the bag when squeezed",
                                "It filters coffee dust during shipping"
                            ],
                            correctIndex: 0,
                            hint: "Without it, freshly roasted bags would puff up like balloons and burst.",
                            explanation: "Roasted beans release CO₂ for weeks. The one-way valve vents outward gas pressure while keeping oxygen—coffee's #1 staling enemy—out."
                        ),
                        CoffeeQuestion(
                            id: "u3_l3_q2",
                            lessonId: "u3_l3",
                            kind: .dialIn,
                            prompt: "Your friend proudly brews an espresso with beans roasted just 12 hours ago. The shot foams wildly, runs unevenly, and tastes sharp and fizzy. Why?",
                            scenarioBanner: "Bean Age: 12 Hours Off-Roast · Massive Frothy Crema",
                            choices: [
                                "Excess trapped CO₂ hasn't degassed yet, repelling brew water and creating unstable channeling",
                                "The beans are already completely stale and expired",
                                "The water didn't have enough carbonation",
                                "The espresso basket had too few holes"
                            ],
                            correctIndex: 0,
                            hint: "Espresso's 9 bars of pressure amplify trapped gas.",
                            explanation: "Ultra-fresh beans are packed with CO₂ that pushes back against brew water and tastes carbonated/sharp. Resting espresso beans 7–14 days produces sweet, stable extractions."
                        ),
                        CoffeeQuestion(
                            id: "u3_l3_q3",
                            lessonId: "u3_l3",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: Storing your daily bag of coffee beans in the refrigerator keeps it fresher longer.",
                            choices: [
                                "Myth — daily condensation moisture and fridge food odors rapidly degrade roasted beans",
                                "Fact — cold damp air preserves aromatic coffee oils"
                            ],
                            correctIndex: 0,
                            hint: "Think about what happens to cold beans when you open them in a warm kitchen every morning.",
                            explanation: "Myth! Taking cold beans in and out of a fridge causes moisture condensation and odor absorption. Keep daily beans in an opaque airtight container at cool room temperature (or freeze vacuum-sealed single-dose portions untouched until thawing)."
                        ),
                        CoffeeQuestion(
                            id: "u3_l3_q4",
                            lessonId: "u3_l3",
                            kind: .multipleChoice,
                            prompt: "Which single home upgrade improves flavor freshness more than almost anything else?",
                            choices: [
                                "Grinding whole beans immediately before brewing with a burr grinder",
                                "Buying pre-ground coffee in a clear glass jar",
                                "Storing coffee next to the stove so it stays warm",
                                "Pre-grinding a full month's supply on Sunday"
                            ],
                            correctIndex: 0,
                            hint: "Grinding increases surface area exponentially, accelerating oxidation.",
                            explanation: "Grinding shatters cells and exposes massive surface area to oxygen. Grinding fresh right before brewing locks in delicate floral and sweet aromatics."
                        )
                    ]
                )
            ]
        ),

        // MARK: Unit 4 — Grinding, Water & Extraction Physics
        CoffeeUnit(
            id: "u4",
            number: 4,
            title: "Extraction Physics",
            subtitle: "Burr grinders, Extraction Yield, TDS strength, and water chemistry.",
            accentHex: 0x3D6B82,
            iconName: "slider.horizontal.3",
            lessons: [
                CoffeeLesson(
                    id: "u4_l1",
                    unitId: "u4",
                    orderIndex: 1,
                    title: "Burr Grinders & Particle Size",
                    subtitle: "Why grind uniformity is the secret foundation of sweet coffee.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "gearshape.2.fill",
                    briefing: ConceptBriefing(
                        headline: "Surface Area Controls Extraction Speed",
                        summary: "Coffee brewing is simply dissolving flavorful solids from roasted grounds into water. Smaller particles have vastly more surface area and extract faster—and slow down water flow. Blade grinders chop beans unevenly into boulders (sour) and dust 'fines' (bitter) simultaneously, whereas Burr grinders crush beans between calibrated steel or ceramic burrs for uniform particle size.",
                        keyTakeaways: [
                            "Finer grind = larger surface area + slower flow = MORE extraction.",
                            "Coarser grind = less surface area + faster flow = LESS extraction.",
                            "Excess 'fines' (microscopic coffee dust) clog paper filters, stall pour-overs, and create muddy astringency."
                        ],
                        baristaTip: "Flat burrs typically produce ultra-uniform grinds with sparkling clarity; conical burrs create a slightly wider distribution that emphasizes classic sweet body.",
                        tastingExample: "Switching from a $20 blade chopper to an entry-level conical burr hand grinder is the single biggest taste leap in home coffee.",
                        diagram: .grindSpectrum,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u4_l1_q1",
                            lessonId: "u4_l1",
                            kind: .multipleChoice,
                            prompt: "Why does a blade grinder often produce a cup that tastes simultaneously sour AND harsh/bitter?",
                            choices: [
                                "Uneven chopping creates large boulders (under-extracted sour) alongside powdery fines (over-extracted bitter) in the same brew",
                                "Metal blades magnetize the caffeine molecules",
                                "Blade grinders only work with dark-roast beans",
                                "Spinning blades remove water from the kettle"
                            ],
                            correctIndex: 0,
                            hint: "Big chunks and fine dust extract at completely different rates.",
                            explanation: "Without a fixed burr gap, spinning blades smash some fragments into dusty fines (which over-extract quickly) while leaving huge boulders (which barely extract at all)."
                        ),
                        CoffeeQuestion(
                            id: "u4_l1_q2",
                            lessonId: "u4_l1",
                            kind: .sequenceOrder,
                            prompt: "Sort these brewing methods from FINEST grind to COARSEST grind:",
                            expectedSequence: ["Espresso", "V60 Pour-Over", "French Press", "Cold Brew"],
                            hint: "Short, high-pressure brews need fine particles; long immersion brews need coarse chunks.",
                            explanation: "Grind size grows with contact time: Espresso (Fine, ~25–30s) → V60 (Medium-Fine, ~3 min) → French Press (Coarse, ~4–5 min) → Cold Brew (Extra Coarse, 12–16 hrs)."
                        ),
                        CoffeeQuestion(
                            id: "u4_l1_q3",
                            lessonId: "u4_l1",
                            kind: .dialIn,
                            prompt: "Your V60 pour-over choked and took 4 minutes 45 seconds to drain, tasting dry, hollow, and harshly bitter. What is your first adjustment?",
                            scenarioBanner: "V60 Drawdown: 4:45 (Slow) · Taste: Dry & Bitter",
                            choices: [
                                "Grind coarser to open up flow and reduce extraction",
                                "Grind much finer to slow water down further",
                                "Use boiling water and stir vigorously for 2 minutes",
                                "Keep the same grind and double the coffee dose"
                            ],
                            correctIndex: 0,
                            hint: "A stalled filter bed means fine particles are restricting flow and over-extracting.",
                            explanation: "Grinding coarser reduces resistance and surface area, bringing drawdown back into the ~2:45–3:15 sweet spot and eliminating bitter astringency."
                        ),
                        CoffeeQuestion(
                            id: "u4_l1_q4",
                            lessonId: "u4_l1",
                            kind: .multipleChoice,
                            prompt: "What are 'fines' in coffee grinding terminology?",
                            choices: [
                                "Microscopic powdery coffee particles under ~100 microns that extract rapidly and can clog filters",
                                "Premium Grade-1 Ethiopian beans",
                                "Extra fees charged for oat milk",
                                "Large intact half-beans missed by the grinder"
                            ],
                            correctIndex: 0,
                            hint: "Every grinder produces some dust, even high-end burrs—minimizing excess dust increases clarity.",
                            explanation: "Fines are ultra-small dust particles created when brittle roasted beans fracture. Too many fines migrate to the filter bottom, causing stalling and bitter dryness."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u4_l2",
                    unitId: "u4",
                    orderIndex: 2,
                    title: "Extraction Yield & Brew Ratios",
                    subtitle: "Separating Extraction (flavor balance) from Strength (concentration).",
                    estimatedMinutes: 5,
                    xpReward: 55,
                    iconName: "scalemass.fill",
                    briefing: ConceptBriefing(
                        headline: "Flavor Compounds Dissolve in a Predictable Order",
                        summary: "Only about 30% of roasted coffee is soluble in water, and you DON'T want all of it! First come bright fruit acids and salts (early = sour), next come complex caramelized sugars (middle = sweet spot, ~18–22% Extraction Yield), and last come heavy dry bitter tannins (late = bitter/astringent). Meanwhile, Strength (TDS %) simply measures concentration—controlled mainly by your coffee-to-water Brew Ratio.",
                        keyTakeaways: [
                            "Extraction Yield (EY %): how much of the dry bean dissolved. Sweet spot is typically 18%–22%.",
                            "Strength (TDS %): how concentrated the liquid is (~1.2–1.45% for filter; ~8–11% for espresso).",
                            "Golden Filter Ratio: 1:15 to 1:17 (e.g., 15g coffee : 240g water). Always weigh by grams, never scoops!"
                        ],
                        baristaTip: "Strong ≠ Bitter! A well-extracted 1:14 filter brew tastes intensely sweet and syrupy, whereas an over-extracted 1:18 brew tastes weak, thin, AND dryly bitter.",
                        tastingExample: "Using a $15 digital kitchen scale to hit 15.0g coffee : 240g water immediately makes Tuesday's cup taste just as delicious as Monday's.",
                        diagram: .extractionCompass,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u4_l2_q1",
                            lessonId: "u4_l2",
                            kind: .sequenceOrder,
                            prompt: "In what order do soluble flavor compounds predominantly extract out of coffee grounds?",
                            expectedSequence: ["Acids & Salts", "Sweet Sugars", "Bitter Tannins"],
                            hint: "Under-extracted coffee tastes sour; ideal tastes sweet; over-extracted tastes dry and bitter.",
                            explanation: "Fast-dissolving organic acids extract first, caramel sweetness builds in the 18–22% sweet spot, and slow-dissolving bitter/astringent plant compounds follow last."
                        ),
                        CoffeeQuestion(
                            id: "u4_l2_q2",
                            lessonId: "u4_l2",
                            kind: .multipleChoice,
                            prompt: "You want to brew a classic 1:16 pour-over using 18 grams of coffee. How many grams of water should you pour?",
                            choices: [
                                "288 grams",
                                "180 grams",
                                "360 grams",
                                "160 grams"
                            ],
                            correctIndex: 0,
                            hint: "Multiply coffee dose (18g) × ratio (16).",
                            explanation: "18g × 16 = 288g of water. Weighing both dose and water in grams is effortless since 1 gram of water equals 1 milliliter."
                        ),
                        CoffeeQuestion(
                            id: "u4_l2_q3",
                            lessonId: "u4_l2",
                            kind: .dialIn,
                            prompt: "Your pour-over tastes sweet and well-balanced with zero sourness or harsh bitterness—it just feels a bit too intense/heavy for your morning palate. What should you change?",
                            scenarioBanner: "Flavor: Sweet & Balanced · Mouthfeel: Slightly Too Strong",
                            choices: [
                                "Add a touch of hot water (bypass) or widen your brew ratio slightly (e.g. 1:15 → 1:16.5)",
                                "Grind drastically finer to extract even more",
                                "Switch from Arabica to Robusta",
                                "Lower water temperature to 75°C"
                            ],
                            correctIndex: 0,
                            hint: "Extraction balance is already great—you only want to adjust Strength (TDS).",
                            explanation: "When flavor balance is spot-on but intensity is high, simply dilute with a small hot water bypass or slightly widen your coffee-to-water ratio."
                        ),
                        CoffeeQuestion(
                            id: "u4_l2_q4",
                            lessonId: "u4_l2",
                            kind: .multipleChoice,
                            prompt: "On the SCA Brewing Control Chart, what range of Extraction Yield (EY) generally represents the balanced 'Ideal Sweet Spot'?",
                            choices: [
                                "18% to 22%",
                                "5% to 9%",
                                "45% to 55%",
                                "90% to 100%"
                            ],
                            correctIndex: 0,
                            hint: "Remember only ~30% of a roasted coffee bean is water-soluble in total.",
                            explanation: "Between 18% and 22% Extraction Yield captures bright acidity and rich sugars while stopping before heavy, astringent woody compounds dominate."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u4_l3",
                    unitId: "u4",
                    orderIndex: 3,
                    title: "Water Chemistry & Temperature",
                    subtitle: "Coffee is 98.5% water—minerals and heat make or break the cup.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "thermometer.medium",
                    briefing: ConceptBriefing(
                        headline: "Minerals Are the Flavor Magnets of Brewing",
                        summary: "Filter coffee is over 98% water (and espresso is ~90%). Pure distilled water actually brews flat, hollow coffee because dissolved Magnesium (Mg²⁺) and Calcium (Ca²⁺) ions actively bind to fruity and creamy flavor compounds! Meanwhile, bicarbonate alkalinity buffers acidity—too much makes coffee taste chalky and dull, while too little leaves it sharply sour.",
                        keyTakeaways: [
                            "Ideal brew water: clean, odor-free, soft-to-medium mineral content (~50–150 ppm TDS) with balanced alkalinity (~40 ppm).",
                            "Magnesium pulls bright fruit & floral aromatics; Calcium boosts creamy body; excess Bicarbonate kills vibrant acidity.",
                            "Water temperature sets extraction energy: Light roasts love 93–96°C; Medium 90–93°C; Dark 86–90°C."
                        ],
                        baristaTip: "Never brew with 100% distilled water OR super-hard mineral water. Filtered tap water (like a fresh carbon pitcher) or third-wave mineral packets work wonders!",
                        tastingExample: "Brewing the same Kenyan pour-over in super-hard tap water turns sparkling grapefruit into flat chalky cardboard overnight.",
                        diagram: nil,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u4_l3_q1",
                            lessonId: "u4_l3",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: Pouring boiling water (100°C) onto coffee grounds 'burns' the coffee.",
                            choices: [
                                "Myth — beans were already roasted around 200°C! Hot water simply extracts faster, which is great for dense light roasts",
                                "Fact — any water over 90°C literally scorches roasted beans into ash"
                            ],
                            correctIndex: 0,
                            hint: "Compare boiling water (100°C) with the inside of a coffee roaster (~200–225°C).",
                            explanation: "Myth! Water at 100°C cannot burn beans roasted at 200°C+. What people mistake for 'burnt' is actually over-extraction on porous dark roasts, where cooler water (88°C) tastes much smoother."
                        ),
                        CoffeeQuestion(
                            id: "u4_l3_q2",
                            lessonId: "u4_l3",
                            kind: .multipleChoice,
                            prompt: "Why does brewing coffee with 100% pure distilled (zero-mineral) water taste flat and underwhelming?",
                            choices: [
                                "It lacks Magnesium and Calcium ions that help bind and extract aromatic flavor compounds, and lacks buffer for acidity",
                                "Distilled water boils at 50°C",
                                "Distilled water cannot pass through paper filters",
                                "Distilled water dissolves coffee grounds instantly to 100%"
                            ],
                            correctIndex: 0,
                            hint: "Think of gentle mineral ions as flavor-carrying bridges.",
                            explanation: "Balanced minerals—especially Magnesium and modest bicarbonate buffer—are essential to extract bright fruit aromatics and round out acidity."
                        ),
                        CoffeeQuestion(
                            id: "u4_l3_q3",
                            lessonId: "u4_l3",
                            kind: .dialIn,
                            prompt: "Every fruity Ethiopian and Kenyan coffee you brew at home tastes oddly flat, chalky, and dull, even with great beans and a burr grinder. Your kettle also builds thick white limescale quickly. What's the culprit?",
                            scenarioBanner: "Clue: Thick Kettle Scale · Flat, Muted Acidity",
                            choices: [
                                "Very hard tap water with excessive bicarbonate alkalinity neutralizing coffee's bright acids",
                                "Your water has zero minerals",
                                "Your kettle is heating water too slowly",
                                "Your filter papers are too white"
                            ],
                            correctIndex: 0,
                            hint: "White limescale is a classic sign of high calcium & bicarbonate hardness.",
                            explanation: "High bicarbonate alkalinity acts like an antacid tablet, neutralizing coffee's sparkling fruit acids and muting flavor into chalky flatness. Switching to filtered soft water transforms the cup!"
                        ),
                        CoffeeQuestion(
                            id: "u4_l3_q4",
                            lessonId: "u4_l3",
                            kind: .multipleChoice,
                            prompt: "Roughly what percentage of a brewed filter cup of coffee is water?",
                            choices: [
                                "About 98.5%",
                                "About 65%",
                                "About 50%",
                                "About 80%"
                            ],
                            correctIndex: 0,
                            hint: "Filter coffee TDS is usually 1.2%–1.5% dissolved coffee solids.",
                            explanation: "With ~1.35% dissolved coffee solids (TDS), filter coffee is roughly 98.6% water—making water quality your biggest single ingredient!"
                        )
                    ]
                )
            ]
        )
    ]
}
