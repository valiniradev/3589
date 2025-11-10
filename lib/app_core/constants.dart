import 'dart:ui';

final List<Map<String, String>> cards = [
  {
    "card": "card1",
    "riddle":
        "Scarlet skirts swirl as my claws tap the beat—feathers flare while I twirl across the coop. Who am I?",
  },
  {
    "card": "card2",
    "riddle":
        "A halo above, soft white wings below—my clucks bring comfort from the clouds. Who am I?",
  },
  {
    "card": "card3",
    "riddle":
        "Chalk on my wingtips, a lesson on the board—line up, hatchlings, it's time to learn. Who am I?",
  },
  {
    "card": "card4",
    "riddle":
        "I fill the yard with melody—beak open, strings or keys at the ready, rhythm in my feathers. Who am I?",
  },
  {
    "card": "card5",
    "riddle":
        "Apron tied, pan sizzling, whisk at the ready—tonight the coop dines well. Who am I?",
  },
  {
    "card": "card6",
    "riddle":
        "I guard a glittering trio—sun-bright ovals that promise fortune beneath my wings. Who am I?",
  },
  {
    "card": "card7",
    "riddle":
        "Steel feathers and a shining helm—I strut to battle with visor low and courage high. Who am I?",
  },
  {
    "card": "card8",
    "riddle":
        "Warm oven glow and flaky crusts—my beak beams as I present a fresh-baked triumph. Who am I?",
  },
  {
    "card": "card9",
    "riddle":
        "Quiet perch, deep thoughts—scrolls, sages' sayings, and wisdom in every cluck. Who am I?",
  },
  {
    "card": "card10",
    "riddle":
        "I shake seeds that sing—two rattling gourds set the whole barn dancing. Who am I?",
  },
  {
    "card": "card11",
    "riddle":
        "Boots, lasso, and dusty trails—I wrangle trouble at high noon. Who am I?",
  },
  {
    "card": "card12",
    "riddle":
        "Map in wing, compass in beak—new paths call beyond the fence line. Who am I?",
  },
  {
    "card": "card13",
    "riddle":
        "Two hearts, two beaks, one rhythm—side by side we strut in perfect step. Who are we?",
  },
  {
    "card": "card14",
    "riddle":
        "With a proud flourish I present the plate—steam rising, flavors crowing. Who am I?",
  },
  {
    "card": "card15",
    "riddle":
        "Six strings hum beneath a wide-brim hat; a scarlet scarf flutters to the country beat. Who am I?",
  },
  {
    "card": "card16",
    "riddle":
        "Staff raised, words of power on my tongue—sparks fly where my feathers point. Who am I?",
  },
  {
    "card": "card17",
    "riddle":
        "Cape snapping like wings in the wind—I rush toward danger to save the coop. Who am I?",
  },
  {
    "card": "card18",
    "riddle":
        "Burdened but steady, I carry the load—packs piled high, pace never broken. Who am I?",
  },
  {
    "card": "card19",
    "riddle":
        "Polishing steel for a greater crest—I fetch, I train, I ready the armor. Who am I?",
  },
  {
    "card": "card20",
    "riddle":
        "Pots clatter, lids chatter—my toolkit is copper and cast iron. Who am I?",
  },
  {
    "card": "card21",
    "riddle":
        "Constellations in my cloak and galaxies in my gaze—I cast spells by starlight. Who am I?",
  },
  {
    "card": "card22",
    "riddle":
        "Cards up my wing, a wink and a grin—pranks and illusions leave the barn baffled. Who am I?",
  },
  {
    "card": "card23",
    "riddle":
        "Goggles on, beakers bubble—ideas hatch under the lab lamp. Who am I?",
  },
  {
    "card": "card24",
    "riddle":
        "Crown gleaming, scepter raised—I rule the roost from a feathered throne. Who am I?",
  },
  {
    "card": "card25",
    "riddle":
        "Round as a harvest moon, I waddle with pride—plenty on my plate and time on my side. Who am I?",
  },
  {
    "card": "card26",
    "riddle":
        "Twin irons spin in my wings—best not to ruffle my feathers at sundown. Who am I?",
  },
  {
    "card": "card27",
    "riddle":
        "I shake and shimmy to a rattling beat—every step a fiesta in the coop. Who am I?",
  },
  {
    "card": "card28",
    "riddle":
        "A bow sings while strings weep—my music glides like flight at dusk. Who am I?",
  },
  {
    "card": "card29",
    "riddle":
        "Masks and spotlight, curtains rise—my clucks become characters upon the stage. Who am I?",
  },
  {
    "card": "card30",
    "riddle":
        "Blade in one wing, arcane light in the other—I fight with steel and spell alike. Who am I?",
  },
  {
    "card": "card31",
    "riddle":
        "Coins for contract, grit for pay—where the battle is, there I go. Who am I?",
  },
  {
    "card": "card32",
    "riddle":
        "Still pond, slow breath—my mind is a quiet roost untouched by storms. Who am I?",
  },
  {
    "card": "card33",
    "riddle":
        "Top hat tilt, spotlight bright—applause hatches wherever I appear. Who am I?",
  },
  {
    "card": "card34",
    "riddle":
        "Majestic wings and a hunter's gaze—I guard a single sun-bright prize. Who am I?",
  },
  {
    "card": "card35",
    "riddle":
        "Straw hat, overalls, and dawn chores—I tend the seeds that feed the flock. Who am I?",
  },
];

// Daily Wisdom Rewards
const List<Map<String, dynamic>> days = [
  {
    "day": 1,
    "wisdom": "The journey of a thousand miles begins with one step.",
    "coins": 10,
  },
  {"day": 2, "wisdom": "Fall down seven times, stand up eight.", "coins": 20},
  {
    "day": 3,
    "wisdom":
        "The best time to plant a tree was 20 years ago. The second best time is now.",
    "coins": 30,
  },
  {
    "day": 4,
    "wisdom":
        "When the winds of change blow, some build walls, others build windmills.",
    "coins": 40,
  },
  {
    "day": 5,
    "wisdom":
        "A diamond is merely a lump of coal that handled stress exceptionally well.",
    "coins": 50,
  },
  {
    "day": 6,
    "wisdom": "The river that survives is the one that bends.",
    "coins": 60,
  },
  {"day": 7, "wisdom": "Empty your cup so that it may be filled.", "coins": 70},
  {
    "day": 8,
    "wisdom":
        "The wise find pleasure in water; the virtuous find pleasure in hills.",
    "coins": 10,
  },
  {
    "day": 9,
    "wisdom": "Peace comes from within. Do not seek it without.",
    "coins": 20,
  },
  {"day": 10, "wisdom": "What we think, we become.", "coins": 30},
  {
    "day": 11,
    "wisdom":
        "The present moment is the only time over which we have dominion.",
    "coins": 40,
  },
  {
    "day": 12,
    "wisdom":
        "If you want to know your past, look at your present. If you want to know your future, look at your present.",
    "coins": 50,
  },
  {
    "day": 13,
    "wisdom":
        "Do not dwell in the past, do not dream of the future, concentrate the mind on the present moment.",
    "coins": 60,
  },
  {
    "day": 14,
    "wisdom":
        "Three things cannot be long hidden: the sun, the moon, and the truth.",
    "coins": 70,
  },
  {
    "day": 15,
    "wisdom": "The sage does not try anything yet nothing is left undone.",
    "coins": 10,
  },
  {
    "day": 16,
    "wisdom": "Nature does not hurry, yet everything is accomplished.",
    "coins": 20,
  },
  {
    "day": 17,
    "wisdom":
        "A good traveler has no fixed plans and is not intent upon arriving.",
    "coins": 30,
  },
  {
    "day": 18,
    "wisdom":
        "At the center of your being you have the answer; you know who you are and you know what you want.",
    "coins": 40,
  },
  {
    "day": 19,
    "wisdom":
        "He who knows others is wise; he who knows himself is enlightened.",
    "coins": 50,
  },
  {
    "day": 20,
    "wisdom": "The soft overcomes the hard, the slow overcomes the fast.",
    "coins": 60,
  },
  {
    "day": 21,
    "wisdom":
        "Water is fluid, soft, and yielding. But water will wear away rock.",
    "coins": 70,
  },
  {
    "day": 22,
    "wisdom":
        "It does not matter how slowly you go as long as you do not stop.",
    "coins": 10,
  },
  {
    "day": 23,
    "wisdom":
        "Our greatest glory is not in never falling, but in rising every time we fall.",
    "coins": 20,
  },
  {
    "day": 24,
    "wisdom":
        "The man who moves a mountain begins by carrying away small stones.",
    "coins": 30,
  },
  {
    "day": 25,
    "wisdom": "Study the past if you would define the future.",
    "coins": 40,
  },
  {
    "day": 26,
    "wisdom":
        "Choose a job you love, and you will never have to work a day in your life.",
    "coins": 50,
  },
  {
    "day": 27,
    "wisdom": "Everything has beauty, but not everyone sees it.",
    "coins": 60,
  },
  {
    "day": 28,
    "wisdom": "Real knowledge is to know the extent of one's ignorance.",
    "coins": 70,
  },
  {
    "day": 29,
    "wisdom":
        "The superior man is modest in his speech but exceeds in his actions.",
    "coins": 10,
  },
  {
    "day": 30,
    "wisdom": "To see what is right and not do it is want of courage.",
    "coins": 20,
  },
  {
    "day": 31,
    "wisdom": "The greatest victory is that which requires no battle.",
    "coins": 100,
  },
];

final blackAndWhiteFilter = ColorFilter.matrix(<double>[
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0,
  0,
  0,
  1,
  0,
]);

final List<Map<String, dynamic>> achievements = [
  {
    "name": "Egg Cracker",
    "description": "Break your first egg in the Daily Bonus",
    "reward": 5,
  },
  {
    "name": "Beginner's Luck",
    "description": "Complete the Beginner level",
    "reward": 5,
  },
  {
    "name": "Daily Digger",
    "description": "Collect the daily bonus for 7 consecutive days",
    "reward": 10,
  },

  {
    "name": "Easy Does It",
    "description": "Complete the Easy level",
    "reward": 10,
  },
  {
    "name": "Intermediate Master",
    "description": "Complete the Intermediate level",
    "reward": 15,
  },
  {
    "name": "Advanced Challenge",
    "description": "Complete the Advanced level",
    "reward": 20,
  },
  {
    "name": "Expert Ace",
    "description": "Complete the Expert level",
    "reward": 25,
  },
  {
    "name": "Master of the Cards",
    "description": "Complete the Master level",
    "reward": 30,
  },
  {
    "name": "Skin Enthusiast",
    "description": "Buy your first skin from the shop",
    "reward": 10,
  },
  {
    "name": "Star Collector",
    "description": "Achieve three stars on all stages",
    "reward": 50,
  },
];


 const int firstLevel = 9;
 const int secondLevel = 16;
 const int thirdLevel = 16;
 const int fourthFifthSixthLevel = 25;
