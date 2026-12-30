return {
	['testburger'] = {
		label = 'Test Burger',
		weight = 220,
		degrade = 60,
		client = {
			image = 'burger_chicken.png',
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			export = 'ox_inventory_examples.testburger'
		},
		server = {
			export = 'ox_inventory_examples.testburger',
			test = 'what an amazingly delicious burger, amirite?'
		},
		buttons = {
			{
				label = 'Lick it',
				action = function(slot)
					print('You licked the burger')
				end
			},
			{
				label = 'Squeeze it',
				action = function(slot)
					print('You squeezed the burger :(')
				end
			},
			{
				label = 'What do you call a vegan burger?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('A misteak.')
				end
			},
			{
				label = 'What do frogs like to eat with their hamburgers?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('French flies.')
				end
			},
			{
				label = 'Why were the burger and fries running?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('Because they\'re fast food.')
				end
			}
		},
		consume = 0.3
	},

	['bandage'] = {
		label = 'Bandage',
		weight = 115,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['black_money'] = {
		label = 'Dirty Money',
	},

	['burger'] = {
		label = 'Burger',
		weight = 220,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			notification = 'You ate a delicious burger'
		},
	},

	['sprunk'] = {
		label = 'Sprunk',
		weight = 350,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_can_01`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			notification = 'You quenched your thirst with a sprunk'
		}
	},

	['parachute'] = {
		label = 'Parachute',
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['garbage'] = {
		label = 'Garbage',
	},

	['paperbag'] = {
		label = 'Paper Bag',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['identification'] = {
		label = 'Identification',
		client = {
			image = 'card_id.png'
		}
	},

	['panties'] = {
		label = 'Knickers',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		}
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 160,
	},

	['phone'] = {
		label = 'Phone',
		weight = 190,
		stack = false,
		close = true,
		description = 'Phone',
		client = {
			image = 'phone.png',
			export = 'lb-phone.UsePhoneItem'
		}
	},

	['money'] = {
		label = 'Money',
	},

	['mustard'] = {
		label = 'Mustard',
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			notification = 'You.. drank mustard'
		}
	},

	['water'] = {
		label = 'Water',
		weight = 500,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
			notification = 'You drank some refreshing water'
		}
	},

	----------------------------
	['fixkit'] = {
    label = 'Engine Repair Kit',
    weight = 1200,
    stack = true,
    close = true,
    description = 'Fix engine  - Mechanic only',
},

['carokit'] = {
    label = 'Body Repair Kit',
    weight = 1000,
    stack = true,
    close = true,
    description = 'Fix body  - Mechanic only',
},

['washkit'] = {
    label = 'Wash Kit',
    weight = 500,
    stack = true,
    close = true,
    description = 'Wash vehicle  - Mechanic only',
},

['blowtorch'] = {
    label = 'Blowtorch',
    weight = 1500,
    stack = false,
    close = true,
    description = 'Mechanic tool for crafting',
},

['oil'] = {
    label = 'Engine Oil Material',
    weight = 300,
    stack = true,
    close = true,
    description = 'Crafting material for oil',
},

['soap'] = {
    label = 'Soap',
    weight = 200,
    stack = true,
    close = true,
    description = 'Crafting material',
},

['hammer'] = {
    label = 'Hammer',
    weight = 800,
    stack = false,
    close = true,
    description = 'Crafting tool',
},
---------------MECHANIC-----------------------------------
['tablet'] = {
    label = 'Mechanic Diagnostic Tablet',
    weight = 500,
    stack = false,
    close = true,
    description = 'Vehicle Diagnostic System - Engine, Brakes, Tyre,  Use to open tablet',
    client = {
        event = 'esx_advancedmechanic:openTablet',
    },
},


['engine_stock'] = { label = 'Engine Stock', weight = 8000, stack = true, close = true, description = 'Stock engine - Real power 0%' },
['engine_v4'] = { label = 'Engine V4 1.6L', weight = 8000, stack = true, close = true, description = 'V4 1.6L - +10% Power - Economy' },
['engine_v4_turbo'] = { label = 'Engine V4 Turbo 2.0L', weight = 8500, stack = true, close = true, description = 'V4 Turbo 2.0L - +25% Power - Turbo spool sound' },
['engine_v6'] = { label = 'Engine V6 3.0L', weight = 9000, stack = true, close = true, description = 'V6 3.0L - +35% Power - Smooth sound' },
['engine_v6_twin'] = { label = 'Engine V6 Twin Turbo 3.5L', weight = 9500, stack = true, close = true, description = 'V6 Twin Turbo - +55% Power - Aggressive sound' },
['engine_v8'] = { label = 'Engine V8 5.0L', weight = 10000, stack = true, close = true, description = 'V8 5.0L - +70% Power - Muscle sound' },
['engine_v8_twin'] = { label = 'Engine V8 Twin Turbo 5.5L', weight = 11000, stack = true, close = true, description = 'V8 Twin Turbo - +95% Power - Supercar sound' },
['engine_v8_super'] = { label = 'Engine V8 Supercharged 6.2L', weight = 11500, stack = true, close = true, description = 'V8 Supercharged - +110% - Whine + Roar' },
['engine_v10'] = { label = 'Engine V10 5.2L', weight = 12000, stack = true, close = true, description = 'V10 5.2L - +125% - F1 scream' },
['engine_v12'] = { label = 'Engine V12 6.0L', weight = 13000, stack = true, close = true, description = 'V12 6.0L - +145% - Smooth power' },
['engine_v12_twin'] = { label = 'Engine V12 Twin Turbo 6.5L', weight = 14000, stack = true, close = true, description = 'V12 Twin Turbo - +175% - Hypercar sound' },
['engine_v16'] = { label = 'Engine V16 8.0L', weight = 15000, stack = true, close = true, description = 'V16 8.0L - +200% - Bugatti roar' },
['engine_v16_quad'] = { label = 'Engine V16 Quad Turbo 8.0L', weight = 16000, stack = true, close = true, description = 'V16 Quad Turbo - +250% - 1500HP - Real sound' },
['engine_electric'] = { label = 'Engine Electric', weight = 10000, stack = true, close = true, description = 'Electric - +180% - Instant torque - Silent' },
['engine_drift'] = { label = 'Engine Drift Spec 3.0L', weight = 9000, stack = true, close = true, description = 'Drift Spec - +85% - High rev limiter' },
['engine_drag'] = { label = 'Engine Drag Spec 7.0L', weight = 12000, stack = true, close = true, description = 'Drag Spec - +220% - Pure power' },
['turbo_kit'] = { label = 'Turbo Kit Stock', weight = 1500, stack = true, close = true, description = 'Turbo stock' },
['turbo_single'] = { label = 'Turbo Single Large', weight = 2000, stack = true, close = true, description = 'Single Turbo - +35% - Big spool' },
['turbo_twin'] = { label = 'Turbo Twin', weight = 2500, stack = true, close = true, description = 'Twin Turbo - +60% - Fast response' },
['turbo_large'] = { label = 'Turbo Large Drag', weight = 3000, stack = true, close = true, description = 'Large Turbo - +85% - Lag + Power' },
['turbo_electric'] = { label = 'Turbo Electric Hybrid', weight = 2500, stack = true, close = true, description = 'Electric Turbo - +70% - No lag' },
['brake_stock'] = { label = 'Brake Pads Stock', weight = 800, stack = true, close = true, description = 'Stock brakes - Force 1.0 - Need 4 wheels' },
['brake_street'] = { label = 'Brake Street', weight = 800, stack = true, close = true, description = 'Street - Force 1.3 - Better stop - 4 wheels' },
['brake_sport'] = { label = 'Brake Sport', weight = 900, stack = true, close = true, description = 'Sport - Force 1.6 - Short distance - 4 wheels' },
['brake_race'] = { label = 'Brake Race', weight = 1000, stack = true, close = true, description = 'Race - Force 2.0 - Track - 4 wheels' },
['brake_ceramic'] = { label = 'Brake Ceramic Carbon', weight = 1100, stack = true, close = true, description = 'Ceramic - Force 2.4 - No fade - 4 wheels' },
['brake_drift'] = { label = 'Brake Drift', weight = 900, stack = true, close = true, description = 'Drift - Force 1.4 - For handbrake - 4 wheels' },
['brake_drag'] = { label = 'Brake Drag Parachute', weight = 1200, stack = true, close = true, description = 'Drag - Force 3.0 - Parachute - 4 wheels' },
['suspension_stock'] = { label = 'Suspension Stock', weight = 2000, stack = true, close = true, description = 'Stock height - Single hood' },
['suspension_street'] = { label = 'Suspension Street', weight = 2000, stack = true, close = true, description = 'Street -0.02 - Comfort - Visible' },
['suspension_sport'] = { label = 'Suspension Sport', weight = 2200, stack = true, close = true, description = 'Sport -0.05 - Lowered visible - Single' },
['suspension_race'] = { label = 'Suspension Race', weight = 2400, stack = true, close = true, description = 'Race -0.08 - Aggressive - Single' },
['suspension_drift'] = { label = 'Suspension Drift', weight = 2200, stack = true, close = true, description = 'Drift -0.03 - Soft rear - Single' },
['airfilter_stock'] = { label = 'Air Filter Stock', weight = 300, stack = true, close = true, description = 'Stock filter - Single hood' },
['airfilter_sport'] = { label = 'Air Filter Sport', weight = 350, stack = true, close = true, description = 'Sport +8% airflow - Single' },
['airfilter_race'] = { label = 'Air Filter Race', weight = 400, stack = true, close = true, description = 'Race +15% airflow - Loud intake - Single' },
['airfilter_drift'] = { label = 'Air Filter Drift', weight = 380, stack = true, close = true, description = 'Drift +12% - High flow - Single' },
['exhaust_stock'] = { label = 'Exhaust Stock', weight = 1500, stack = true, close = true, description = 'Stock - Quiet - Rear single' },
['exhaust_street'] = { label = 'Exhaust Street', weight = 1600, stack = true, close = true, description = 'Street - Deep tone - Rear' },
['exhaust_sport'] = { label = 'Exhaust Sport', weight = 1700, stack = true, close = true, description = 'Sport - Loud - +12% flow - Rear' },
['exhaust_race'] = { label = 'Exhaust Race', weight = 1800, stack = true, close = true, description = 'Race - Very loud - +20% - Rear' },
['exhaust_titanium'] = { label = 'Exhaust Titanium', weight = 1200, stack = true, close = true, description = 'Titanium - +28% - Lightweight scream - Rear' },
['exhaust_akrapovic'] = { label = 'Exhaust Akrapovic', weight = 1900, stack = true, close = true, description = 'Akrapovic - +32% - Supercar scream - Rear' },
['exhaust_borla'] = { label = 'Exhaust Borla', weight = 1850, stack = true, close = true, description = 'Borla - +30% - American muscle - Rear' },
['exhaust_magnaflow'] = { label = 'Exhaust Magnaflow', weight = 1750, stack = true, close = true, description = 'Magnaflow - +26% - Deep - Rear' },
['exhaust_drift'] = { label = 'Exhaust Drift Straight', weight = 1600, stack = true, close = true, description = 'Drift - Straight pipe - Pops - Rear' },
['tire_stock'] = { label = 'Tire Stock', weight = 2000, stack = true, close = true, description = 'Stock - Grip 1.0 - 4 wheels' },
['tire_street'] = { label = 'Tire Street', weight = 2100, stack = true, close = true, description = 'Street - Grip 1.15 - 4 wheels' },
['tire_sport'] = { label = 'Tire Sport', weight = 2200, stack = true, close = true, description = 'Sport - Grip 1.35 - Better corner - 4 wheels' },
['tire_sport_plus'] = { label = 'Tire Sport Plus', weight = 2300, stack = true, close = true, description = 'Sport Plus - Grip 1.55 - Track - 4 wheels' },
['tire_semi_slick'] = { label = 'Tire Semi Slick', weight = 2400, stack = true, close = true, description = 'Semi Slick - Grip 1.75 - Race - 4 wheels' },
['tire_slick'] = { label = 'Tire Slick', weight = 2500, stack = true, close = true, description = 'Slick - Grip 2.0 - Full race - 4 wheels' },
['tire_drift'] = { label = 'Tire Drift Hard', weight = 2200, stack = true, close = true, description = 'Drift - Grip 0.85 - Easy slide - 4 wheels' },
['tire_offroad'] = { label = 'Tire Offroad', weight = 2300, stack = true, close = true, description = 'Offroad - Grip 1.25 dirt - 4 wheels' },
['tire_drag'] = { label = 'Tire Drag Slick', weight = 2600, stack = true, close = true, description = 'Drag - Grip 1.9 rear - 4 wheels' },
['tire_winter'] = { label = 'Tire Winter', weight = 2100, stack = true, close = true, description = 'Winter - Grip 1.1 snow - 4 wheels' },
['oil_stock'] = { label = 'Engine Oil Stock 5W30', weight = 800, stack = true, close = true, description = 'Stock oil - 5000km life - If 0, engine dies, smokes, misfire - Single hood' },
['oil_sport'] = { label = 'Engine Oil Sport 5W40', weight = 850, stack = true, close = true, description = 'Sport oil - 8000km - Better protection - Single' },
['oil_race'] = { label = 'Engine Oil Race 10W60', weight = 900, stack = true, close = true, description = 'Race oil - 12000km - Track - Single' },
['oil_drift'] = { label = 'Engine Oil Drift 15W50', weight = 900, stack = true, close = true, description = 'Drift oil - High temp protection - Single' },
['oil_longlife'] = { label = 'Engine Oil Longlife 0W20', weight = 850, stack = true, close = true, description = 'Longlife - 20000km - Eco - Single' },
['candle_stock'] = { label = 'Spark Plug Stock', weight = 100, stack = true, close = true, description = 'Stock spark - Engine' },
['candle_sport'] = { label = 'Spark Plug Iridium', weight = 120, stack = true, close = true, description = 'Iridium +5% - Engine' },
['wire_stock'] = { label = 'Ignition Wire Stock', weight = 200, stack = true, close = true, description = 'Stock wire - Engine' },
['wire_sport'] = { label = 'Ignition Wire Sport', weight = 250, stack = true, close = true, description = 'Sport wire +8% - Engine' },
['battery'] = { label = 'Battery', weight = 1500, stack = true, close = true, description = 'Car battery - Engine' },
['backfire_stock'] = { label = 'Backfire Stock', weight = 500, stack = true, close = true, description = 'Stock - No pops - Rear single' },
['backfire_kit'] = { label = 'Backfire Kit - Pops & Bangs', weight = 800, stack = true, close = true, description = 'Real backfire - Flames - Rear single' },
['backfire_race'] = { label = 'Backfire Race - Antilag', weight = 1000, stack = true, close = true, description = 'Antilag - Loud bangs - Flames - Rear single' },
['shock_stock'] = { label = 'Shock Absorber Stock', weight = 1200, stack = true, close = true, description = 'Stock shocks - Single hood' },
['shock_sport'] = { label = 'Shock Absorber Sport', weight = 1300, stack = true, close = true, description = 'Sport shocks - Better damping - Single' },
['shock_race'] = { label = 'Shock Absorber Race', weight = 1400, stack = true, close = true, description = 'Race shocks - Pro - Single' },
['coilover_stock'] = { label = 'Coil Spring Stock', weight = 1500, stack = true, close = true, description = 'Stock height - Single hood' },
['coilover_sport'] = { label = 'Coilover Sport - Lowered', weight = 1600, stack = true, close = true, description = 'Lowered -0.08 - Visible - Single' },
['coilover_race'] = { label = 'Coilover Race - Slammed', weight = 1700, stack = true, close = true, description = 'Slammed -0.12 - Stance - Single' },
['lowering_kit'] = { label = 'Lowering Kit', weight = 1600, stack = true, close = true, description = 'Lowering -0.06 - Clean - Single' },
['gearbox_stock'] = { label = 'Gearbox Stock', weight = 3000, stack = true, close = true, description = 'Stock gearbox - Normal shift - Single hood - Real acceleration' },
['gearbox_sport'] = { label = 'Gearbox Sport', weight = 3200, stack = true, close = true, description = 'Sport gearbox - +20% accel - Faster shift x1.5 - Single hood' },
['gearbox_race'] = { label = 'Gearbox Race', weight = 3500, stack = true, close = true, description = 'Race gearbox - +40% accel - Super fast shift x2.2 - Single hood' },
-----------------WEED----------------------
['chemical_formula'] = {
    label = 'Chemical Formula',
    weight = 100,
    stack = true,
    close = true,
    description = 'Chemical formula package. 2 are needed for one Crystal production.',
},

['glass_container_c_liquid'] = {
    label = 'Glass Container C + Liquid',
    weight = 400,
    stack = true,
    close = true,
    description = 'Sealed glass container with liquid reagent. 1 is needed for one Crystal production.',
},

['macrovave'] = {
    label = 'MacroVave',
    weight = 1500,
    stack = false,
    close = false,
    description = 'Specialized microwave unit. Required (not consumed) for Crystal production.',
    client = { usetime = 0 },
},

['distillation_table'] = {
    label = 'Distillation Table',
    weight = 2000,
    stack = false,
    close = false,
    description = 'Portable distillation setup. Required (not consumed) for Crystal production and Cocaine distillation.',
    client = { usetime = 0 },
},

['chemical_mixer'] = {
    label = 'Chemical Mixer',
    weight = 1200,
    stack = false,
    close = false,
    description = 'Chemical mixer. Required (not consumed) for Crystal production.',
    client = { usetime = 0 },
},

['pressure_regulator'] = {
    label = 'Pressure Regulator',
    weight = 900,
    stack = false,
    close = false,
    description = 'Pressure regulator valve. Required (not consumed) for Crystal production.',
    client = { usetime = 0 },
},

['ph_analyzer'] = {
    label = 'pH Analyzer',
    weight = 600,
    stack = false,
    close = false,
    description = 'pH analysis tool. Required (not consumed) for Crystal production.',
    client = { usetime = 0 },
},

['crystal'] = {
    label = 'Crystal',
    weight = 5,
    stack = true,
    close = true,
    description = 'Crystal drug. Reduces stress, lowers recoil, heals slowly and distorts vision.',
    client = {
        event = 'drug_system:client:use:crystal',
        usetime = 2500,
    },
},

['marijuana'] = {
    label = 'Marijuana',
    weight = 10,
    stack = true,
    close = true,
    description = 'Marijuana. Reduces stress, slightly lowers recoil and hunger/thirst.',
    client = {
        event = 'drug_system:client:use:marijuana',
        usetime = 2500,
    },
},

['marijuana_seed'] = {
    label = 'Marijuana Seed',
    weight = 5,
    stack = true,
    close = true,
    description = 'Plantable marijuana seed. Use it on normal land to place a plant.',
    client = {
        event = 'drug_system:client:plant:marijuana',
        usetime = 3000,
    },
},

['fertilizer'] = {
    label = 'Fertilizer',
    weight = 500,
    stack = true,
    close = true,
    description = 'Increases the marijuana harvest (3-5 instead of 1-3).',
},

['florite'] = {
    label = 'Florite',
    weight = 10,
    stack = true,
    close = true,
    description = 'Florite. Strong stress relief, blue vision, health regeneration over 40 seconds.',
    client = {
        event = 'drug_system:client:use:florite',
        usetime = 2500,
    },
},

['florite_seed'] = {
    label = 'Florite Seed',
    weight = 5,
    stack = true,
    close = true,
    description = 'Plantable only in fresh water zones (lakes, ponds, rivers).',
    client = {
        event = 'drug_system:client:plant:florite',
        usetime = 3000,
    },
},

['florite_drop'] = {
    label = 'Florite Special Drop',
    weight = 100,
    stack = true,
    close = true,
    description = 'Special additive for florite plants (3-4 instead of 1-2).',
},

['cocaine'] = {
    label = 'Cocaine',
    weight = 5,
    stack = true,
    close = true,
    description = 'Cocaine. +15 HP, +15 armor, big recoil reduction, stress spike.',
    client = {
        event = 'drug_system:client:use:cocaine',
        usetime = 2500,
    },
},

['cocaine_seed'] = {
    label = 'Cocaine Seed',
    weight = 5,
    stack = true,
    close = true,
    description = 'Cayo Perico coca seed. ONLY sold at the Black Market.',
    client = {
        event = 'drug_system:client:plant:cocaine',
        usetime = 3000,
    },
},

['yellow_cocaine_leaf'] = {
    label = 'Yellow Coca Leaf',
    weight = 20,
    stack = true,
    close = true,
    description = 'Fresh yellow coca leaf (5 per seed). Dry it in the Drying Machine first.',
},

['dried_cocaine_leaf'] = {
    label = 'Dried Coca Leaf',
    weight = 10,
    stack = true,
    close = true,
    description = 'Dried coca leaf. Grind it in the Powder Machine (1 leaf -> 5 powder).',
},

['yellow_cocaine_powder'] = {
    label = 'Yellow Cocaine Powder',
    weight = 10,
    stack = true,
    close = true,
    description = 'Yellow powder. Distill 2x powder -> 1x cocaine at the Distillation Table.',
},

['mushroom'] = {
    label = 'Mushroom',
    weight = 10,
    stack = true,
    close = true,
    description = 'Mushroom. +14 sanity and 70 seconds of clearer, brighter, psychedelic vision.',
    client = {
        event = 'drug_system:client:use:mushroom',
        usetime = 2500,
    },
},

['mushroom_seed'] = {
    label = 'Mushroom Seed',
    weight = 5,
    stack = true,
    close = true,
    description = 'Plantable ONLY in dark / low-light / underground zones. Sold at the Weed Shop.',
    client = {
        event = 'drug_system:client:plant:mushroom',
        usetime = 3000,
    },
},

['od'] = {
    label = 'OD',
    weight = 5,
    stack = true,
    close = true,
    description = 'Inhaled through the nose. -10 HP, +10 armor, +15 sanity fading over 20s, -20 thirst. Sold at the Black Market ONLY.',
    client = {
        event = 'drug_system:client:use:od',
        usetime = 1500,
    },
},

['flower_cake'] = {
    label = 'Flower Cake',
    weight = 50,
    stack = true,
    close = true,
    description = 'Sets sanity to 0, then 15 after 20s. +2 HP / +5 armor every 5s for 30s. Sold at the Weed Shop ONLY.',
    client = {
        event = 'drug_system:client:use:flowerCake',
        usetime = 3000,
    },
},

['salvia'] = {
    label = 'Salvia',
    weight = 10,
    stack = true,
    close = true,
    description = 'Salvia. +80 sanity over 4 seconds, +33 armor, +25 HP over time, sanity then decays to 10.',
    client = {
        event = 'drug_system:client:use:salvia',
        usetime = 2500,
    },
},

['salvia_seed'] = {
    label = 'Salvia Seed',
    weight = 5,
    stack = true,
    close = true,
    description = 'Plantable ONLY near water (ocean / beach / lake / river). Sold at the Black Market ONLY.',
    client = {
        event = 'drug_system:client:plant:salvia',
        usetime = 3000,
    },
},

['poppy_seed'] = {
    label = 'Poppy Seed',
    weight = 5,
    stack = true,
    close = true,
    description = 'Plantable on normal ground anywhere. Grows into Poppy (4 per plant). Sold at the Weed Shop.',
    client = {
        event = 'drug_system:client:plant:poppy',
        usetime = 3000,
    },
},

['poppy'] = {
    label = 'Poppy',
    weight = 20,
    stack = true,
    close = true,
    description = 'Raw poppy harvested from a poppy plant. Boil 2x poppy -> 1x opium at the Boiling Pot.',
},

['opium'] = {
    label = 'Opium',
    weight = 10,
    stack = true,
    close = true,
    description = 'Opium. +5 sanity (decaying), +3 then +15 HP total, +10 armor, -10% thirst, -3% hunger.',
    client = {
        event = 'drug_system:client:use:opium',
        usetime = 3000,
    },
},
---------------------JOBS-----------------------------
   ['fishing_rod'] = {
        label = 'Basic Rod',
        weight = 900,
        stack = false,
        consume = 0,
        close = true,
        description = 'A rod for catching fish.',
        client = {export = 'esx_jobcenter.useFishingRod'}
    },
    ['fish'] = {
        label = 'Fish',
        weight = 500,
        stack = true,
        close = true,
        description = 'Freshly caught fish.'
    },
    ['raw_meat'] = {
        label = 'Raw Meat',
        weight = 500,
        stack = true,
        close = true,
        description = 'Meat collected from a hunted animal.'
    },
    ['animal_hide'] = {
        label = 'Animal Hide',
        weight = 300,
        stack = true,
        close = true,
        description = 'A hide collected during hunting.'
    },
    ['animal_bone'] = {
        label = 'Animal Bone',
        weight = 200,
        stack = true,
        close = true,
        description = 'Bones collected during hunting.'
    },
    ['animal_antler'] = {
        label = 'Animal Antler',
        weight = 450,
        stack = true,
        close = true,
        description = 'Antlers collected from an antlered animal.'
    },
    ['hunting_horn'] = {
        label = 'Hunting Horn',
        weight = 600,
        stack = false,
        close = true,
        description = 'A hunting shop item.'
    },
    ['iron'] = {
        label = 'Iron Ore',
        weight = 700,
        stack = true,
        close = true,
        description = 'Iron ore mined at the quarry.'
    },
    ['silver'] = {
        label = 'Silver Ore',
        weight = 650,
        stack = true,
        close = true,
        description = 'Silver ore mined at the quarry.'
    },
    ['gold'] = {
        label = 'Gold Ore',
        weight = 500,
        stack = true,
        close = true,
        description = 'Gold ore mined at the quarry.'
    },
    ['crystal'] = {label='Crystal',weight=400,stack=true,close=true,description='A crystal mined at the quarry.'},
    ['coal'] = {label='Coal',weight=600,stack=true,close=true,description='Coal mined at the quarry.'},
    ['mining_mask'] = {label='Dust Mask',weight=250,stack=false,consume=0,close=true,description='A reusable mining mask with a headlamp Press G while equipped to toggle the light.',client={export='esx_jobcenter.useMiningMask'}},
    ['mining_pickaxe_1'] = {label='Basic Pickaxe',weight=1800,stack=false,consume=0,close=true,description='A basic pickaxe used automatically while mining.'},
    ['mining_pickaxe_2'] = {label='Iron Pickaxe',weight=2000,stack=false,consume=0,close=true,description='A faster pickaxe that improves your chance of finding ore.'},
    ['mining_pickaxe_3'] = {label='Steel Pickaxe',weight=2200,stack=false,consume=0,close=true,description='A strong pickaxe that mines faster and improves your finds.'},
    ['mining_pickaxe_4'] = {label='Gold Pickaxe',weight=2400,stack=false,consume=0,close=true,description='The fastest pickaxe with the best chance of finding ore.'},
    ['fishing_rod_2'] = {label='Rod Level 2',weight=850,stack=false,consume=0,close=true,description='A flexible rod for stronger fish.',client={export='esx_jobcenter.useFishingRod'}},
    ['fishing_rod_3'] = {label='Rod Level 3',weight=800,stack=false,consume=0,close=true,description='A light rod with improved control.',client={export='esx_jobcenter.useFishingRod'}},
    ['fishing_rod_4'] = {label='Rod Level 4',weight=800,stack=false,consume=0,close=true,description='A dependable rod for deeper water.',client={export='esx_jobcenter.useFishingRod'}},
    ['fishing_rod_5'] = {label='Rod Level 5',weight=750,stack=false,consume=0,close=true,description='A rod designed for larger catches.',client={export='esx_jobcenter.useFishingRod'}},
    ['fishing_rod_6'] = {label='Rod Level 6',weight=750,stack=false,consume=0,close=true,description='A strong rod for offshore fishing.',client={export='esx_jobcenter.useFishingRod'}},
    ['fishing_rod_7'] = {label='Rod Level 7',weight=700,stack=false,consume=0,close=true,description='A high quality rod for rare fish.',client={export='esx_jobcenter.useFishingRod'}},
    ['fishing_rod_8'] = {label='Rod Level 8',weight=700,stack=false,consume=0,close=true,description='A premium rod for the most valuable catches.',client={export='esx_jobcenter.useFishingRod'}},
    ['fish_anchovy'] = {label='Anchovy',weight=120,stack=true,close=true,description='A small silver fish from the coast.'},
    ['fish_dolphin'] = {label='Dolphin',weight=1200,stack=true,close=true,description='A rare large ocean catch.'},
    ['fish_grouper'] = {label='Grouper',weight=850,stack=true,close=true,description='A heavy fish found in deeper water.'},
    ['fish_haddock'] = {label='Haddock',weight=650,stack=true,close=true,description='A prized white fish.'},
    ['fish_hammer_shark'] = {label='Hammer Shark',weight=1800,stack=true,close=true,description='A powerful shark from deep water.'},
    ['fish_humpback'] = {label='Humpback',weight=2500,stack=true,close=true,description='A massive and very rare ocean catch.'},
    ['fish_killer_whale'] = {label='Killer Whale',weight=3000,stack=true,close=true,description='An extremely rare large ocean catch.'},
    ['fish_mahi_mahi'] = {label='Mahi Mahi',weight=700,stack=true,close=true,description='A fast brightly coloured ocean fish.'},
    ['fish_piranha'] = {label='Piranha',weight=600,stack=true,close=true,description='A sharp toothed freshwater fish.'},
    ['fish_red_snapper'] = {label='Red Snapper',weight=500,stack=true,close=true,description='A popular red reef fish.'},
    ['fish_shark'] = {label='Shark',weight=1600,stack=true,close=true,description='A large predator from open water.'},
    ['fish_stingray'] = {label='Stingray',weight=900,stack=true,close=true,description='A flat fish found near the seabed.'},
    ['fish_tiger_shark'] = {label='Tiger Shark',weight=1900,stack=true,close=true,description='A rare and dangerous ocean shark.'},
    ['fish_minnow'] = {label='Minnow',weight=100,stack=true,close=true,description='A tiny fish with almost no market value.'},
    ['fish_sardine'] = {label='Sardine',weight=180,stack=true,close=true,description='A small common fish.'},
    ['fish_mackerel'] = {label='Mackerel',weight=300,stack=true,close=true,description='A medium sized coastal fish.'},
    ['fish_cod'] = {label='Cod',weight=420,stack=true,close=true,description='A valuable cold water fish.'},
    ['fish_salmon'] = {label='Salmon',weight=500,stack=true,close=true,description='A prized salmon catch.'},
    ['fish_tuna'] = {label='Tuna',weight=700,stack=true,close=true,description='A large and valuable ocean fish.'},
    ['fish_swordfish'] = {label='Swordfish',weight=800,stack=true,close=true,description='A rare powerful ocean fish.'},
    ['fish_marlin'] = {label='Marlin',weight=900,stack=true,close=true,description='A premium deep sea catch.'},
	----------------------------------------
	['radio'] = {
		label = 'Radio',
		weight = 1000,
		stack = false,
		allowArmed = true
	},

	['armour'] = {
		label = 'Bulletproof Vest',
		weight = 3000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 3500
		}
	},

	['clothing'] = {
		label = 'Clothing',
		consume = 0,
	},

	['mastercard'] = {
		label = 'Fleeca Card',
		stack = false,
		weight = 10,
		client = {
			image = 'card_bank.png'
		}
	},

	['scrapmetal'] = {
		label = 'Scrap Metal',
		weight = 80,
	},

	["alive_chicken"] = {
		label = "Living chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["blowpipe"] = {
		label = "Blowtorch",
		weight = 2,
		stack = true,
		close = true,
	},

	["bread"] = {
		label = "Bread",
		weight = 1,
		stack = true,
		close = true,
	},

	["cannabis"] = {
		label = "Cannabis",
		weight = 3,
		stack = true,
		close = true,
	},

	["carokit"] = {
		label = "Body Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["carotool"] = {
		label = "Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["clothe"] = {
		label = "Cloth",
		weight = 1,
		stack = true,
		close = true,
	},

	["copper"] = {
		label = "Copper",
		weight = 1,
		stack = true,
		close = true,
	},

	['carkey'] = {
    label = 'Vehicle Key',
    weight = 20,
    stack = false,
    close = true,
    description = 'Vehicle remote key'
    },

	["cutted_wood"] = {
		label = "Cut wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["diamond"] = {
		label = "Diamond",
		weight = 1,
		stack = true,
		close = true,
	},

	["essence"] = {
		label = "Gas",
		weight = 1,
		stack = true,
		close = true,
	},

	["fabric"] = {
		label = "Fabric",
		weight = 1,
		stack = true,
		close = true,
	},

	["fish"] = {
		label = "Fish",
		weight = 1,
		stack = true,
		close = true,
	},

	["fixkit"] = {
		label = "Repair Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["fixtool"] = {
		label = "Repair Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["gazbottle"] = {
		label = "Gas Bottle",
		weight = 2,
		stack = true,
		close = true,
	},

	["iron"] = {
		label = "Iron",
		weight = 1,
		stack = true,
		close = true,
	},

	["marijuana"] = {
		label = "Marijuana",
		weight = 2,
		stack = true,
		close = true,
	},

	["medikit"] = {
		label = "Medikit",
		weight = 2,
		stack = true,
		close = true,
	},

	["packaged_chicken"] = {
		label = "Chicken fillet",
		weight = 1,
		stack = true,
		close = true,
	},

	["packaged_plank"] = {
		label = "Packaged wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol"] = {
		label = "Oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol_raffin"] = {
		label = "Processed oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["slaughtered_chicken"] = {
		label = "Slaughtered chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["stone"] = {
		label = "Stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["washed_stone"] = {
		label = "Washed stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["wood"] = {
		label = "Wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["wool"] = {
		label = "Wool",
		weight = 1,
		stack = true,
		close = true,
	},

	["medkit"] = {
		label = "Medkit",
		weight = 2,
		stack = true,
		close = true,
	},

	["painkiller"] = {
		label = "Painkillers",
		weight = 1,
		stack = true,
		close = true,
	},

	["dash_cam"] = {
		label = "Dash Cam",
		weight = 200,
		stack = true,
		close = true,
	},

	["metal_riot_shield"] = {
		label = "Metal Riot Shield",
		weight = 2000,
		stack = true,
		close = true,
	},

	["barrier"] = {
		label = "Police Barrier",
		weight = 1500,
		stack = true,
		close = true,
	},

	["fingerprint_scanner"] = {
		label = "Fingerprint Scanner",
		weight = 300,
		stack = true,
		close = true,
	},

	["bodycam"] = {
		label = "Bodycam",
		weight = 150,
		stack = true,
		close = true,
	},

	["worklight"] = {
		label = "Work Light",
		weight = 600,
		stack = true,
		close = true,
	},

	["breathalyzer"] = {
		label = "Breathalyzer",
		weight = 200,
		stack = true,
		close = true,
	},

	["night_vision_goggles"] = {
		label = "Night Vision Goggles",
		weight = 400,
		stack = true,
		close = true,
	},

	["glass_riot_shield"] = {
		label = "Glass Riot Shield",
		weight = 1500,
		stack = true,
		close = true,
	},

	["spike_strips"] = {
		label = "Spike Strips",
		weight = 800,
		stack = true,
		close = true,
	},

	["handcuffs"] = {
		label = "Handcuffs",
		weight = 200,
		stack = true,
		close = true,
	},

	["cone"] = {
		label = "Traffic Cone",
		weight = 200,
		stack = true,
		close = true,
	},

	["speed_camera"] = {
		label = "Speed Camera",
		weight = 2000,
		stack = true,
		close = true,
	},

	["thermal_vision_goggles"] = {
		label = "Thermal Goggles",
		weight = 400,
		stack = true,
		close = true,
	},

	["handcuffs_key"] = {
		label = "Handcuff Key",
		weight = 50,
		stack = true,
		close = true,
	},

	["as_xray_clipboard_01"] = {
		label = "X-Ray Clipboard",
		weight = 100,
		stack = true,
		close = true,
	},

	["as_xray_clipboard_02"] = {
		label = "X-Ray Clipboard",
		weight = 100,
		stack = true,
		close = true,
	},

	["as_xray_clipboard_03"] = {
		label = "X-Ray Clipboard",
		weight = 100,
		stack = true,
		close = true,
	},

	["plt_walking_stick"] = {
		label = "Walking Stick",
		weight = 900,
		stack = true,
		close = true,
	},

	["plt_medical_bag"] = {
		label = "Medical Bag",
		weight = 2000,
		stack = true,
		close = true,
	},

	["plt_antibiotics"] = {
		label = "Antibiotics",
		weight = 100,
		stack = true,
		close = true,
	},

	["plt_bandage"] = {
		label = "Bandage",
		weight = 100,
		stack = true,
		close = true,
	},

	["plt_bp_monitor"] = {
		label = "Blood Pressure Monitor",
		weight = 500,
		stack = true,
		close = true,
	},

	["plt_cane"] = {
		label = "Cane",
		weight = 900,
		stack = true,
		close = true,
	},

	["plt_crutches"] = {
		label = "Crutches",
		weight = 1100,
		stack = true,
		close = true,
	},

	["plt_ems_certificate"] = {
		label = "EMS Certificate",
		weight = 10,
		stack = true,
		close = true,
	},

	["iak_wheelchair"] = {
		label = "Wheelchair",
		weight = 2500,
		stack = true,
		close = true,
	},

	["plt_medkit"] = {
		label = "Medical Kit",
		weight = 500,
		stack = true,
		close = true,
	},

	["plt_painkillers"] = {
		label = "Painkillers",
		weight = 50,
		stack = true,
		close = true,
	},

	["plt_painkillers_adv"] = {
		label = "Advanced Painkillers",
		weight = 50,
		stack = true,
		close = true,
	},

	["plt_prescription"] = {
		label = "Prescription",
		weight = 10,
		stack = true,
		close = true,
	},

	["plt_surgical_kit"] = {
		label = "Surgical Kit",
		weight = 1000,
		stack = true,
		close = true,
	},

	["plt_surgical_scissors"] = {
		label = "Surgical Scissors",
		weight = 200,
		stack = true,
		close = true,
	},

	["as_xray_clipboard_04"] = {
		label = "X-Ray Clipboard",
		weight = 100,
		stack = true,
		close = true,
	},

	["plt_oxygen_mask"] = {
		label = "Oxygen Mask",
		weight = 300,
		stack = true,
		close = true,
	},

	["plt_fireextinguisher"] = {
		label = "Fire Extinguisher",
		weight = 2000,
		stack = true,
		close = true,
	},

	["plt_flashlight"] = {
		label = "Flashlight",
		weight = 500,
		stack = true,
		close = true,
	},

	["plt_stretcher"] = {
		label = "Stretcher",
		weight = 5000,
		stack = true,
		close = true,
	},

	["plt_radio"] = {
		label = "Radio",
		weight = 200,
		stack = true,
		close = true,
	},
}