import Foundation

/// Advanced coffee mastery curriculum: Units 5 to 8 (Manual Filter, Espresso, Milk & Menu, Sensory Cupping).
enum CurriculumCatalogAdvanced {
    static let advancedUnits: [CoffeeUnit] = [
        // MARK: Unit 5 — Manual Filter Brewing
        CoffeeUnit(
            id: "u5",
            number: 5,
            title: "Manual Filter Brewing",
            subtitle: "Pour-over bloom physics, immersion clarity, AeroPress & cold brew.",
            accentHex: 0xC67B38,
            iconName: "drop.triangle.fill",
            lessons: [
                CoffeeLesson(
                    id: "u5_l1",
                    unitId: "u5",
                    orderIndex: 1,
                    title: "Pour-Over Mastery (V60 & Kalita)",
                    subtitle: "Rinsing paper, blooming CO₂, agitation, and flat coffee beds.",
                    estimatedMinutes: 5,
                    xpReward: 55,
                    iconName: "drop.triangle.fill",
                    briefing: ConceptBriefing(
                        headline: "Percolation Rewards Calm, Even Flow",
                        summary: "In pour-over percolation (Hario V60, Kalita Wave, Origami), fresh hot water passes continuously through a coffee bed—making extraction highly efficient and yielding crisp, aromatic clarity. Every great pour-over starts with pre-wetting the paper filter, blooming with 2–3× the coffee weight in water for 45 seconds to vent CO₂, and pouring steadily in gentle concentric circles to leave a flat bed.",
                        keyTakeaways: [
                            "Always rinse the paper filter with hot water first to remove papery taste and preheat the brewer.",
                            "The Bloom (2–3× coffee weight for 35–45s) releases CO₂ gas so later pours saturate grounds evenly.",
                            "Flat-bottom brewers (Kalita Wave) give forgiving sweet balance; conical brewers (V60) accentuate lively acidity and speed."
                        ],
                        baristaTip: "Avoid pouring straight down the outer paper wall! Water that slips past the coffee bed ('bypass') leaves grounds stuck high and dry on the walls.",
                        tastingExample: "A 15g:240g V60 poured in 3 gentle pulses finishing at 2:55 delivers electric sweetness and a clean, level sand-like bed.",
                        diagram: nil,
                        labPresetMethod: .v60
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u5_l1_q1",
                            lessonId: "u5_l1",
                            kind: .multipleChoice,
                            prompt: "Why do baristas pour a small initial 'Bloom' (2–3× the dry coffee weight) and pause ~40 seconds at the start of a pour-over?",
                            choices: [
                                "To wet all grounds and release trapped CO₂ gas that would otherwise repel water and cause uneven extraction",
                                "To cool the coffee bed down to room temperature",
                                "To dissolve the paper filter slightly",
                                "To wash caffeine out of the top layer"
                            ],
                            correctIndex: 0,
                            hint: "Watch fresh grounds puff up with bubbles during the first pour.",
                            explanation: "During the bloom, hot water drives out trapped CO₂ gas. Once degassed, water flows evenly through every particle instead of bubbling around dry pockets."
                        ),
                        CoffeeQuestion(
                            id: "u5_l1_q2",
                            lessonId: "u5_l1",
                            kind: .sequenceOrder,
                            prompt: "Put the classic V60 pour-over ritual in exact step-by-step order:",
                            expectedSequence: ["Rinse Filter", "Dose & Level", "45s Bloom", "Spiral Pours"],
                            hint: "Prep the vessel before coffee ever touches the cone.",
                            explanation: "Rinse paper & preheat → Add ground coffee & tap level → Bloom (2–3× weight for ~45s) → Steady concentric spiral pours → Gentle swirl for a flat bed."
                        ),
                        CoffeeQuestion(
                            id: "u5_l1_q3",
                            lessonId: "u5_l1",
                            kind: .dialIn,
                            prompt: "After finishing your V60, you look inside the cone and see thick coffee grounds plastered high up the paper walls with a deep crater in the middle. What happened?",
                            scenarioBanner: "Post-Brew Bed Inspection: High & Dry Grounds on Walls",
                            choices: [
                                "Aggressive center pouring or pouring too high left grounds stranded unextracted—add a gentle swirl after pouring",
                                "Your kettle water was too clean",
                                "The beans were roasted too evenly",
                                "You used too little coffee"
                            ],
                            correctIndex: 0,
                            hint: "A flat bed means every particle saw roughly the same water contact.",
                            explanation: "High-and-dry wall grounds extract far less than the center. Gently swirling the dripper after the final pour washes grounds off the walls into a level, even bed."
                        ),
                        CoffeeQuestion(
                            id: "u5_l1_q4",
                            lessonId: "u5_l1",
                            kind: .multipleChoice,
                            prompt: "Why do you rinse a bleached or unbleached paper filter with hot water before adding coffee?",
                            choices: [
                                "Both to wash away papery cardboard off-flavors and to preheat the dripper and carafe",
                                "To shrink the filter holes by half",
                                "Because dry paper catches fire at 94°C",
                                "To add mineral hardness to the filter"
                            ],
                            correctIndex: 0,
                            hint: "Take a sip of the rinse water once—you'll immediately taste why!",
                            explanation: "Rinsing strips away woody paper taste (especially in brown unbleached filters) and warms up the brewer so your slurry doesn't lose precious heat."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u5_l2",
                    unitId: "u5",
                    orderIndex: 2,
                    title: "Immersion Brewing (French Press)",
                    subtitle: "Full-body oils, clean plunge technique, and why immersion is forgiving.",
                    estimatedMinutes: 4,
                    xpReward: 45,
                    iconName: "cylinder.split.1x2.fill",
                    briefing: ConceptBriefing(
                        headline: "Full Saturation, Rich Body, Effortless Consistency",
                        summary: "Unlike percolation where fresh water continually refreshes the slurry, Immersion brewing (French Press, Clever Dripper, Hario Switch) steeps all grounds in all the water at once. Because the water gradually fills with dissolved coffee, extraction naturally slows down—making immersion ultra-forgiving and richly textured.",
                        keyTakeaways: [
                            "French Press uses a metal mesh filter that lets natural coffee oils and fine sediment through—creating velvety, heavy body.",
                            "James Hoffmann's clean French Press trick: steep 4 min, break & skim floating crust, wait 5 min for silt to sink, and rest the plunger just at the surface!",
                            "Clever Dripper / Hario Switch combine effortless immersion sweetness with crystal-clean paper filtration."
                        ],
                        baristaTip: "Don't slam the French Press plunger all the way down—agitating the bottom sediment kicks bitter mud straight back into your mug!",
                        tastingExample: "A medium-roast Guatemalan brewed in a French Press highlights creamy milk chocolate and toasted almond with plush mouthfeel.",
                        diagram: nil,
                        labPresetMethod: .frenchPress
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u5_l2_q1",
                            lessonId: "u5_l2",
                            kind: .multipleChoice,
                            prompt: "Why does a French Press cup taste richer and heavier in body than the exact same coffee brewed through a Chemex paper filter?",
                            choices: [
                                "The metal mesh filter allows aromatic coffee oils and micro-fines into the cup, whereas thick paper traps them",
                                "French Press brews at 9 bars of pressure",
                                "Glass carafes add natural dairy lipids",
                                "Chemex filters remove all sugar from coffee"
                            ],
                            correctIndex: 0,
                            hint: "Compare metal mesh vs. thick laboratory-grade paper.",
                            explanation: "Paper filters trap diterpene oils and suspended micro-solids for tea-like clarity; metal mesh lets those oils flow through for plush, creamy body."
                        ),
                        CoffeeQuestion(
                            id: "u5_l2_q2",
                            lessonId: "u5_l2",
                            kind: .dialIn,
                            prompt: "Your French Press tastes delicious on the first sip, but the bottom of your mug is gritty with sludgy silt. What's the best technique fix?",
                            scenarioBanner: "Symptom: Muddy, Gritty Sediment at Bottom of Mug",
                            choices: [
                                "After skimming the crust at 4 min, let sediment settle for 4–5 min, press the mesh only to the liquid surface, and pour gently",
                                "Grind the coffee much finer like espresso",
                                "Stir vigorously right before pouring into your cup",
                                "Plunge as hard and fast as possible"
                            ],
                            correctIndex: 0,
                            hint: "Gravity is a far finer filter than a metal screen!",
                            explanation: "Waiting a few minutes lets fine silt settle safely to the carafe floor. Holding the mesh screen near the top acts as a gentle sieve without stirring sediment back up."
                        ),
                        CoffeeQuestion(
                            id: "u5_l2_q3",
                            lessonId: "u5_l2",
                            kind: .multipleChoice,
                            prompt: "Why is full immersion brewing generally more forgiving of small grind or timing errors than pour-over percolation?",
                            choices: [
                                "As the steep water saturates with dissolved coffee, the concentration gradient drops and extraction naturally plateaus",
                                "Immersion coffee stops extracting permanently after 60 seconds",
                                "Coarse grounds cannot over-extract under any circumstances",
                                "Water stays at 100°C forever inside glass"
                            ],
                            correctIndex: 0,
                            hint: "Fresh water extracts aggressively; coffee-filled water extracts much more gently.",
                            explanation: "In immersion, extraction rate tapers off naturally as the brew reaches equilibrium—so steeping 5 minutes vs. 7 minutes rarely causes harsh over-extraction."
                        ),
                        CoffeeQuestion(
                            id: "u5_l2_q4",
                            lessonId: "u5_l2",
                            kind: .multipleChoice,
                            prompt: "What happens if you leave brewed coffee sitting inside the French Press carafe for 30 minutes after pressing?",
                            choices: [
                                "Grounds remain submerged in water, continuing to extract bitter compounds and cooling unevenly—decant immediately!",
                                "The coffee automatically becomes sweeter every 10 minutes",
                                "The metal mesh seals the bottom airtight",
                                "All sediment dissolves cleanly"
                            ],
                            correctIndex: 0,
                            hint: "A pressed plunger does NOT separate water from grounds.",
                            explanation: "Even after plunging, coffee grounds stay immersed in the liquid. Pouring into your mug or a separate server right away stops extraction cleanly."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u5_l3",
                    unitId: "u5",
                    orderIndex: 3,
                    title: "AeroPress, Chemex & Cold Brew",
                    subtitle: "Hybrid immersion, ultra-clean paper, and cold vs. Japanese iced brew.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "snowflake",
                    briefing: ConceptBriefing(
                        headline: "Match the Brewer to the Mood & Cup Texture",
                        summary: "Every brewer shapes texture and aromatics differently. Chemex uses extra-thick bonded paper for sparkling, ultra-clean elegance; AeroPress blends immersion with gentle air pressure for fast, versatile travel brews; and for iced coffee, you can choose between smooth chocolatey Cold Brew (12–16h cold steep) or bright, aromatic Japanese Flash Brew (hot pour-over brewed directly onto ice!).",
                        keyTakeaways: [
                            "Chemex bonded paper is 20–30% thicker than V60 paper, stripping oils for crystalline clarity.",
                            "AeroPress generates ~0.5–1 bar of hand pressure (NOT 9-bar true espresso), brewing silky concentrated or filter-style cups in 2 minutes.",
                            "Cold Brew extracts low acidity & sweet chocolate smoothness; Japanese Iced Pour-Over locks in sparkling floral/citrus aromas!"
                        ],
                        baristaTip: "For Japanese Flash Brew, replace 40% of your hot brew water weight with ice cubes right in the server, and grind 1–2 clicks finer so the hot portion extracts fully.",
                        tastingExample: "A washed Ethiopian iced via Japanese Flash Brew tastes like sparkling iced peach tea—whereas Cold Brew turns the same bean smooth and chocolatey but mutes its florals.",
                        diagram: nil,
                        labPresetMethod: .aeroPress
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u5_l3_q1",
                            lessonId: "u5_l3",
                            kind: .multipleChoice,
                            prompt: "Why does Japanese Flash Brew (hot pour-over directly onto ice) taste noticeably brighter and more floral than 14-hour Cold Brew?",
                            choices: [
                                "Hot water extracts volatile floral & citrus aromatics that cold water cannot dissolve, and the ice rapidly chills them before they oxidize",
                                "Cold Brew uses zero coffee grounds",
                                "Ice cubes add lemon juice molecules",
                                "Cold water extracts 10× more acidity than hot water"
                            ],
                            correctIndex: 0,
                            hint: "Many delicate fruit esters and acids require thermal energy (90°C+) to dissolve.",
                            explanation: "Heat unlocks complex floral aromatics and bright organic acids, while immediate chilling over ice traps those fresh volatile compounds in the glass."
                        ),
                        CoffeeQuestion(
                            id: "u5_l3_q2",
                            lessonId: "u5_l3",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: An AeroPress builds the same 9 bars of pressure as a café espresso machine.",
                            choices: [
                                "Myth — hand-pressing an AeroPress generates roughly 0.5 to 1 bar, making rich espresso-style concentrate rather than true 9-bar espresso",
                                "Fact — pushing the rubber plunger quickly reaches 9 to 11 bars"
                            ],
                            correctIndex: 0,
                            hint: "9 bars is roughly 130 pounds of force per square inch!",
                            explanation: "Myth! Hand pressure on an AeroPress reaches ~0.5–1 bar—wonderful for sweet, clean, concentrated shots for iced lattes, though technically distinct from 9-bar emulsified espresso."
                        ),
                        CoffeeQuestion(
                            id: "u5_l3_q3",
                            lessonId: "u5_l3",
                            kind: .multipleChoice,
                            prompt: "Because standard Cold Brew is often steeped as a strong concentrate (around 1:7 or 1:8 ratio), how is it typically served?",
                            choices: [
                                "Diluted roughly 1:1 with cold water, ice, or milk to taste",
                                "Boiled for 10 minutes before drinking",
                                "Served exclusively in 15ml thimble shots",
                                "Strained without any dilution every single time"
                            ],
                            correctIndex: 0,
                            hint: "A 1:8 cold brew concentrate has roughly double the strength of a 1:16 filter cup.",
                            explanation: "Concentrate cold brew stores nicely in the fridge for a week and is diluted 1:1 with cold water, ice, or milk right before serving."
                        ),
                        CoffeeQuestion(
                            id: "u5_l3_q4",
                            lessonId: "u5_l3",
                            kind: .multipleChoice,
                            prompt: "What makes Chemex paper filters distinct from standard drip or V60 filters?",
                            choices: [
                                "They are 20–30% thicker bonded paper, filtering out more oils and fine particles for ultra-clean, crisp clarity",
                                "They are woven from stainless steel mesh",
                                "They are coated in cinnamon sugar",
                                "They require extra-fine espresso grinds to avoid flowing too fast"
                            ],
                            correctIndex: 0,
                            hint: "Thick paper slows flow slightly, which is why Chemex uses a slightly coarser grind than V60.",
                            explanation: "Chemex's thick bonded square filters trap oils and micro-fines thoroughly, delivering tea-like clarity and sparkling sweetness."
                        )
                    ]
                )
            ]
        ),

        // MARK: Unit 6 — Espresso Mechanics & Dialing In
        CoffeeUnit(
            id: "u6",
            number: 6,
            title: "Espresso & Dialing In",
            subtitle: "9-bar ratios, puck preparation, channeling, and tasting diagnostics.",
            accentHex: 0x4A2C1D,
            iconName: "gauge.high",
            lessons: [
                CoffeeLesson(
                    id: "u6_l1",
                    unitId: "u6",
                    orderIndex: 1,
                    title: "Dose, Yield & 9-Bar Ratios",
                    subtitle: "The three numbers every barista checks on every espresso shot.",
                    estimatedMinutes: 5,
                    xpReward: 55,
                    iconName: "dial.high.fill",
                    briefing: ConceptBriefing(
                        headline: "Master the Espresso Recipe Triad: Dose · Yield · Time",
                        summary: "Espresso forces ~93°C water through a finely ground, compacted puck at roughly 9 bars of pressure—emulsifying aromatic oils into velvety crema. Modern baristas measure espresso by WEIGHT (not volume, since bubbly crema fools the eye!): Dose (dry coffee in, e.g. 18g), Yield (liquid espresso out, e.g. 36g), and Time (25–32 seconds).",
                        keyTakeaways: [
                            "Ristretto (~1:1 to 1:1.5): short, syrupy, intense sweetness, heavier body.",
                            "Normale (~1:2, e.g. 18g → 36g in ~28s): the balanced specialty starting point.",
                            "Lungo (~1:2.5 to 1:3+): higher extraction, lighter body, often shines with ultra-light single-origin roasts!"
                        ],
                        baristaTip: "Always lock Dose and Yield first, and adjust ONLY Grind Size until your shot lands in the 25–32s window—then fine-tune by taste!",
                        tastingExample: "A dense light-roast Ethiopian espresso often tastes sour at 1:2 (36g out), but blossoms into candied peach when pulled as a 1:2.5 ratio (45g out)!",
                        diagram: .extractionCompass,
                        labPresetMethod: .espresso
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u6_l1_q1",
                            lessonId: "u6_l1",
                            kind: .multipleChoice,
                            prompt: "Why do specialty baristas measure espresso Yield in GRAMS on a scale instead of milliliters in a shot glass?",
                            choices: [
                                "Fresh beans create variable amounts of frothy CO₂ crema, making volume misleading while mass is exact",
                                "Espresso cannot be measured in glass cups",
                                "Scales automatically adjust machine pressure",
                                "Milliliters only apply to cold milk"
                            ],
                            correctIndex: 0,
                            hint: "Two shots can both fill a 60ml glass while one has half the actual liquid coffee!",
                            explanation: "Crema is mostly trapped gas bubbles whose volume varies wildly with bean freshness and roast level. Measuring yield in grams guarantees consistent concentration and extraction."
                        ),
                        CoffeeQuestion(
                            id: "u6_l1_q2",
                            lessonId: "u6_l1",
                            kind: .multipleChoice,
                            prompt: "You dose 18g of coffee and stop the shot at 27g of liquid espresso out (1:1.5 ratio). What style of espresso shot did you pull?",
                            choices: [
                                "Ristretto",
                                "Lungo",
                                "Americano",
                                "Red Eye"
                            ],
                            correctIndex: 0,
                            hint: "In Italian, it means 'restricted' or short.",
                            explanation: "A Ristretto (1:1 to 1:1.5) restricts water yield, producing a dense, syrupy, intensely sweet shot with lower bitterness."
                        ),
                        CoffeeQuestion(
                            id: "u6_l1_q3",
                            lessonId: "u6_l1",
                            kind: .dialIn,
                            prompt: "Your espresso recipe is 18g in → 36g out. Today's shot gushed out to 36g in only 15 seconds and tastes sharply sour, salty, and watery. What is your FIRST move?",
                            scenarioBanner: "Shot Log: 18g → 36g in 15s (Too Fast) · Taste: Sour & Thin",
                            choices: [
                                "Adjust the grinder finer to increase puck resistance and slow the shot toward ~28s",
                                "Adjust the grinder coarser so it finishes in 10 seconds",
                                "Drop brew water temperature to 80°C",
                                "Pull a shorter 15g ristretto with the exact same coarse grind"
                            ],
                            correctIndex: 0,
                            hint: "Fast flow means water passed through too easily without enough resistance.",
                            explanation: "Grinding finer creates tighter puck resistance and larger surface area, extending contact time toward 25–32s and turning sourness into syrupy sweetness."
                        ),
                        CoffeeQuestion(
                            id: "u6_l1_q4",
                            lessonId: "u6_l1",
                            kind: .multipleChoice,
                            prompt: "What actually creates the golden-hazelnut 'Crema' floating atop a freshly pulled espresso?",
                            choices: [
                                "Emulsified coffee oils combined with pressurized CO₂ micro-bubbles released as water exits 9 bars to atmospheric pressure",
                                "Tiny traces of steamed milk left in the group head",
                                "Caramelized sugar syrup sprayed onto the puck",
                                "Dissolved paper filter fibers"
                            ],
                            correctIndex: 0,
                            hint: "Think of pressurized gas coming out of solution—like opening a soda bottle, mixed with coffee oils.",
                            explanation: "At 9 bars, water dissolves extra CO₂ from the grounds; exiting the basket into normal air pressure releases micro-bubbles coated in emulsified lipids—forming velvety crema."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u6_l2",
                    unitId: "u6",
                    orderIndex: 2,
                    title: "Puck Prep & Channeling",
                    subtitle: "WDT distribution, level tamping, and reading a bottomless portafilter.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "circle.grid.cross.fill",
                    briefing: ConceptBriefing(
                        headline: "Water Always Takes the Path of Least Resistance",
                        summary: "At 9 bars of pressure, even a tiny clump or crooked tamp creates a low-density weak spot in the coffee puck. Water blasts rapidly through that crack—a defect called Channeling. The channel over-extracts into harsh bitterness while the rest of the puck stays under-extracted and sour!",
                        keyTakeaways: [
                            "WDT (Weiss Distribution Technique): stirring grounds gently with thin 0.3–0.4mm needles breaks clumps and evens density.",
                            "Level Tamp > Brute Force: once the puck is fully compressed (~15–20 lbs), pressing harder doesn't change much, but a tilted tamp guarantees channeling!",
                            "Bottomless (Naked) Portafilter reveals channeling instantly via sideways spritzes, pale blonding streaks, or multiple unstable streams."
                        ],
                        baristaTip: "Pre-infusion (gently wetting the puck at 2–3 bars before ramping to 9 bars) lets grounds swell and seal micro-cracks before full pressure hits!",
                        tastingExample: "A well-prepped puck coalesces smoothly into one centered, tiger-striped honey stream from a bottomless portafilter.",
                        diagram: nil,
                        labPresetMethod: .espresso
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u6_l2_q1",
                            lessonId: "u6_l2",
                            kind: .multipleChoice,
                            prompt: "What happens inside an espresso puck when 'Channeling' occurs?",
                            choices: [
                                "Pressurized water forces its way through tiny cracks or low-density spots, over-extracting the channel while under-extracting surrounding grounds",
                                "Water flows evenly across 100% of the basket holes",
                                "The portafilter locks too tightly into the machine",
                                "Crema doubles in thickness and tastes sweeter"
                            ],
                            correctIndex: 0,
                            hint: "Channeling produces a dreaded 'sour + harsh astringent' clash in the same cup.",
                            explanation: "Because water rushes through a localized fracture, the channel strips harsh astringent tannins while bypassing dense clumps that remain sour."
                        ),
                        CoffeeQuestion(
                            id: "u6_l2_q2",
                            lessonId: "u6_l2",
                            kind: .multipleChoice,
                            prompt: "What is the purpose of WDT (Weiss Distribution Technique)—using ultra-fine needles on the dry coffee bed before tamping?",
                            choices: [
                                "To break up static clumps and create uniform density from bottom to top of the basket",
                                "To poke deep drainage tunnels all the way to the bottom screen",
                                "To cool down the stainless steel portafilter",
                                "To scrape roasted oils off the grounds"
                            ],
                            correctIndex: 0,
                            hint: "Even distribution before tamping eliminates hidden air pockets.",
                            explanation: "Thin acupuncture-style needles fluff clumps cleanly without pushing coffee around, dramatically cutting down channeling and boosting extraction consistency."
                        ),
                        CoffeeQuestion(
                            id: "u6_l2_q3",
                            lessonId: "u6_l2",
                            kind: .dialIn,
                            prompt: "Watching your bottomless portafilter, thin high-pressure jets of coffee suddenly squirt sideways onto the espresso cup rim, and the shot tastes both sour and unpleasantly dry. What are you witnessing?",
                            scenarioBanner: "Bottomless Visual: Sideways Jets & Pale Blonding",
                            choices: [
                                "Classic channeling from clumps, uneven distribution, or an unlevel tamp",
                                "Perfect extraction signaling peak crema",
                                "Water temperature being 1°C too low",
                                "Too much sweetness in the beans"
                            ],
                            correctIndex: 0,
                            hint: "A clean shot pulls into one unified, syrup-like stream.",
                            explanation: "Sideways spritzes are the telltale visual signature of pinhole channels. Improving WDT, ensuring a dead-level tamp, and adding gentle pre-infusion fix it."
                        ),
                        CoffeeQuestion(
                            id: "u6_l2_q4",
                            lessonId: "u6_l2",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: Tamping with 60 pounds of body weight slows a fast shot down just as reliably as grinding finer.",
                            choices: [
                                "Myth — once air is compressed out of the puck (~15–20 lbs), extra force does almost nothing; grind size controls resistance",
                                "Fact — pressing twice as hard always doubles espresso shot time"
                            ],
                            correctIndex: 0,
                            hint: "Consistent, dead-level compression beats sore wrists every time.",
                            explanation: "Myth! Coffee grounds reach maximum practical compression easily. Focusing on a perfectly level tamp—and adjusting grind size for flow rate—is far more repeatable."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u6_l3",
                    unitId: "u6",
                    orderIndex: 3,
                    title: "Diagnosing Sour vs. Bitter Shots",
                    subtitle: "Troubleshooting espresso with your palate like a head barista.",
                    estimatedMinutes: 4,
                    xpReward: 55,
                    iconName: "wand.and.stars",
                    briefing: ConceptBriefing(
                        headline: "Taste Is Always Your Final Compass",
                        summary: "Numbers (18g → 36g in 28s) only get you onto the dance floor—your tongue guides the final dial-in! Don't confuse Sourness (sharp, lemony, puckering, thin finish = under-extracted) with Bitterness/Astringency (dark cocoa burn, chalky dry tongue, lingering harshness = over-extracted).",
                        keyTakeaways: [
                            "Sour & Sharp → Increase extraction: pull a slightly longer Yield (e.g. 1:2 → 1:2.3), grind slightly finer, or bump temp +1–2°C.",
                            "Bitter & Ashy → Decrease extraction: pull a slightly shorter Yield (e.g. 1:2 → 1:1.7), grind slightly coarser, or drop temp −2°C.",
                            "Change ONE variable at a time, purge 2–3g when moving grinder settings, and stir every shot with a spoon before tasting!"
                        ],
                        baristaTip: "ALWAYS stir your espresso before tasting! Espresso stratifies in the cup: heavy syrupy base at the bottom, bright acids in the middle, bitter crema on top.",
                        tastingExample: "Stirring a shot turns a confusingly bitter first sip and sour last sip into one harmonious hazelnut-caramel taste.",
                        diagram: nil,
                        labPresetMethod: .espresso
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u6_l3_q1",
                            lessonId: "u6_l3",
                            kind: .multipleChoice,
                            prompt: "Why do competition baristas always instruct judges to stir an espresso with a spoon before sipping?",
                            choices: [
                                "Espresso extracts in layers—stirring homogenizes syrupy base, sweet middle, and bitter crema into one true flavor",
                                "Stirring removes 50% of the caffeine",
                                "To dissolve solid coffee grounds left in the cup",
                                "Because un-stirred espresso cannot be tasted while hot"
                            ],
                            correctIndex: 0,
                            hint: "The first drops into the cup are drastically more concentrated than the final drops.",
                            explanation: "Because espresso changes composition from start to finish of the pull, un-stirred shots layer up. A quick gentle stir blends crema, sweetness, and body evenly."
                        ),
                        CoffeeQuestion(
                            id: "u6_l3_q2",
                            lessonId: "u6_l3",
                            kind: .dialIn,
                            prompt: "You're dialing in a bright light-roast Kenyan espresso. Your 18g → 36g shot already took 33 seconds, yet it still tastes uncomfortably sharp and lemony-sour. What's the smartest adjustment?",
                            scenarioBanner: "Light Roast Espresso: 18g → 36g in 33s · Still Sour",
                            choices: [
                                "Extend the yield ratio longer (e.g., 18g → 45g, 1:2.5) so more water extracts balancing sweetness",
                                "Shorten the shot to a 1:1 ristretto (18g out)",
                                "Drop brew water temperature to 85°C",
                                "Cut the dose in half without changing anything else"
                            ],
                            correctIndex: 0,
                            hint: "More water flowing through dense light roasts boosts extraction yield cleanly without choking the puck.",
                            explanation: "Dense light roasts often need a longer brew ratio (1:2.5 to 1:3) to extract enough caramelized sugars to balance their naturally high organic acidity."
                        ),
                        CoffeeQuestion(
                            id: "u6_l3_q3",
                            lessonId: "u6_l3",
                            kind: .dialIn,
                            prompt: "A classic medium-dark chocolatey espresso pulled 18g → 42g in 38 seconds and leaves a harsh, dry, chalky bitterness on your tongue. How do you fix it?",
                            scenarioBanner: "Medium-Dark Espresso: 18g → 42g in 38s · Harsh & Dry",
                            choices: [
                                "Grind slightly coarser and tighten yield back toward 34–36g (~27s)",
                                "Grind finer to hit 50 seconds",
                                "Increase temperature to 96°C",
                                "Pull a 60g lungo"
                            ],
                            correctIndex: 0,
                            hint: "Slow time + long ratio on a darker roast = classic over-extraction.",
                            explanation: "Coarsening the grind and pulling a tighter ratio (~1:1.9) reduces extraction, bringing back sweet milk chocolate and silky body."
                        ),
                        CoffeeQuestion(
                            id: "u6_l3_q4",
                            lessonId: "u6_l3",
                            kind: .multipleChoice,
                            prompt: "What does 'Sour-Bitter Confusion' mean in coffee sensory training?",
                            choices: [
                                "A common beginner mistake of calling sharp, puckering under-extracted acidity 'bitter'—leading to the wrong dial-in fix",
                                "Mixing lemon juice into dark roast coffee",
                                "Forgetting whether a bag is Washed or Natural",
                                "Steaming milk past 80°C"
                            ],
                            correctIndex: 0,
                            hint: "Sour hits the sides of the tongue sharply like lemon; bitter lingers dryly at the back like unsweetened dark cocoa.",
                            explanation: "Recognizing the difference between bright/sour acidity and dry/lingering bitterness is a superpower—because fixing sourness requires the exact OPPOSITE adjustment from fixing bitterness!"
                        )
                    ]
                )
            ]
        ),

        // MARK: Unit 7 — Milk Science & Café Menu Craft
        CoffeeUnit(
            id: "u7",
            number: 7,
            title: "Milk Science & Café Menu",
            subtitle: "Microfoam physics, steaming temperatures, classic drinks, and alt milks.",
            accentHex: 0xA86424,
            iconName: "cup.and.saucer.fill",
            lessons: [
                CoffeeLesson(
                    id: "u7_l1",
                    unitId: "u7",
                    orderIndex: 1,
                    title: "Milk Chemistry & Microfoam",
                    subtitle: "Why 60°C milk tastes sweetest and how silky wet-paint foam is born.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "wind",
                    briefing: ConceptBriefing(
                        headline: "Stretch Early, Vortex Smooth, Stop at 60°C",
                        summary: "Steaming milk is pure protein and sugar chemistry. Milk proteins (whey and casein) wrap around tiny air bubbles introduced during the initial 'Stretching' phase (gentle paper-tearing kisses before milk reaches 37°C). Then submerging the wand tip creates a spinning 'Texturing Vortex' that folds bubbles into glossy, liquid-velvet Microfoam. Stop around 55–65°C (130–150°F)—peak perceived lactose sweetness!",
                        keyTakeaways: [
                            "Always purge the steam wand before and after steaming to clear condensation water and sanitize.",
                            "Phase 1 (Stretching, cold → 37°C): introduce tiny air kisses at the surface.",
                            "Phase 2 (Texturing Vortex, 37°C → 60°C): sink tip slightly off-center to polish bubbles into wet-paint microfoam.",
                            "Above ~70°C (160°F), whey proteins denature—producing sulfurous 'cooked egg' smell and flat, scalded taste."
                        ],
                        baristaTip: "Whole milk (3.5% fat) gives lush creamy sweetness and velvety foam; skim milk actually foams MORE stiffly because fat slightly destabilizes bubbles, but tastes thinner.",
                        tastingExample: "Properly textured 60°C microfoam looks like glossy wet white paint with zero visible soap bubbles—and tastes surprisingly sweet with zero added sugar!",
                        diagram: .milkFoam,
                        labPresetMethod: .espresso
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u7_l1_q1",
                            lessonId: "u7_l1",
                            kind: .multipleChoice,
                            prompt: "What is the ideal target temperature window when steaming dairy milk for peak sweetness and silky microfoam?",
                            choices: [
                                "55°C to 65°C (130°F to 150°F)",
                                "85°C to 95°C (185°F to 203°F)",
                                "30°C to 38°C (86°F to 100°F)",
                                "100°C boiling point"
                            ],
                            correctIndex: 0,
                            hint: "Lactose tastes sweetest warm—right before milk proteins begin to scald around 70°C.",
                            explanation: "At 55–65°C, lactose solubility and tongue sensitivity peak for natural sweetness while proteins keep microfoam glossy and elastic."
                        ),
                        CoffeeQuestion(
                            id: "u7_l1_q2",
                            lessonId: "u7_l1",
                            kind: .sequenceOrder,
                            prompt: "Put the specialty barista milk-steaming workflow in proper order:",
                            expectedSequence: ["Purge Wand", "Stretch Air (<37°C)", "Vortex Polish (60°C)", "Wipe & Purge"],
                            hint: "Clean the wand both before entering the pitcher and immediately after pulling out.",
                            explanation: "Purge condensation → Gently stretch tiny air bubbles while milk is cold → Submerge slightly to spin a vortex to 60°C → Wipe & purge the wand immediately."
                        ),
                        CoffeeQuestion(
                            id: "u7_l1_q3",
                            lessonId: "u7_l1",
                            kind: .dialIn,
                            prompt: "Your steamed milk smells faintly like boiled eggs, tastes flat and burnt, and separates quickly into stiff dry foam on top of watery milk. What went wrong?",
                            scenarioBanner: "Milk Pitch: Sulfurous Odor · Flat Taste · Separated Dry Foam",
                            choices: [
                                "You overheated (scalded) the milk past ~70°C, denaturing whey proteins and releasing sulfur compounds",
                                "You used cold milk straight from the refrigerator",
                                "You stopped steaming too early at 58°C",
                                "You purged the steam wand before starting"
                            ],
                            correctIndex: 0,
                            hint: "Always start with cold milk so you have time to stretch and roll before hitting 65°C.",
                            explanation: "Heating dairy above ~70°C unfolds whey proteins, releasing cooked-egg sulfur notes and collapsing the delicate microfoam emulsion."
                        ),
                        CoffeeQuestion(
                            id: "u7_l1_q4",
                            lessonId: "u7_l1",
                            kind: .multipleChoice,
                            prompt: "Why should you introduce air ('stretching') only while the milk is still cold (below ~37°C / 100°F)?",
                            choices: [
                                "Cold milk gives enough time for the later vortex phase to shred bubbles into tiny microfoam before reaching 60°C",
                                "Steam cannot dissolve in warm liquid",
                                "Hot milk freezes instantly when touched by air",
                                "Pitcher metal expands past 40°C"
                            ],
                            correctIndex: 0,
                            hint: "Adding air at 55°C leaves big soapy bubbles with no time left to spin them smooth.",
                            explanation: "Stretching early while milk is cold lets you spend the second half of steaming spinning a strong whirlpool that polishes every bubble silky-smooth."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u7_l2",
                    unitId: "u7",
                    orderIndex: 2,
                    title: "Classic Espresso Drinks Decoded",
                    subtitle: "Cortado vs. Flat White vs. Cappuccino vs. Latte—never guess a menu again.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "rectangle.stack.fill",
                    briefing: ConceptBriefing(
                        headline: "Every Espresso Drink Is Just Espresso + Ratio + Foam Depth",
                        summary: "Coffee shop menus sound intimidating until you realize almost every classic drink starts with the same double shot of espresso (~36–40g) and simply varies cup volume and microfoam thickness! Smaller glass = punchier espresso flavor; bigger cup = creamier, milder milk sweetness.",
                        keyTakeaways: [
                            "Macchiato ('stained'): espresso topped with just a dollop of foam (~2 oz).",
                            "Cortado ('cut'): equal 1:1 espresso and warm gently textured milk (~4 oz)—bold yet silky.",
                            "Flat White (~5–6 oz): double espresso with thin velvety microfoam (microfoam ~0.5 cm).",
                            "Cappuccino (~5–6 oz): double espresso with richer, plush thick microfoam (~1.5–2 cm).",
                            "Caffè Latte (~8–12 oz): generous steamed milk topped with a thin glossy microfoam layer."
                        ],
                        baristaTip: "An Americano pours espresso INTO hot water (or hot water onto espresso); a 'Long Black' (Australia/NZ) specifically pulls espresso ON TOP of hot water to keep the golden crema intact!",
                        tastingExample: "Love tasting the espresso's berry or chocolate notes with just enough creamy warmth? Order a Cortado or Flat White instead of a 16 oz Latte.",
                        diagram: .espressoLayers,
                        labPresetMethod: .espresso
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u7_l2_q1",
                            lessonId: "u7_l2",
                            kind: .multipleChoice,
                            prompt: "Which Spanish-origin drink is defined by a crisp 1:1 ratio of espresso 'cut' with equal parts warm, lightly textured milk (~4 oz total)?",
                            choices: [
                                "Cortado",
                                "Caffè Latte",
                                "Lungo",
                                "Affogato"
                            ],
                            correctIndex: 0,
                            hint: "From the Spanish verb 'cortar'—meaning to cut the espresso's sharpness.",
                            explanation: "A Cortado pairs equal parts espresso and warm low-foam milk in a small 4–4.5 oz glass—delivering bold espresso clarity softened by sweet milk."
                        ),
                        CoffeeQuestion(
                            id: "u7_l2_q2",
                            lessonId: "u7_l2",
                            kind: .multipleChoice,
                            prompt: "In a modern specialty café, what is the main difference between a 6 oz Flat White and a 6 oz Cappuccino?",
                            choices: [
                                "A Flat White has thinner, denser silky microfoam (~0.5 cm), while a Cappuccino has thicker, airier plush foam (~1.5–2 cm)",
                                "A Flat White uses cold unsteamed milk",
                                "A Cappuccino always contains chocolate syrup",
                                "A Flat White uses filtered drip coffee instead of espresso"
                            ],
                            correctIndex: 0,
                            hint: "Both share a similar 5–6 oz size in third-wave cafés—foam texture sets them apart!",
                            explanation: "Flat Whites emphasize velvety, thin microfoam integrated seamlessly into the shot, while Cappuccinos feature a thicker, pillowy dome of sweet microfoam."
                        ),
                        CoffeeQuestion(
                            id: "u7_l2_q3",
                            lessonId: "u7_l2",
                            kind: .sequenceOrder,
                            prompt: "Rank these milk-espresso drinks from MOST ESPRESSO-FORWARD (smallest cup) to MILKIEST (largest cup):",
                            expectedSequence: ["Macchiato", "Cortado", "Flat White", "Caffè Latte"],
                            hint: "Start with 'stained' espresso (~2 oz) and end with the tall milky classic (~10–12 oz).",
                            explanation: "Milk volume increases step by step: Macchiato (~2 oz) → Cortado (~4 oz) → Flat White (~5.5 oz) → Caffè Latte (~8–12 oz)."
                        ),
                        CoffeeQuestion(
                            id: "u7_l2_q4",
                            lessonId: "u7_l2",
                            kind: .multipleChoice,
                            prompt: "How is an Australian/New Zealand 'Long Black' traditionally assembled compared to adding water on top of espresso?",
                            choices: [
                                "Hot water goes into the cup FIRST, then fresh espresso is pulled directly on top to preserve intact golden crema",
                                "Espresso is chilled over ice and topped with tonic water",
                                "Two shots are blended with steamed oat milk",
                                "Filter coffee is boiled twice"
                            ],
                            correctIndex: 0,
                            hint: "Think about preserving that aromatic crema layer floating untouched on the surface.",
                            explanation: "Pulling espresso straight onto hot water preserves the aromatic crema unbroken on top, giving a Long Black slightly fuller aroma and body."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u7_l3",
                    unitId: "u7",
                    orderIndex: 3,
                    title: "Plant Milks & Latte Art Physics",
                    subtitle: "Why Barista Oat foams smoothly, curdling acidity, and pouring crisp hearts.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "heart.fill",
                    briefing: ConceptBriefing(
                        headline: "Contrast, Flow Height & Surface Tension",
                        summary: "Plant milks behave differently from dairy: regular supermarket almond or soy milk splits ('curdles') when hit by hot, acidic light-roast espresso! 'Barista Edition' plant milks add acidity buffers (like dipotassium phosphate) and neutral oils so they steam smoothly. Once textured, Latte Art boils down to two heights: pour HIGH & thin to sink milk cleanly beneath the crema, then drop LOW right onto the surface to float white microfoam into hearts, tulips, and rosettas!",
                        keyTakeaways: [
                            "Steam plant milks slightly cooler (~55–60°C) than dairy to avoid splitting or nutty scorching.",
                            "High pour = cuts through crema to build a uniform caramel canvas; Low pour = floats white foam on top to draw shapes.",
                            "Tilt the cup at 45° so your pitcher spout can kiss the surface of the espresso!"
                        ],
                        baristaTip: "Before pouring latte art, swirl BOTH the espresso cup (to smooth crema) and the milk pitcher (to keep microfoam blended like glossy paint).",
                        tastingExample: "Barista Oat Milk naturally tastes gently sweet and malty—pairing wonderfully with chocolatey Colombian and Brazilian espressos.",
                        diagram: nil,
                        labPresetMethod: .espresso
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u7_l3_q1",
                            lessonId: "u7_l3",
                            kind: .multipleChoice,
                            prompt: "Why do 'Barista Edition' oat or soy milks steam smoothly and resist curdling in espresso compared to standard grocery cartons?",
                            choices: [
                                "They include balanced fats, proteins, and acidity regulators (buffers) that stabilize foam against acidic, hot espresso",
                                "They secretly contain 50% cow's milk cream",
                                "They have all water removed before bottling",
                                "They contain carbonated baking soda"
                            ],
                            correctIndex: 0,
                            hint: "Acid + high heat makes unbuffered plant proteins clump together.",
                            explanation: "Acidity buffers neutralize the shock of bright espresso acids while added emulsified oils mimic dairy's silky microfoam stability."
                        ),
                        CoffeeQuestion(
                            id: "u7_l3_q2",
                            lessonId: "u7_l3",
                            kind: .multipleChoice,
                            prompt: "When pouring latte art, why does the barista start pouring from slightly HIGHER up before dropping the pitcher spout right down to the cup surface?",
                            choices: [
                                "High flow plunges beneath the crema to create a smooth brown base; dropping low lets white microfoam glide across the surface to form patterns",
                                "High pouring cools the espresso to iced temperature",
                                "It prevents the cup handle from getting hot",
                                "It forces crema to sink permanently to the bottom"
                            ],
                            correctIndex: 0,
                            hint: "Momentum controls whether milk dives under or floats on top!",
                            explanation: "Gravity gives a high thin stream momentum to dive cleanly under the crema. Once the cup is half full, bringing the spout millimeters from the surface floats bright white foam into clean art."
                        ),
                        CoffeeQuestion(
                            id: "u7_l3_q3",
                            lessonId: "u7_l3",
                            kind: .dialIn,
                            prompt: "Your oat milk latte looks great at first, then splits into flaky curds when mixed with a super-bright light-roast Ethiopian espresso. What helps most?",
                            scenarioBanner: "Issue: Oat Milk Curdling in Bright Light-Roast Espresso",
                            choices: [
                                "Use Barista-formulated oat milk and keep milk steaming temperature gentler (~55°C)",
                                "Steam the oat milk hotter to 82°C",
                                "Add lemon zest to the espresso",
                                "Never swirl the espresso cup"
                            ],
                            correctIndex: 0,
                            hint: "High heat accelerates acid-induced protein coagulation.",
                            explanation: "Both high temperature and sharp acidity trigger plant protein curdling. Cooler steaming (~55°C) + buffered Barista oat milk keeps the drink velvety."
                        ),
                        CoffeeQuestion(
                            id: "u7_l3_q4",
                            lessonId: "u7_l3",
                            kind: .multipleChoice,
                            prompt: "Why should you tap and gently swirl your milk pitcher on the counter right before pouring latte art?",
                            choices: [
                                "Tapping pops stray large bubbles and swirling re-integrates rising foam with liquid milk so it pours like glossy wet paint",
                                "It cools the milk down by 20 degrees",
                                "It separates thick dry foam completely from liquid milk",
                                "It increases milk acidity"
                            ],
                            correctIndex: 0,
                            hint: "Microfoam starts separating within seconds of turning off the steam wand.",
                            explanation: "Keeping the pitcher moving prevents foam from floating apart from the liquid base—ensuring smooth, crisp definition when pouring."
                        )
                    ]
                )
            ]
        ),

        // MARK: Unit 8 — Sensory Cupping & Tasting Notes
        CoffeeUnit(
            id: "u8",
            number: 8,
            title: "Sensory Cupping",
            subtitle: "The SCA cupping table, tasting dimensions, and the Flavor Wheel.",
            accentHex: 0x6B4C9A,
            iconName: "sparkles",
            lessons: [
                CoffeeLesson(
                    id: "u8_l1",
                    unitId: "u8",
                    orderIndex: 1,
                    title: "The SCA Cupping Protocol",
                    subtitle: "Why coffee pros break crusts and slurp loudly across multiple bowls.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "aqi.medium",
                    briefing: ConceptBriefing(
                        headline: "Standardized Tasting Reveals Truth Across Origins",
                        summary: "Coffee buyers, roasters, and Q-Graders evaluate coffees using Cupping—a simple, filterless immersion steep (roughly 1:18 ratio, medium-coarse grind, 93°C water) that removes barista technique variables so the beans speak purely for themselves. After smelling dry Fragrance and wet Aroma, you break the crust at 4 minutes, skim foam, let it cool, and SLURP vigorously off a round spoon!",
                        keyTakeaways: [
                            "Fragrance = smell of dry freshly ground beans; Aroma = smell after hot water hits the grounds.",
                            "Slurping atomizes coffee into a fine mist across your whole tongue and pushes aromatics up your retronasal passage to your olfactory bulb!",
                            "Taste coffee Hot, Warm, AND Cool: sweetness and true acidity open up dramatically as temperature drops toward 45–55°C."
                        ],
                        baristaTip: "You can host a 2-coffee cupping at home using two identical mugs and soup spoons! Comparing a Washed Ethiopian vs. a Natural Brazilian side-by-side teaches your palate more in 10 minutes than reading ten books.",
                        tastingExample: "A coffee that merely tastes 'nice and warm' at 70°C often bursts with ripe apricot and jasmine tea once it cools to 50°C!",
                        diagram: .cuppingProtocol,
                        labPresetMethod: nil
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u8_l1_q1",
                            lessonId: "u8_l1",
                            kind: .multipleChoice,
                            prompt: "Why do Q-Graders and coffee roasters slurp loudly off their cupping spoons instead of sipping quietly?",
                            choices: [
                                "Slurping atomizes liquid across all taste buds and sends volatile aromas up the retronasal passage to unlock flavor perception",
                                "It is purely a loud tradition to show politeness",
                                "Slurping removes bitterness chemically",
                                "Hot coffee cannot touch lips without burning"
                            ],
                            correctIndex: 0,
                            hint: "Up to 80% of what we call 'flavor' is actually retronasal smell!",
                            explanation: "Forceful slurping mixes air with coffee, coating the entire palate evenly and propelling aromatic molecules into the nasal cavity where flavor nuances are decoded."
                        ),
                        CoffeeQuestion(
                            id: "u8_l1_q2",
                            lessonId: "u8_l1",
                            kind: .multipleChoice,
                            prompt: "In official SCA cupping terminology, what is the difference between 'Fragrance' and 'Aroma'?",
                            choices: [
                                "Fragrance is the smell of DRY freshly ground coffee; Aroma is the smell of WET coffee after pouring hot water",
                                "Fragrance only describes floral coffees; Aroma describes dark roasts",
                                "Aroma happens before grinding; Fragrance happens after cooling",
                                "They are unrelated to smell"
                            ],
                            correctIndex: 0,
                            hint: "Dry grounds first → add hot water second.",
                            explanation: "Cuppers evaluate dry Fragrance immediately after grinding, then wet Aroma as hot water saturates the crust and again while breaking the crust at 4 minutes."
                        ),
                        CoffeeQuestion(
                            id: "u8_l1_q3",
                            lessonId: "u8_l1",
                            kind: .sequenceOrder,
                            prompt: "Order the core steps of a standard SCA coffee cupping session:",
                            expectedSequence: ["Smell Dry Fragrance", "Pour 93°C Water", "Break Crust at 4m", "Skim & Slurp Cool"],
                            hint: "You always evaluate dry grounds before water ever touches the bowl.",
                            explanation: "Standard cupping flows: Grind & smell Fragrance → Pour 93°C water & smell Aroma → Break the crust at 4:00 → Skim foam → Slurp as the cup cools from hot to warm to cool."
                        ),
                        CoffeeQuestion(
                            id: "u8_l1_q4",
                            lessonId: "u8_l1",
                            kind: .multipleChoice,
                            prompt: "Why do coffee cuppers keep tasting the same bowl multiple times as it cools down?",
                            choices: [
                                "Human taste buds perceive sweetness, subtle fruit acidity, and hidden defects far more vividly at moderate warm temperatures (~45–55°C)",
                                "Coffee gains extra caffeine as it cools",
                                "Cooling evaporates all water out of the bowl",
                                "Only cold coffee contains organic acids"
                            ],
                            correctIndex: 0,
                            hint: "Scalding heat numbs subtle taste receptors.",
                            explanation: "High heat masks both delicate fruit sweetness and subtle defects. Truly stellar specialty coffees actually taste BETTER as they cool!"
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u8_l2",
                    unitId: "u8",
                    orderIndex: 2,
                    title: "Acidity, Sweetness, Body & Finish",
                    subtitle: "Speaking the 5-axis language of specialty coffee evaluation.",
                    estimatedMinutes: 4,
                    xpReward: 50,
                    iconName: "waveform.path.ecg",
                    briefing: ConceptBriefing(
                        headline: "Break Every Sip Into Five Clear Sensory Pillars",
                        summary: "Great coffee tasting isn't about inventing poetic adjectives—it's noticing structural qualities clearly! Start by assessing five concrete sensations: Acidity (lively fruit sparkle—NOT sour stomach acid!), Sweetness (caramel, honey, ripe fruit roundness), Body/Mouthfeel (watery tea-like vs. syrupy cream), Balance (harmony of elements), and Aftertaste/Finish (clean lingering joy vs. dry bitterness).",
                        keyTakeaways: [
                            "Positive Acidity = juicy sparkle like biting a crisp green apple (malic), Meyer lemon (citric), or ripe grape (tartaric).",
                            "Body (Mouthfeel) = physical weight & texture on your tongue (tea-like, silky, creamy, syrupy).",
                            "Specialty Grade = 80+ points on the SCA 100-point scale (85–89 is 'Excellent', 90+ is 'Outstanding')."
                        ],
                        baristaTip: "Next time you drink coffee, ask yourself one tactile question: 'Does this feel like skim milk, whole milk, or melted dark chocolate on my tongue?' Instant body calibration!",
                        tastingExample: "A washed Guatemalan might show crisp Malic (apple) acidity, silky medium body, brown-sugar sweetness, and a clean cocoa finish.",
                        diagram: nil,
                        labPresetMethod: nil
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u8_l2_q1",
                            lessonId: "u8_l2",
                            kind: .multipleChoice,
                            prompt: "In specialty coffee tasting, what does 'bright malic acidity' describe?",
                            choices: [
                                "A crisp, juicy, refreshing sparkle reminiscent of green apples or ripe stone fruit",
                                "Harsh vinegary sourness from under-extraction",
                                "Heartburn caused by dark roasting",
                                "Salty mineral taste from hard tap water"
                            ],
                            correctIndex: 0,
                            hint: "Malic acid is literally the natural organic acid found in apples and pears!",
                            explanation: "Specialty cuppers prize vibrant organic acids—citric (citrus), malic (apple/stone fruit), phosphoric (cola-like sparkle in Kenya)—which make coffee feel alive and juicy."
                        ),
                        CoffeeQuestion(
                            id: "u8_l2_q2",
                            lessonId: "u8_l2",
                            kind: .multipleChoice,
                            prompt: "Which sensory attribute describes the physical weight, viscosity, and tactile feel of coffee across your tongue?",
                            choices: [
                                "Body (Mouthfeel)",
                                "Fragrance",
                                "Acidity",
                                "Origin elevation"
                            ],
                            correctIndex: 0,
                            hint: "Compare the tactile feel of black tea vs. heavy cream.",
                            explanation: "Body (mouthfeel) measures tactile weight and texture—ranging from light tea-like clarity in washed V60s to heavy, syrupy velvet in French Press or ristretto."
                        ),
                        CoffeeQuestion(
                            id: "u8_l2_q3",
                            lessonId: "u8_l2",
                            kind: .multipleChoice,
                            prompt: "On the Specialty Coffee Association (SCA) 100-point cupping scale, what minimum score must a coffee achieve to be classified as 'Specialty Coffee'?",
                            choices: [
                                "80 points or higher",
                                "50 points or higher",
                                "98 points or higher",
                                "65 points or higher"
                            ],
                            correctIndex: 0,
                            hint: "80–84.75 is Very Good, 85–89.75 is Excellent, 90+ is Outstanding.",
                            explanation: "80+ points (evaluated by certified Q-Graders with zero primary green defects) is the global benchmark defining Specialty Coffee."
                        ),
                        CoffeeQuestion(
                            id: "u8_l2_q4",
                            lessonId: "u8_l2",
                            kind: .multipleChoice,
                            prompt: "What does a 'Clean Finish' (or Clean Aftertaste) signify?",
                            choices: [
                                "Pleasant sweet or floral flavors linger smoothly with zero harsh, papery, smoky, or muddy off-notes",
                                "The coffee has absolutely no taste at all",
                                "You brushed your teeth right before drinking",
                                "The coffee was washed with soap"
                            ],
                            correctIndex: 0,
                            hint: "Notice what stays on your palate 15 seconds after swallowing.",
                            explanation: "A long, sweet, clean aftertaste is a hallmark of ripe harvesting, spotless processing, and well-balanced extraction."
                        )
                    ]
                ),
                CoffeeLesson(
                    id: "u8_l3",
                    unitId: "u8",
                    orderIndex: 3,
                    title: "Navigating the Flavor Wheel",
                    subtitle: "Working from the center outward to name aromas with confidence.",
                    estimatedMinutes: 4,
                    xpReward: 60,
                    iconName: "circle.hexagongrid.fill",
                    briefing: ConceptBriefing(
                        headline: "Start Broad at the Center, Then Zoom Outward",
                        summary: "Ever read 'Bergamot, White Peach, and Honeycomb' on a bag and wonder if roasters are making it up? Those flavors come from real volatile aromatic compounds shared between roasted coffee and fruits, flowers, and spices! To use the Coffee Taster's Flavor Wheel, start in the center with broad families (e.g. Fruity, Sweet, Nutty/Cocoa), then step outward to narrow it down (Fruity → Citrus → Bergamot).",
                        keyTakeaways: [
                            "Inside-Out Method: Center (Broad Family) → Middle Ring (Subcategory) → Outer Ring (Specific Note).",
                            "Tasting notes describe aromatic suggestions—not added syrups or flavorings!",
                            "Build your sensory library by tasting real fruits, chocolates, spices, and logging every cup in BrewCraft's Tasting Journal."
                        ],
                        baristaTip: "Stuck on a flavor? Ask binary questions: 'Is this fruit closer to bright Citrus (lemon/orange), juicy Berry (blueberry/strawberry), or soft Stone Fruit (peach/apricot)?'",
                        tastingExample: "Center: Fruity → Ring 2: Berry → Ring 3: Blueberry (classic Natural Ethiopia!).",
                        diagram: nil,
                        labPresetMethod: nil
                    ),
                    questions: [
                        CoffeeQuestion(
                            id: "u8_l3_q1",
                            lessonId: "u8_l3",
                            kind: .multipleChoice,
                            prompt: "What is the recommended way to read and use the SCA Coffee Taster's Flavor Wheel while tasting a cup?",
                            choices: [
                                "Start at the CENTER with a broad family (e.g., Fruity or Sweet) and move OUTWARD toward specific notes (e.g., Berry → Blueberry)",
                                "Pick three random words from the outermost ring before smelling the cup",
                                "Read clockwise from top to bottom and list every single word",
                                "Use only the 'Roasted' wedge for every coffee"
                            ],
                            correctIndex: 0,
                            hint: "Narrowing broad impressions into specific associations trains memory much faster.",
                            explanation: "Moving from center to outer edge removes pressure: identify a broad family first (e.g. Nutty/Cocoa), then narrow to Cocoa → Milk Chocolate."
                        ),
                        CoffeeQuestion(
                            id: "u8_l3_q2",
                            lessonId: "u8_l3",
                            kind: .mythBuster,
                            prompt: "Fact or Myth: When a specialty coffee bag lists tasting notes like 'Blueberry, Jasmine, Dark Chocolate,' the roaster sprayed blueberry and chocolate flavorings onto the beans.",
                            choices: [
                                "Myth — those notes come naturally from volatile aroma molecules shared between roasted coffee and real foods",
                                "Fact — specialty roasters infuse real fruit juice after First Crack"
                            ],
                            correctIndex: 0,
                            hint: "Roasted coffee naturally contains over 800–1,000 distinct volatile aroma compounds!",
                            explanation: "Myth! Roasted coffee naturally synthesizes hundreds of the exact same esters, aldehydes, and pyrazines found in flowers, berries, caramel, and cocoa."
                        ),
                        CoffeeQuestion(
                            id: "u8_l3_q3",
                            lessonId: "u8_l3",
                            kind: .dialIn,
                            prompt: "You taste a bright washed coffee and recognize 'Fruity' at the wheel's center. It tastes zesty and tart like an Earl Grey tea peel rather than jammy or dark. Which outer ring branch fits best?",
                            scenarioBanner: "Tasting Clue: Zesty · Fragrant Peel · Earl Grey Tea",
                            choices: [
                                "Fruity → Citrus Fruit → Bergamot",
                                "Nutty/Cocoa → Cocoa → Dark Chocolate",
                                "Roasted → Smoky → Ashy",
                                "Green/Vegetative → Peapod"
                            ],
                            correctIndex: 0,
                            hint: "Bergamot orange is literally the aromatic citrus oil in Earl Grey tea!",
                            explanation: "Bergamot is the signature citrus-floral note of Earl Grey tea and iconic washed Ethiopian Yirgacheffe and Panama Gesha coffees."
                        ),
                        CoffeeQuestion(
                            id: "u8_l3_q4",
                            lessonId: "u8_l3",
                            kind: .multipleChoice,
                            prompt: "Which tasting note category is most often driven by the Maillard reaction and Caramelization during medium roasting rather than raw fruit genetics alone?",
                            choices: [
                                "Sweet & Nutty/Cocoa (Caramel, Brown Sugar, Toasted Hazelnut, Milk Chocolate)",
                                "Raw Grass & Peapod",
                                "Fresh Jasmine Blossom",
                                "Medicinal Phenolic"
                            ],
                            correctIndex: 0,
                            hint: "Think of toasted sugars and browning chemistry inside the roaster.",
                            explanation: "Maillard browning and caramelization forge pyrazines and furans responsible for toasted nuts, caramel, toffee, and chocolate richness."
                        )
                    ]
                )
            ]
        )
    ]
}
