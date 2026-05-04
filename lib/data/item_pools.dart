import 'dart:math';
import '../models/bin_type.dart';
import '../models/waste_item.dart';

// Explicit WasteItem for bra (removed used brip, worn out bra)

class _ImageSourceConfig {
  const _ImageSourceConfig({
    required this.basePath,
    this.categoryCounts = const <String, int>{},
    this.directFiles = const <String>[],
  });

  final String basePath;
  final Map<String, int> categoryCounts;
  final List<String> directFiles;
}

// Base item templates - these define waste types and their correct bins
// Actual image paths are randomized at spawn time
class ItemPools {
                // --- Level 12 (Corridor) Waste Items ---
                static const corridorDeadInsect = WasteItem(
                  name: 'Dead Insect',
                  imagePath: 'assets/images/school/corridor/dead insect.png',
                  correctBinType: BinType.biodegradable,
                  educationalFact: 'Dead insects are organic and will naturally decompose, so they are biodegradable.',
                );
                static const corridorDriedLeaves = WasteItem(
                  name: 'Dried Leaves',
                  imagePath: 'assets/images/school/corridor/dried leaves.png',
                  correctBinType: BinType.biodegradable,
                  educationalFact: 'Dried leaves are plant matter and will break down naturally.',
                );
                static const corridorRottenPencil = WasteItem(
                  name: 'Rotten Pencil',
                  imagePath: 'assets/images/school/corridor/rotten pencil.png',
                  correctBinType: BinType.biodegradable,
                  educationalFact: 'Wooden pencils, especially when rotting, are biodegradable.',
                );
                static const corridorBoardScraps = WasteItem(
                  name: 'Board Scraps',
                  imagePath: 'assets/images/school/corridor/Board Scraps.png',
                  correctBinType: BinType.recyclable,
                  educationalFact: 'Clean cardboard or illustration board scraps are recyclable.',
                );
                static const corridorScratchPapers = WasteItem(
                  name: 'Scratch Papers',
                  imagePath: 'assets/images/school/corridor/scratch_papers.png',
                  correctBinType: BinType.recyclable,
                  educationalFact: 'Clean scratch paper can be recycled.',
                );
                static const corridorUsedBottles = WasteItem(
                  name: 'Used Bottles',
                  imagePath: 'assets/images/school/corridor/used bottles.png',
                  correctBinType: BinType.recyclable,
                  educationalFact: 'Clean plastic or glass bottles are recyclable.',
                );
                static const corridorBrokenTablet = WasteItem(
                  name: 'Broken Tablet',
                  imagePath: 'assets/images/school/corridor/broken tablet.png',
                  correctBinType: BinType.hazardous,
                  educationalFact: 'Tablets are e-waste and may contain hazardous batteries.',
                );
                static const corridorDestroyedHandKnife = WasteItem(
                  name: 'Destroyed Hand Knife',
                  imagePath: 'assets/images/school/corridor/destroyed hand knife.png',
                  correctBinType: BinType.hazardous,
                  educationalFact: 'Broken knives are sharps and should be disposed of as hazardous waste.',
                );
                static const corridorDestroyedLaptop = WasteItem(
                  name: 'Destroyed Laptop',
                  imagePath: 'assets/images/school/corridor/destroyed laptop.png',
                  correctBinType: BinType.hazardous,
                  educationalFact: 'Laptops are e-waste and may contain hazardous materials.',
                );
                static const corridorUsedBulbss = WasteItem(
                  name: 'Used Bulbs',
                  imagePath: 'assets/images/school/corridor/used bulbss.png',
                  correctBinType: BinType.hazardous,
                  educationalFact: 'Used bulbs may contain mercury and should be treated as hazardous waste.',
                );
                static const corridorWornOutLighter = WasteItem(
                  name: 'Worn Out Lighter',
                  imagePath: 'assets/images/school/corridor/worn out lighter.png',
                  correctBinType: BinType.hazardous,
                  educationalFact: 'Lighters may contain flammable gas and are hazardous waste.',
                );
                static const corridorWornOutWires = WasteItem(
                  name: 'Worn Out Wires',
                  imagePath: 'assets/images/school/corridor/worn out wires.png',
                  correctBinType: BinType.hazardous,
                  educationalFact: 'Worn out wires are e-waste and should be disposed of as hazardous waste.',
                );
                static const corridorBrokenSunGlass = WasteItem(
                  name: 'Broken Sun Glass',
                  imagePath: 'assets/images/school/corridor/broken sun glass.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Broken sunglasses are mixed materials and should go in the residual bin.',
                );
                static const corridorCandyWrappers = WasteItem(
                  name: 'Candy Wrappers',
                  imagePath: 'assets/images/school/corridor/candy wrappers.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Candy wrappers are not recyclable and belong in the residual bin.',
                );
                static const corridorCandyWrapper = WasteItem(
                  name: 'Candy Wrapper',
                  imagePath: 'assets/images/school/corridor/candyWrapper.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Candy wrappers are not recyclable and belong in the residual bin.',
                );
                static const corridorCigaretteButt = WasteItem(
                  name: 'Cigarette Butt',
                  imagePath: 'assets/images/school/corridor/ciggarette butt.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Cigarette butts are not recyclable and should go in the residual bin.',
                );
                static const corridorDestroyedLaces = WasteItem(
                  name: 'Destroyed Laces',
                  imagePath: 'assets/images/school/corridor/destroyed laces.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Textile laces are not recyclable and should go in the residual bin.',
                );
                
                static const corridorDust = WasteItem(
                  name: 'Dust',
                  imagePath: 'assets/images/school/corridor/dust.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Dust and small debris belong in the residual bin.',
                );
                static const corridorEmptyMilkteaCup = WasteItem(
                  name: 'Empty Milktea Cup',
                  imagePath: 'assets/images/school/corridor/empty milktea cup.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Soiled cups are not recyclable and should go in the residual bin.',
                );
                static const corridorPlasticSnackWrapper = WasteItem(
                  name: 'Plastic Snack Wrapper',
                  imagePath: 'assets/images/school/corridor/Plastic Snack Wrapper.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Plastic snack wrappers are not recyclable and should go in the residual bin.',
                );
                static const corridorRottenWhiteboardEraser = WasteItem(
                  name: 'Rotten Whiteboard Eraser',
                  imagePath: 'assets/images/school/corridor/rotten whiteboard ereaser.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Mixed foam/wood/plastic erasers are not recyclable and should go in the residual bin.',
                );
                static const corridorUsedBandAid = WasteItem(
                  name: 'Used Band Aid',
                  imagePath: 'assets/images/school/corridor/used band aid.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Used band aids are sanitary waste and should go in the residual bin.',
                );
                // static const corridorUsedBrip = WasteItem(
                //   name: 'Used Brip',
                //   imagePath: 'assets/images/school/corridor/used brip.png',
                //   correctBinType: BinType.residual,
                //   educationalFact: 'Used brip (bra) is textile waste and should go in the residual bin.',
                // );
                static const corridorUsedChalks = WasteItem(
                  name: 'Used Chalks',
                  imagePath: 'assets/images/school/corridor/used chalks.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Used chalks are not recyclable and should go in the residual bin.',
                );
                static const corridorUsedDestroyedPen = WasteItem(
                  name: 'Used Destroyed Pen',
                  imagePath: 'assets/images/school/corridor/used destroyed pen.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Mixed plastics and ink pens are not recyclable and should go in the residual bin.',
                );
                static const corridorUsedJuiceWrappers = WasteItem(
                  name: 'Used Juice Wrappers',
                  imagePath: 'assets/images/school/corridor/used juice warppers.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Juice wrappers are usually foil-lined plastic and are not recyclable.',
                );
                static const corridorUsedNapkin = WasteItem(
                  name: 'Used Napkin',
                  imagePath: 'assets/images/school/corridor/used napkin.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Used napkins are soiled paper and should go in the residual bin.',
                );
                static const corridorUsedRags = WasteItem(
                  name: 'Used Rags',
                  imagePath: 'assets/images/school/corridor/used rags.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Soiled textile rags are not recyclable and should go in the residual bin.',
                );
                static const corridorUsedSocks = WasteItem(
                  name: 'Used Socks',
                  imagePath: 'assets/images/school/corridor/used socks.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Used socks are textile waste and should go in the residual bin.',
                );
                static const corridorUsedStraw = WasteItem(
                  name: 'Used Straw',
                  imagePath: 'assets/images/school/corridor/used straw.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Single-use plastic straws are not recyclable and should go in the residual bin.',
                );
                static const corridorUsedTissue = WasteItem(
                  name: 'Used Tissue',
                  imagePath: 'assets/images/school/corridor/used tissue.png',
                  correctBinType: BinType.residual,
                  educationalFact: 'Soiled tissue paper cannot be recycled and should go in the residual bin.',
                );
                // static const corridorWornOutBra = WasteItem(
                //   name: 'Worn Out Bra',
                //   imagePath: 'assets/images/school/corridor/worn out bra.png',
                //   correctBinType: BinType.residual,
                //   educationalFact: 'Worn out bras are mixed textiles and wires and should go in the residual bin.',
                // );
        // --- Level 11 (Library) Waste Items ---
        static const libraryPencilShavings = WasteItem(
          name: 'Pencil Shavings',
          imagePath: 'assets/images/school/Library/Pencil Shavings.png',
          correctBinType: BinType.biodegradable,
          educationalFact: 'Pencil shavings are organic and can decompose, so they belong in the biodegradable bin.',
        );
        static const libraryRottenBook = WasteItem(
          name: 'Rotten Book',
          imagePath: 'assets/images/school/Library/rotten book.png',
          correctBinType: BinType.biodegradable,
          educationalFact: 'Heavily decomposed or moldy books are best treated as biodegradable waste.',
        );
        static const libraryRottenRibbon = WasteItem(
          name: 'Rotten Ribbon',
          imagePath: 'assets/images/school/Library/rotten ribon.png',
          correctBinType: BinType.residual,
          educationalFact: 'Synthetic/plastic ribbons are residual. Natural fiber ribbons are biodegradable.',
        );
        static const libraryCandyWrapper = WasteItem(
          name: 'Candy Wrapper',
          imagePath: 'assets/images/school/Library/candyWrapper.png',
          correctBinType: BinType.residual,
          educationalFact: 'Most candy wrappers are not recyclable and belong in the residual bin unless marked recyclable.',
        );
        static const libraryCardboardCores = WasteItem(
          name: 'Cardboard Cores',
          imagePath: 'assets/images/school/Library/Cardboard Cores.png',
          correctBinType: BinType.recyclable,
          educationalFact: 'Cardboard cores are recyclable when clean and dry.',
        );
        static const libraryCrumpledPaper = WasteItem(
          name: 'Crumpled Paper',
          imagePath: 'assets/images/school/Library/crumpled paper.png',
          correctBinType: BinType.recyclable,
          educationalFact: 'Clean paper is recyclable. Avoid recycling if soiled.',
        );
        static const libraryOldNewspaperScraps = WasteItem(
          name: 'Old Newspaper Scraps',
          imagePath: 'assets/images/school/Library/Old Newspaper Scraps.png',
          correctBinType: BinType.recyclable,
          educationalFact: 'Newspaper scraps are recyclable as long as they are dry and clean.',
        );
        static const libraryTornPaper = WasteItem(
          name: 'Torn Paper',
          imagePath: 'assets/images/school/Library/teared paper.png',
          correctBinType: BinType.recyclable,
          educationalFact: 'Torn paper is recyclable if it is not contaminated with food or oil.',
        );
        static const libraryTrashMagazines = WasteItem(
          name: 'Trash Magazines',
          imagePath: 'assets/images/school/Library/trash magazines.png',
          correctBinType: BinType.recyclable,
          educationalFact: 'Magazines are recyclable paper waste. Remove plastic covers if possible.',
        );
        static const libraryUsedGraphPaper = WasteItem(
          name: 'Used Graph Paper',
          imagePath: 'assets/images/school/Library/used graph paper.png',
          correctBinType: BinType.recyclable,
          educationalFact: 'Used graph paper is recyclable if it is clean and not heavily marked with ink.',
        );
        static const libraryUsedStickyNotes = WasteItem(
          name: 'Used Sticky Notes',
          imagePath: 'assets/images/school/Library/Used Sticky Notes.png',
          correctBinType: BinType.residual,
          educationalFact: 'Sticky notes with adhesive are residual waste and not recyclable.',
        );
        static const libraryBrokenDisc = WasteItem(
          name: 'Broken Disc',
          imagePath: 'assets/images/school/Library/broken disc.png',
          correctBinType: BinType.residual,
          educationalFact: 'Broken discs are not recyclable and should be disposed of in the residual bin.',
        );
        static const libraryBrokenEarpods = WasteItem(
          name: 'Broken Earpods',
          imagePath: 'assets/images/school/Library/broken earpods.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Broken earpods are e-waste and should be disposed of as hazardous waste.',
        );
        static const libraryBrokenKeyboard = WasteItem(
          name: 'Broken Keyboard',
          imagePath: 'assets/images/school/Library/broken keyboard.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Broken keyboards are e-waste and should be disposed of as hazardous waste.',
        );
        static const libraryDebris = WasteItem(
          name: 'Debris',
          imagePath: 'assets/images/school/Library/debriss.png',
          correctBinType: BinType.residual,
          educationalFact: 'General debris is not recyclable and belongs in the residual bin.',
        );
        static const libraryDestroyedDrawer = WasteItem(
          name: 'Destroyed Drawer',
          imagePath: 'assets/images/school/Library/destroyed drawer.png',
          correctBinType: BinType.residual,
          educationalFact: 'Broken furniture parts are not recyclable and should be disposed of as residual waste.',
        );
        static const libraryDestroyedHeadset = WasteItem(
          name: 'Destroyed Headset',
          imagePath: 'assets/images/school/Library/destroyed headset.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Headsets are e-waste and should be disposed of as hazardous waste.',
        );
        static const libraryDestroyedMonitor = WasteItem(
          name: 'Destroyed Monitor',
          imagePath: 'assets/images/school/Library/destroyed monitor.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Monitors are e-waste and should be disposed of as hazardous waste.',
        );
        static const libraryDestroyedMouse = WasteItem(
          name: 'Destroyed Mouse',
          imagePath: 'assets/images/school/Library/destroyed mouse.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Mice are e-waste and should be disposed of as hazardous waste.',
        );
        static const libraryDestroyedPrinter = WasteItem(
          name: 'Destroyed Printer',
          imagePath: 'assets/images/school/Library/destroyed printer.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Printers are e-waste and should be disposed of as hazardous waste.',
        );
        static const libraryDestroyedSpeaker = WasteItem(
          name: 'Destroyed Speaker',
          imagePath: 'assets/images/school/Library/destroyed speaker.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Speakers are e-waste and should be disposed of as hazardous waste.',
        );
        static const libraryDriedHighlighter = WasteItem(
          name: 'Dried Highlighter',
          imagePath: 'assets/images/school/Library/dried higlighter.png',
          correctBinType: BinType.residual,
          educationalFact: 'Dried highlighters are not recyclable and belong in the residual bin.',
        );
        static const libraryDustBunnies = WasteItem(
          name: 'Dust Bunnies',
          imagePath: 'assets/images/school/Library/Dust_Bunnies.png',
          correctBinType: BinType.residual,
          educationalFact: 'Dust bunnies are not recyclable and should be disposed of in the residual bin.',
        );
        static const libraryUsedTape = WasteItem(
          name: 'Used Tape',
          imagePath: 'assets/images/school/Library/used tape.png',
          correctBinType: BinType.residual,
          educationalFact: 'Used tape is not recyclable and should be disposed of in the residual bin.',
        );
        static const libraryWornOutErasers = WasteItem(
          name: 'Worn-out Erasers',
          imagePath: 'assets/images/school/Library/Worn-out Erasers.png',
          correctBinType: BinType.residual,
          educationalFact: 'Worn-out erasers are not recyclable and belong in the residual bin.',
        );
        static const libraryDeadPaint = WasteItem(
          name: 'Dead Paint',
          imagePath: 'assets/images/school/Library/dead palnt.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Paint and chemicals are hazardous and require special disposal.',
        );
        static const libraryDriedInkCartridges = WasteItem(
          name: 'Dried Ink Cartridges',
          imagePath: 'assets/images/school/Library/Dried Ink Cartridges.png',
          correctBinType: BinType.hazardous,
          educationalFact: 'Ink cartridges contain chemical residue and should be treated as hazardous waste.',
        );
      static const libraryPrinter = WasteItem(
        name: 'Printer',
        imagePath: 'assets/images/school/Library/destroyed printer.png',
        correctBinType: BinType.hazardous,
        educationalFact: 'Printers are electronic waste and should be disposed of as hazardous e-waste.',
      );
    /// Populates the map with all possible school-generated image paths (levels 11–15)
    /// that are not already present, mapping them to a generic WasteItem stub for fallback.
    static void _populateSchoolGeneratedItems(Map<String, WasteItem> map) {
      // Helper to add direct files for a config
      void addDirectFiles(_ImageSourceConfig config, BinType defaultBin, String fallbackName) {
        for (final file in config.directFiles) {
          final String path = '${config.basePath}/$file';
          // Only add if not already present (never overwrite)
          if (!map.containsKey(path)) {
            map[path] = WasteItem(
              name: fallbackName,
              imagePath: path,
              correctBinType: defaultBin,
              educationalFact: 'School waste item.',
            );
          }
        }
      }

      void addCategoryImages(_ImageSourceConfig config, BinType defaultBin, String fallbackName) {
        config.categoryCounts.forEach((category, count) {
          for (int i = 1; i <= count; i++) {
            final String path = '${config.basePath}/$category/$category-$i.png';
            // Only add if not already present (never overwrite)
            if (!map.containsKey(path)) {
              map[path] = WasteItem(
                name: fallbackName,
                imagePath: path,
                correctBinType: defaultBin,
                educationalFact: 'School waste item.',
              );
            }
          }
        });
      }

      // Library (level 11)
      addDirectFiles(_libraryConfig, BinType.residual, 'library item');
      addCategoryImages(_libraryConfig, BinType.residual, 'library item');
      // Corridor (level 12)
      addDirectFiles(_corridorConfig, BinType.residual, 'corridor item');
      addCategoryImages(_corridorConfig, BinType.residual, 'corridor item');
      // Canteen (level 13)
      addDirectFiles(_canteenConfig, BinType.biodegradable, 'canteen item');
      for (final entry in _canteenConfig.categoryCounts.entries) {
        final BinType defaultBin = entry.key == 'can'
            ? BinType.recyclable
            : BinType.residual;
        final String fallbackName = entry.key == 'can'
            ? 'canteen can item'
            : 'canteen cup item';
        for (int i = 1; i <= entry.value; i++) {
          final String path = '${_canteenConfig.basePath}/${entry.key}/${entry.key}-$i.png';
          if (!map.containsKey(path)) {
            map[path] = WasteItem(
              name: fallbackName,
              imagePath: path,
              correctBinType: defaultBin,
              educationalFact: 'School waste item.',
            );
          }
        }
      }
      // Classroom (level 14)
      addDirectFiles(_classroomConfig, BinType.residual, 'classroom item');
      for (final entry in _classroomConfig.categoryCounts.entries) {
        final BinType defaultBin = entry.key == 'cardboard'
            ? BinType.recyclable
            : BinType.residual;
        final String fallbackName = entry.key == 'cardboard'
            ? 'classroom cardboard item'
            : 'classroom item';
        for (int i = 1; i <= entry.value; i++) {
          final String path = '${_classroomConfig.basePath}/${entry.key}/${entry.key}-$i.png';
          if (!map.containsKey(path)) {
            map[path] = WasteItem(
              name: fallbackName,
              imagePath: path,
              correctBinType: defaultBin,
              educationalFact: 'School waste item.',
            );
          }
        }
      }
      // Science Lab (level 15)
      addDirectFiles(_scienceLabConfig, BinType.hazardous, 'science lab item');
      // No categoryCounts for science lab
    }
  // Global map from imagePath to WasteItem for all items
  static final Map<String, WasteItem> imagePathToWasteItem = _buildImagePathToWasteItemMap();

  static Map<String, WasteItem> _buildImagePathToWasteItemMap() {
    final Map<String, WasteItem> map = {};
    void addAll(List<WasteItem> items) {
      for (final item in items) {
        map[item.imagePath] = item;
        // Special handling for generated furniture images (house levels)
        if (item.imagePath == 'furniture') {
          for (int i = 1; i <= 13; i++) {
            final String generatedPath = 'assets/images/house/furniture/furniture-$i.png';
            // furniture-6.png is a bonsai (Bio), not furniture
            if (i == 6) {
              map[generatedPath] = WasteItem(
                name: 'Bonsai',
                imagePath: generatedPath,
                correctBinType: BinType.biodegradable,
                educationalFact: 'Bonsai plants are biodegradable.',
              );
            } else {
              map[generatedPath] = item;
            }
          }
        }
      }
    }
    addAll(houseItemsAll);
    addAll(streetItems);
    addAll(libraryItems);
    addAll(corridorItems);
    addAll(canteenItems);
    addAll(classroomItems);
    addAll(scienceLabItems);

    // Populate school-generated category images (levels 11-15)
    _populateSchoolGeneratedItems(map);

    // Add any other pools here if needed
    return map;
  }
  static const appleCore = WasteItem(
    name: 'Apple Core',
    imagePath: 'assets/images/house/apple_core.png',
    correctBinType: BinType.biodegradable,
    educationalFact:
        'Apple cores naturally decompose, making them suitable for biodegradable waste.',
  );

  static const waterBottle = WasteItem(
    name: 'Water Bottle',
    imagePath: 'bottle',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Most PET water bottles are recyclable when emptied and rinsed.',
  );

  static const sodaBottle = WasteItem(
    name: 'Soda Bottle',
    imagePath: 'bottle',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Plastic soda bottles are usually recyclable in standard recycling bins.',
  );

  static const plasticBottle = WasteItem(
    name: 'Plastic Bottle',
    imagePath: 'bottle',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Clean plastic bottles are recyclable. Empty and rinse before sorting.',
  );

  static const notebookPaper = WasteItem(
    name: 'Newspaper',
    imagePath: 'paper_newspaper',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Clean paper sheets are recyclable and should be kept dry.',
  );

  static const paperBag = WasteItem(
    name: 'Paper Bag',
    imagePath: 'paper_bag',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Dry, clean paper bags usually belong in recyclable waste.',
  );

  static const aluminumCan = WasteItem(
    name: 'Aluminum Can',
    imagePath: 'can',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Aluminum cans are highly recyclable and should be separated from residual waste.',
  );

  static const foodCan = WasteItem(
    name: 'Food Can',
    imagePath: 'can',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Rinse food cans before recycling to reduce contamination.',
  );

  static const tinCan = WasteItem(
    name: 'Tin Can',
    imagePath: 'can',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Metal cans are recyclable and can be processed into new products.',
  );

  static const cardboardBox = WasteItem(
    name: 'Cardboard Box',
    imagePath: 'cardboard',
    correctBinType: BinType.recyclable,
    educationalFact: 'Clean cardboard is recyclable when flattened and dry.',
  );

  static const disposableCup = WasteItem(
    name: 'Disposable Cup',
    imagePath: 'cup',
    correctBinType: BinType.residual,
    educationalFact:
        'Many disposable cups are composite material and are usually residual waste.',
  );

  static const plasticBag = WasteItem(
    name: 'Plastic Bag',
    imagePath: 'plasticbag',
    correctBinType: BinType.residual,
    educationalFact:
        'Thin plastic bags are often not accepted in curbside recycling and go to residual waste.',
  );

  // Additional street-specific items using the new street folder assets
  static const streetBrokenSunGlass = WasteItem(
    name: 'Broken Glasses',
    imagePath: 'assets/images/street/broken sun glass.png',
    correctBinType: BinType.residual,
    educationalFact:
        'Broken glasses should be disposed of in the residual bin as they are not recyclable or hazardous.',
  );

  static const streetCandyWrapper = WasteItem(
    name: 'Wrapper',
    imagePath: 'assets/images/street/candyWrapper.png',
    correctBinType: BinType.residual,
    educationalFact:
        'Candy wrappers are residual waste and should be thrown away properly.',
  );

  static const streetCigaretteButt = WasteItem(
    name: 'Cigarette Butt',
    imagePath: 'assets/images/street/ciggarette butt.png',
    correctBinType: BinType.residual,
    educationalFact:
        'Cigarette butts are common street litter and belong in residual waste.',
  );

  static const streetDestroyedHandKnife = WasteItem(
    name: 'Knife',
    imagePath: 'assets/images/street/destroyed hand knife.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Broken blades are hazardous and require careful handling.',
  );

  static const streetDriedLeaves = WasteItem(
    name: 'Leaves',
    imagePath: 'assets/images/street/dried leaves.png',
    correctBinType: BinType.biodegradable,
    educationalFact:
        'Dry leaves are biodegradable and can be composted.',
  );

  static const streetDust = WasteItem(
    name: 'Dust',
    imagePath: 'assets/images/street/dust.png',
    correctBinType: BinType.residual,
    educationalFact:
        'Dust and small debris belong in residual waste.',
  );

  static const streetEmptyMilkTeaCup = WasteItem(
    name: 'Cup',
    imagePath: 'assets/images/street/empty milktea cup.png',
    correctBinType: BinType.residual,
    educationalFact:
        'Disposable drink cups are usually residual waste.',
  );

  static const streetOldNewspaper = WasteItem(
    name: 'Newspaper',
    imagePath: 'assets/images/street/old_newspaper.png',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Newspapers are recyclable when kept dry.',
  );

  static const streetTinCan = WasteItem(
    name: 'Can',
    imagePath: 'assets/images/street/tin_can.png',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Metal cans are recyclable and should be separated from residual waste.',
  );

  static const streetUsedBandAid = WasteItem(
    name: 'Band Aid',
    imagePath: 'assets/images/street/used band aid.png',
    correctBinType: BinType.residual,
    educationalFact:
      'Used bandages are residual waste and should be disposed of properly.',
  );

  static const streetUsedBottles = WasteItem(
    name: 'Bottle',
    imagePath: 'assets/images/street/used bottles.png',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Used plastic bottles can be recycled when emptied and rinsed.',
  );

  static const streetUsedBulbs = WasteItem(
    name: 'Bulb',
    imagePath: 'assets/images/street/used bulbss.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Used bulbs can contain hazardous materials and need special disposal.',
  );

  static const streetUsedNapkin = WasteItem(
    name: 'Napkin',
    imagePath: 'assets/images/street/used napkin.png',
    correctBinType: BinType.residual,
    educationalFact:
      'Used napkins should be disposed of in the residual bin.',
  );

  static const streetUsedStraw = WasteItem(
    name: 'Straw',
    imagePath: 'assets/images/street/used straw.png',
    correctBinType: BinType.residual,
    educationalFact:
        'Disposable straws are usually residual waste.',
  );

  static const streetUsedCondom = WasteItem(
    name: 'Condom',
    imagePath: 'assets/images/street/used_cond.png',
    correctBinType: BinType.residual,
    educationalFact:
        'Personal hygiene waste belongs in the residual bin.',
  );

  static const streetUsedTissue = WasteItem(
    name: 'Tissue',
    imagePath: 'assets/images/street/used_tissue_paper.png',
    correctBinType: BinType.residual,
    educationalFact:
      'Used tissue paper should be disposed of in the residual bin.',
  );

  static const streetWornOutLighter = WasteItem(
    name: 'Lighter',
    imagePath: 'assets/images/street/worn out lighter.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Worn-out lighters are hazardous and should be discarded carefully.',
  );

  static const oldShirt = WasteItem(
    name: 'Old Shirt',
    imagePath: 'clothes',
    correctBinType: BinType.residual,
    educationalFact:
        'Worn-out textiles not suitable for donation are often handled as residual waste.',
  );

  static const brokenChair = WasteItem(
    name: 'Broken Chair',
    imagePath: 'furniture',
    correctBinType: BinType.residual,
    educationalFact:
        'Mixed-material furniture is usually not recyclable in standard bins.',
  );

  static const usedBattery = WasteItem(
    name: 'Used Battery',
    imagePath: 'electronics',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Batteries can leak toxic chemicals and must be handled as hazardous waste.',
  );

  static const brokenBulb = WasteItem(
    name: 'Broken Bulb',
    imagePath: 'electronics',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Broken bulbs may contain hazardous substances and need special disposal.',
  );

  static const crackedTablet = WasteItem(
    name: 'Cracked Tablet',
    imagePath: 'electronics',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Small electronics are e-waste and must go to hazardous collection points.',
  );

  static const oldKeyboard = WasteItem(
    name: 'Old Keyboard',
    imagePath: 'electronics',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Electronic accessories contain mixed materials and should be treated as e-waste.',
  );

  // Science Lab items
  static const aluminumFoil = WasteItem(
    name: 'Aluminum Foil',
    imagePath: 'assets/images/school/science lab/Aluminum Foil.png',
    correctBinType: BinType.residual,
    educationalFact:
      'Used aluminum foil is often contaminated in the lab and should go in the residual bin.',
  );

  static const brokenGlass = WasteItem(
    name: 'Broken Glass',
    imagePath: 'assets/images/school/science lab/broken glass.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Broken glass is hazardous waste and must be handled with care in specialized containers.',
  );

  static const brokenTube = WasteItem(
    name: 'Broken Tube',
    imagePath: 'assets/images/school/science lab/broken used tube.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Broken laboratory glassware is hazardous and must be disposed of safely.',
  );

  static const emptyPlasticBottles = WasteItem(
    name: 'Empty Plastic Bottles',
    imagePath: 'assets/images/school/science lab/Empty plastic bottles,.png',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Clean plastic bottles should be rinsed before recycling to reduce contamination.',
  );

  static const labGloves = WasteItem(
    name: 'Gloves',
    imagePath: 'assets/images/school/science lab/gloves.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Used laboratory gloves may be contaminated and should be treated as hazardous waste.',
  );

  static const microscopeSlideCovers = WasteItem(
    name: 'Slide Covers',
    imagePath: 'assets/images/school/science lab/Microscope Slide Covers.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Laboratory glass slides and covers may contain biological hazards and require special disposal.',
  );

  static const stainedCloth = WasteItem(
    name: 'Stained Cloth',
    imagePath: 'assets/images/school/science lab/stained cloth.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Lab cloths contaminated with chemicals or biological materials are hazardous waste.',
  );

  static const sterileWrapper = WasteItem(
    name: 'Sterile Wrapper',
    imagePath: 'assets/images/school/science lab/Sterile Wrapper.png',
    correctBinType: BinType.residual,
    educationalFact:
      'Sterile wrappers are contaminated packaging and should go in the residual bin.',
  );

  static const labSyringe = WasteItem(
    name: 'Syringe',
    imagePath: 'assets/images/school/science lab/syringe.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Used syringes are sharp hazardous waste that must go in specialized sharps containers.',
  );

  static const boxPackage = WasteItem(
    name: 'Box Package',
    imagePath: 'assets/images/school/science lab/used box pacakge.png',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Cardboard packaging can be recycled if it is clean and dry.',
  );

  static const cottonSwabs = WasteItem(
    name: 'Cotton Swabs',
    imagePath: 'assets/images/school/science lab/used Cotton Swabs.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Used cotton swabs contaminated with biological material should be treated as hazardous waste.',
  );

  static const labFacemask = WasteItem(
    name: 'Facemask',
    imagePath: 'assets/images/school/science lab/used facemask.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Used protective masks may contain biological hazards and must be disposed of safely.',
  );

  static const paperManuals = WasteItem(
    name: 'Paper Manuals',
    imagePath: 'assets/images/school/science lab/used Paper Manuals.png',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Paper documents can be recycled if they are clean and dry.',
  );

  static const petriDishes = WasteItem(
    name: 'Petri Dishes',
    imagePath: 'assets/images/school/science lab/Used Petri Dishes (2).png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Used petri dishes contaminated with biological cultures must be sterilized or treated as hazardous waste.',
  );

  static const plasticPipettes = WasteItem(
    name: 'Plastic Pipettes',
    imagePath: 'assets/images/school/science lab/used Plastic PipettesDroppers.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Laboratory pipettes contaminated with chemicals or biological materials are hazardous waste.',
  );

  // School Level 11 - Library items
  static const libraryCan = WasteItem(
    name: 'Can',
    imagePath: 'can',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Metal cans are recyclable and should be separated from other waste.',
  );

  static const libraryCup = WasteItem(
    name: 'Cup',
    imagePath: 'cup',
    correctBinType: BinType.residual,
    educationalFact:
        'Disposable cups are often composite material and are usually residual waste.',
  );

  static const libraryCardboard = WasteItem(
    name: 'Cardboard',
    imagePath: 'cardboard',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Clean cardboard is recyclable when flattened and dry.',
  );

  // School Level 12 - Corridor items
  static const corridorCardboard = WasteItem(
    name: 'Cardboard',
    imagePath: 'cardboard',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Clean cardboard is recyclable when flattened and dry.',
  );

  static const corridorCup = WasteItem(
    name: 'Cup',
    imagePath: 'cup',
    correctBinType: BinType.residual,
    educationalFact:
        'Disposable cups are often composite material and are usually residual waste.',
  );

  static const corridorLighter = WasteItem(
    name: 'Lighter',
    imagePath: 'assets/images/school/corridor/worn out lighter.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Worn-out lighters are hazardous and should be discarded carefully.',
  );

  static const corridorTablet = WasteItem(
    name: 'Cracked Tablet',
    imagePath: 'assets/images/school/corridor/broken tablet.png',
    correctBinType: BinType.hazardous,
    educationalFact:
        'Small electronics are e-waste and must go to hazardous collection points.',
  );

  // School Level 13 - Canteen items
  static const canteenCan = WasteItem(
    name: 'Can',
    imagePath: 'can',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Metal cans are recyclable and should be separated from other waste.',
  );

  static const canteenCup = WasteItem(
    name: 'Cup',
    imagePath: 'cup',
    correctBinType: BinType.residual,
    educationalFact:
        'Disposable cups are often composite material and are usually residual waste.',
  );

  // School Level 14 - Classroom items
  static const classroomCardboard = WasteItem(
    name: 'Cardboard',
    imagePath: 'cardboard',
    correctBinType: BinType.recyclable,
    educationalFact:
        'Clean cardboard is recyclable when flattened and dry.',
  );

  // Additional items for fallback image randomization
  static const libraryItem = WasteItem(
    name: 'Item',
    imagePath: 'library_misc',
    correctBinType: BinType.residual,
    educationalFact: 'School library waste.',
  );

  static const corridorItem = WasteItem(
    name: 'Item',
    imagePath: 'corridor_misc',
    correctBinType: BinType.residual,
    educationalFact: 'School corridor waste.',
  );

  static const canteenItem = WasteItem(
    name: 'Item',
    imagePath: 'canteen_misc',
    correctBinType: BinType.residual,
    educationalFact: 'School canteen waste.',
  );

  static const classroomItem = WasteItem(
    name: 'Item',
    imagePath: 'classroom_misc',
    correctBinType: BinType.residual,
    educationalFact: 'School classroom waste.',
  );

  // Additional school items with explicit paths
  static const libraryBook = WasteItem(
    name: 'Book',
    imagePath: 'assets/images/school/Library/rotten book.png',
    correctBinType: BinType.residual,
    educationalFact: 'Old damaged books are residual waste.',
  );

  static const libraryPaper = WasteItem(
    name: 'Paper',
    imagePath: 'assets/images/school/Library/crumpled paper.png',
    correctBinType: BinType.recyclable,
    educationalFact: 'Clean paper is recyclable.',
  );

  static const libraryShavings = WasteItem(
    name: 'Pencil Shavings',
    imagePath: 'assets/images/school/Library/Pencil Shavings.png',
    correctBinType: BinType.residual,
    educationalFact: 'Pencil shavings are too small and contaminated to recycle, so they belong in the residual bin.',
  );

  static const libraryNewspaperScraps = WasteItem(
    name: 'Newspaper Scraps',
    imagePath: 'assets/images/school/Library/Old Newspaper Scraps.png',
    correctBinType: BinType.recyclable,
    educationalFact: 'Newspaper scraps are recyclable.',
  );

  static const libraryMagazines = WasteItem(
    name: 'Magazines',
    imagePath: 'assets/images/school/Library/trash magazines.png',
    correctBinType: BinType.recyclable,
    educationalFact: 'Old magazines are recyclable paper waste.',
  );

  static const librarySpeaker = WasteItem(
    name: 'Speaker',
    imagePath: 'assets/images/school/Library/destroyed speaker.png',
    correctBinType: BinType.hazardous,
    educationalFact: 'Electronic waste like speakers may contain hazardous materials and should be disposed of properly.',
  );

  static const corridorPaper = WasteItem(
    name: 'Paper',
    imagePath: 'assets/images/school/corridor/scratch_papers.png',
    correctBinType: BinType.recyclable,
    educationalFact: 'Scrap paper can be recycled.',
  );

  static const canteenFood = WasteItem(
    name: 'Food',
    imagePath: 'assets/images/school/canteen/rotten food (2).png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Spoiled food is biodegradable waste.',
  );

  static const canteenBones = WasteItem(
    name: 'Bones',
    imagePath: 'assets/images/school/canteen/bones.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Animal bones are biodegradable waste.',
  );

  static const classroomPaper = WasteItem(
    name: 'Paper',
    imagePath: 'assets/images/school/classroom/scratch_papers.png',
    correctBinType: BinType.recyclable,
    educationalFact: 'Scratch paper from classrooms can be recycled.',
  );

  static const classroomBurger = WasteItem(
    name: 'Burger',
    imagePath: 'assets/images/school/classroom/burger.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Leftover burger food scraps are biodegradable waste.',
  );

  static const classroomOrangePeel = WasteItem(
    name: 'Orange Peel',
    imagePath: 'assets/images/school/classroom/orange peel.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Fruit peels decompose naturally and belong in the bio bin.',
  );

  static const classroomBoardScraps = WasteItem(
    name: 'Board Scraps',
    imagePath: 'assets/images/school/classroom/Board Scraps.png',
    correctBinType: BinType.residual,
    educationalFact: 'Mixed classroom board scraps are residual waste in this level.',
  );

  static const classroomCandyWrappers = WasteItem(
    name: 'Candy Wrappers',
    imagePath: 'assets/images/school/classroom/candy wrappers.png',
    correctBinType: BinType.residual,
    educationalFact: 'Candy wrappers are mixed packaging and should go in the residual bin.',
  );

  static const classroomCandyWrapper = WasteItem(
    name: 'Candy Wrapper',
    imagePath: 'assets/images/school/classroom/candyWrapper.png',
    correctBinType: BinType.residual,
    educationalFact: 'Single candy wrappers are not recyclable and belong in residual waste.',
  );

  static const classroomEmptyMilkteaCup = WasteItem(
    name: 'Empty Milktea Cup',
    imagePath: 'assets/images/school/classroom/empty milktea cup.png',
    correctBinType: BinType.residual,
    educationalFact: 'Soiled drink cups are residual waste, not recyclables.',
  );

  static const classroomWhiteboardEraser = WasteItem(
    name: 'Whiteboard Eraser',
    imagePath: 'assets/images/school/classroom/rotten whiteboard ereaser.png',
    correctBinType: BinType.residual,
    educationalFact: 'Worn classroom erasers are mixed waste and should go in the residual bin.',
  );

  static const classroomUsedChalks = WasteItem(
    name: 'Used Chalks',
    imagePath: 'assets/images/school/classroom/used chalks.png',
    correctBinType: BinType.residual,
    educationalFact: 'Used chalk pieces are too small and dusty to recycle, so they belong in residual waste.',
  );

  static const classroomUsedDestroyedPen = WasteItem(
    name: 'Used Destroyed Pen',
    imagePath: 'assets/images/school/classroom/used destroyed pen.png',
    correctBinType: BinType.residual,
    educationalFact: 'Broken pens are mixed plastic waste and belong in the residual bin.',
  );

  static const classroomUsedJuiceWrappers = WasteItem(
    name: 'Used Juice Wrappers',
    imagePath: 'assets/images/school/classroom/used juice warppers.png',
    correctBinType: BinType.residual,
    educationalFact: 'Juice wrappers are usually contaminated packaging and should go in residual waste.',
  );

  static const classroomUsedNapkin = WasteItem(
    name: 'Used Napkin',
    imagePath: 'assets/images/school/classroom/used napkin.png',
    correctBinType: BinType.residual,
    educationalFact: 'Used napkins are soiled paper waste and belong in the residual bin.',
  );

  static const classroomUsedRags = WasteItem(
    name: 'Used Rags',
    imagePath: 'assets/images/school/classroom/used rags.png',
    correctBinType: BinType.residual,
    educationalFact: 'Used rags are contaminated textile waste and belong in the residual bin.',
  );

  static const classroomUsedSocks = WasteItem(
    name: 'Used Socks',
    imagePath: 'assets/images/school/classroom/used socks.png',
    correctBinType: BinType.residual,
    educationalFact: 'Worn socks are textile waste and should go in the residual bin.',
  );

  static const classroomDestroyedLaptop = WasteItem(
    name: 'Destroyed Laptop',
    imagePath: 'assets/images/school/classroom/destroyed laptop.png',
    correctBinType: BinType.hazardous,
    educationalFact: 'Broken laptops are e-waste and should be handled as hazardous waste.',
  );

  static const classroomUsedBandAid = WasteItem(
    name: 'Used Band Aid',
    imagePath: 'assets/images/school/classroom/used band aid.png',
    correctBinType: BinType.residual,
    educationalFact: 'Used bandages are sanitary waste and belong in the residual bin.',
  );

  static const classroomUsedBulbss = WasteItem(
    name: 'Used Bulbs',
    imagePath: 'assets/images/school/classroom/used bulbss.png',
    correctBinType: BinType.hazardous,
    educationalFact: 'Used bulbs can contain hazardous materials and should be treated as hazardous waste.',
  );

  // Canteen food items - these are biodegradable
  static const canteenEatenCorn = WasteItem(
    name: 'Corn',
    imagePath: 'assets/images/school/canteen/eaten corn.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Leftover corn is biodegradable food waste.',
  );

  static const canteenMangoSeed = WasteItem(
    name: 'Seed',
    imagePath: 'assets/images/school/canteen/mangoseed.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Fruit seeds are biodegradable and can be composted.',
  );

  static const canteenOrangePeel = WasteItem(
    name: 'Peel',
    imagePath: 'assets/images/school/canteen/orange peel.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Fruit peels are biodegradable organic waste.',
  );

  static const canteenFishbone = WasteItem(
    name: 'Fishbone',
    imagePath: 'assets/images/school/canteen/fishbone.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Fishbones are biodegradable food waste.',
  );

  static const canteenSpilledSauce = WasteItem(
    name: 'Sauce',
    imagePath: 'assets/images/school/canteen/spilled soy sauce.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Spilled food and sauce are biodegradable waste.',
  );

  static const canteenCalamansi = WasteItem(
    name: 'Fruit',
    imagePath: 'assets/images/school/canteen/used calamansi.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Used citrus fruits are biodegradable waste.',
  );

  static const canteenBurger = WasteItem(
    name: 'Burger',
    imagePath: 'assets/images/school/canteen/burger.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Leftover burger scraps are biodegradable food waste.',
  );

  static const canteenDestroyedWoods = WasteItem(
    name: 'Destroyed Woods',
    imagePath: 'assets/images/school/canteen/destroyed woods.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Untreated wood scraps can decompose naturally, so they belong in the bio bin.',
  );

  static const canteenSpilledKetchup = WasteItem(
    name: 'Spilled Ketchup',
    imagePath: 'assets/images/school/canteen/spilled ketchup.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Food spills like ketchup are biodegradable organic waste.',
  );

  static const canteenUsedBbrqSticks = WasteItem(
    name: 'Used BBQ Sticks',
    imagePath: 'assets/images/school/canteen/used bbrq sticks.png',
    correctBinType: BinType.biodegradable,
    educationalFact: 'Wooden barbecue sticks are biodegradable and should go in the bio bin.',
  );

  static const canteenBrokenMug = WasteItem(
    name: 'Broken Mug',
    imagePath: 'assets/images/school/canteen/broken mug.png',
    correctBinType: BinType.residual,
    educationalFact: 'Broken mugs are mixed-material waste and belong in the residual bin.',
  );

  static const canteenBrokenPlate = WasteItem(
    name: 'Broken Plate',
    imagePath: 'assets/images/school/canteen/broken plate.png',
    correctBinType: BinType.residual,
    educationalFact: 'Broken plates cannot be recycled in regular bins, so they are residual waste.',
  );

  static const canteenCandyWrapper = WasteItem(
    name: 'Candy Wrapper',
    imagePath: 'assets/images/school/canteen/candyWrapper.png',
    correctBinType: BinType.residual,
    educationalFact: 'Candy wrappers are usually mixed plastic and belong in the residual bin.',
  );

  static const canteenIceCreamWrapper = WasteItem(
    name: 'Ice Cream Wrapper',
    imagePath: 'assets/images/school/canteen/icecreamwrapper.png',
    correctBinType: BinType.residual,
    educationalFact: 'Ice cream wrappers are contaminated packaging and should go in the residual bin.',
  );

  static const canteenOpenedUsedSauce = WasteItem(
    name: 'Opened Used Sauce',
    imagePath: 'assets/images/school/canteen/opened used sauce.png',
    correctBinType: BinType.residual,
    educationalFact: 'Used sauce packets are soiled packaging and belong in the residual bin.',
  );

  static const canteenUsedLunchBox = WasteItem(
    name: 'Used Lunch Box',
    imagePath: 'assets/images/school/canteen/used lunch box.png',
    correctBinType: BinType.residual,
    educationalFact: 'Broken or worn lunch boxes are mixed waste and should go in the residual bin.',
  );

  static const canteenUsedPlastigBags = WasteItem(
    name: 'Used Plastig Bags',
    imagePath: 'assets/images/school/canteen/used plastig bags.png',
    correctBinType: BinType.residual,
    educationalFact: 'Plastic bags are not accepted in the recycling stream here and belong in residual waste.',
  );

  static const canteenUsedSponge = WasteItem(
    name: 'Used Sponge',
    imagePath: 'assets/images/school/canteen/used sponge.png',
    correctBinType: BinType.residual,
    educationalFact: 'Used sponges are contaminated household waste and should go in the residual bin.',
  );

  static const canteenUsedSpork = WasteItem(
    name: 'Used Spork',
    imagePath: 'assets/images/school/canteen/used spork.png',
    correctBinType: BinType.residual,
    educationalFact: 'Mixed plastic utensils like sporks are residual waste.',
  );

  static const canteenUsedPlasticCups = WasteItem(
    name: 'Used Plastic Cups',
    imagePath: 'assets/images/school/canteen/used plastic cups.png',
    correctBinType: BinType.recyclable,
    educationalFact: 'Clean plastic cups can be recycled when properly sorted.',
  );

  static const canteenEmptyMedicinePacket = WasteItem(
    name: 'Empty Medicine Packet',
    imagePath: 'assets/images/school/canteen/empty medicine packet.png',
    correctBinType: BinType.hazardous,
    educationalFact: 'Medicine packaging should be handled as hazardous waste.',
  );

  // Fallback item for street level to ensure all images are used
  static const streetItem = WasteItem(
    name: 'Item',
    imagePath: 'street_misc',
    correctBinType: BinType.residual,
    educationalFact: 'Street waste items.',
  );

  static const _houseConfig = _ImageSourceConfig(
    basePath: 'assets/images/house',
    categoryCounts: <String, int>{
      'bottle': 14,
      'clothes': 12,
      'electronics': 12,
      'furniture': 13,
    },
  );

  static const _streetConfig = _ImageSourceConfig(
    basePath: 'assets/images/street',
    categoryCounts: <String, int>{
      'bottle': 14,
      'cup': 7,
      'paper': 12,
      'plasticbag': 4,
    },
    directFiles: <String>[
      'broken sun glass.png',
      'candyWrapper.png',
      'ciggarette butt.png',
      'destroyed hand knife.png',
      'dried leaves.png',
      'dust.png',
      'empty milktea cup.png',
      'old_newspaper.png',
      'tin_can.png',
      'used band aid.png',
      'used bottles.png',
      'used bulbss.png',
      'used napkin.png',
      'used straw.png',
      'used_cond.png',
      'used_tissue_paper.png',
      'worn out lighter.png',
    ],
  );

  static const _libraryConfig = _ImageSourceConfig(
    basePath: 'assets/images/school/Library',
    categoryCounts: <String, int>{'can': 14, 'cup': 7},
    directFiles: <String>[
      'broken disc.png',
      'broken earpods.png',
      'broken keyboard.png',
      'candyWrapper.png',
      'Cardboard Cores.png',
      'crumpled paper.png',
      'dead palnt.png',
      'debriss.png',
      'destroyed drawer.png',
      'destroyed headset.png',
      'destroyed monitor.png',
      'destroyed mouse.png',
      'destroyed printer.png',
      'destroyed speaker.png',
      'dried higlighter.png',
      'Dried Ink Cartridges.png',
      'Dust_Bunnies.png',
      'Old Newspaper Scraps.png',
      'Pencil Shavings.png',
      'rotten book.png',
      'rotten ribon.png',
      'teared paper.png',
      'trash magazines.png',
      'used graph paper.png',
      'Used Sticky Notes.png',
      'used tape.png',
      'Worn-out Erasers.png',
    ],
  );

  static const _corridorConfig = _ImageSourceConfig(
    basePath: 'assets/images/school/corridor',
    categoryCounts: <String, int>{'cardboard': 10, 'cup': 7},
    directFiles: <String>[
      'Board Scraps.png',
      'broken sun glass.png',
      'broken tablet.png',
      'candy wrappers.png',
      'candyWrapper.png',
      'ciggarette butt.png',
      'dead insect.png',
      'destroyed hand knife.png',
      'destroyed laces.png',
      'dried leaves.png',
      'dust.png',
      'empty milktea cup.png',
      'Plastic Snack Wrapper.png',
      'rotten pencil.png',
      'rotten whiteboard ereaser.png',
      'scratch_papers.png',
      'used band aid.png',
      'used bottles.png',
      // 'used brip.png',
      'used bulbss.png',
      'used chalks.png',
      'used destroyed pen.png',
      'used juice warppers.png',
      'used napkin.png',
      'used rags.png',
      'used socks.png',
      'used straw.png',
      'used tissue.png',
      // 'worn out bra.png',
      'worn out lighter.png',
      'worn out wires.png',
    ],
  );

  static const _canteenConfig = _ImageSourceConfig(
    basePath: 'assets/images/school/canteen',
    categoryCounts: <String, int>{'can': 13, 'cup': 7},
    directFiles: <String>[
      'bones.png',
      'broken mug.png',
      'broken plate.png',
      'burger.png',
      'candyWrapper.png',
      'destroyed woods.png',
      'eaten corn.png',
      'empty medicine packet.png',
      'fishbone.png',
      'icecreamwrapper.png',
      'mangoseed.png',
      'opened used sauce.png',
      'orange peel.png',
      'rotten food (2).png',
      'spilled ketchup.png',
      'spilled soy sauce.png',
      'used bbrq sticks.png',
      'used calamansi.png',
      'used lunch box.png',
      'used plastic cups.png',
      'used plastig bags.png',
      'used sponge.png',
      'used spork.png',
    ],
  );

  static const _classroomConfig = _ImageSourceConfig(
    basePath: 'assets/images/school/classroom',
    categoryCounts: <String, int>{'cardboard': 10},
    directFiles: <String>[
      'Board Scraps.png',
      'candy wrappers.png',
      'candyWrapper.png',
      'destroyed laptop.png',
      'empty milktea cup.png',
      'rotten whiteboard ereaser.png',
      'scratch_papers.png',
      'used band aid.png',
      'used bulbss.png',
      'used chalks.png',
      'used destroyed pen.png',
      'used juice warppers.png',
      'used napkin.png',
      'used rags.png',
      'used socks.png',
    ],
  );

  static const _scienceLabConfig = _ImageSourceConfig(
    basePath: 'assets/images/school/science lab',
    directFiles: <String>[
      'Aluminum Foil.png',
      'broken glass.png',
      'broken used tube.png',
      'Empty plastic bottles,.png',
      'gloves.png',
      'Microscope Slide Covers.png',
      'stained cloth.png',
      'Sterile Wrapper.png',
      'syringe.png',
      'used box pacakge.png',
      'used Cotton Swabs.png',
      'used facemask.png',
      'used Paper Manuals.png',
      'Used Petri Dishes (2).png',
      'used Plastic PipettesDroppers.png',
    ],
  );

  static _ImageSourceConfig _imageConfigForLevel(int levelNumber) {
    if (levelNumber <= 5) {
      return _houseConfig;
    }

    if (levelNumber <= 10) {
      return _streetConfig;
    }

    switch (levelNumber) {
      case 11:
        return _libraryConfig;
      case 12:
        return _corridorConfig;
      case 13:
        return _canteenConfig;
      case 14:
        return _classroomConfig;
      case 15:
        return _scienceLabConfig;
      default:
        return _streetConfig;
    }
  }

  static String _normalizeCategory(String rawCategory) {
    if (rawCategory == 'paper_newspaper' || rawCategory == 'paper_bag') {
      return 'paper';
    }

    return rawCategory;
  }

  /// Returns a random image path constrained by the level storyline folder.
  static String getRandomImagePath(WasteItem item, {required int levelNumber}) {
    if (item.imagePath.startsWith('assets/')) {
      // For hardcoded paths, validate they exist or provide fallback
      if (_isKnownValidImage(item.imagePath)) {
        return item.imagePath;
      } else {
        // Fallback to category-based selection
        final _ImageSourceConfig config = _imageConfigForLevel(levelNumber);
        final String category = _normalizeCategory(item.imagePath);
        return _getFallbackImagePath(config, category);
      }
    }

    final _ImageSourceConfig config = _imageConfigForLevel(levelNumber);
    final String category = _normalizeCategory(item.imagePath);
    final int? maxImages = config.categoryCounts[category];

    if (maxImages != null && maxImages > 0) {
      // Exclude certain bad images for specific categories/levels
      final Set<String> excludedImages = _getExcludedImagesForLevel(levelNumber, category);
      
      int randomIndex;
      do {
        randomIndex = Random().nextInt(maxImages) + 1;
      } while (excludedImages.contains('$category-$randomIndex.png'));
      
      return '${config.basePath}/$category/$category-$randomIndex.png';
    }

    if (config.directFiles.isNotEmpty) {
      final int fileIndex = Random().nextInt(config.directFiles.length);
      return '${config.basePath}/${config.directFiles[fileIndex]}';
    }

    // Fallback for rare mismatches: choose any configured category in this folder.
    if (config.categoryCounts.isNotEmpty) {
      final List<String> fallbackCategories = config.categoryCounts.keys
          .toList();
      final String fallbackCategory =
          fallbackCategories[Random().nextInt(fallbackCategories.length)];
      final int fallbackCount = config.categoryCounts[fallbackCategory]!;
      final int randomIndex = Random().nextInt(fallbackCount) + 1;
      return '${config.basePath}/$fallbackCategory/$fallbackCategory-$randomIndex.png';
    }

    return 'assets/images/house/apple_core.png';
  }

  /// Returns set of excluded images for specific levels/categories
  static Set<String> _getExcludedImagesForLevel(int levelNumber, String category) {
    // Level 13 is the canteen - exclude can-8 which has a white background
    if (levelNumber == 13 && category == 'can') {
      return {'can-8.png'};
    }
    return {};
  }

  /// Checks if an image path is known to exist
  static bool _isKnownValidImage(String imagePath) {
    // List of known valid hardcoded image paths
    const Set<String> knownValidImages = {
      // House images
      'assets/images/house/apple_core.png',
      'assets/images/house/banana.png',
      'assets/images/house/basket.png',
      'assets/images/house/broken_light_bulb.png',
      'assets/images/house/candy_wrapper.png',
      'assets/images/house/cap.png',
      'assets/images/house/cardboard_box.png',
      'assets/images/house/egg_shells.png',
      'assets/images/house/empty_cleaning_bottle.png',
      'assets/images/house/expired_medicine.png',
      'assets/images/house/flowerpot.png',
      'assets/images/house/foil_chip_bag.png',
      'assets/images/house/hanger.png',
      'assets/images/house/hat.png',
      'assets/images/house/old_newspaper.png',
      'assets/images/house/pictureframe.png',
      'assets/images/house/plant.png',
      'assets/images/house/rug.png',
      'assets/images/house/shoes.png',
      'assets/images/house/shoes1.png',
      'assets/images/house/tin_can.png',
      'assets/images/house/used_battery.png',
      'assets/images/house/used_tea_bag.png',
      'assets/images/house/used_tissue_paper.png',
      'assets/images/house/water_bottle.png',
      'assets/images/house/worn-out_dish_sponge.png',
      // Street images
      'assets/images/street/apple_core.png',
      'assets/images/street/banana.png',
      'assets/images/street/broken sun glass.png',
      'assets/images/street/candyWrapper.png',
      'assets/images/street/ciggarette butt.png',
      'assets/images/street/destroyed hand knife.png',
      'assets/images/street/dried leaves.png',
      'assets/images/street/dust.png',
      'assets/images/street/empty milktea cup.png',
      'assets/images/street/old_newspaper.png',
      'assets/images/street/tin_can.png',
      'assets/images/street/used band aid.png',
      'assets/images/street/used bottles.png',
      'assets/images/street/used bulbss.png',
      'assets/images/street/used napkin.png',
      'assets/images/street/used straw.png',
      'assets/images/street/used_cond.png',
      'assets/images/street/used_tissue_paper.png',
      'assets/images/street/water_bottle.png',
      'assets/images/street/worn out lighter.png',
      // School science lab images
      'assets/images/school/science lab/Aluminum Foil.png',
      'assets/images/school/science lab/broken glass.png',
      'assets/images/school/science lab/broken used tube.png',
      'assets/images/school/science lab/Empty plastic bottles,.png',
      'assets/images/school/science lab/gloves.png',
      'assets/images/school/science lab/Microscope Slide Covers.png',
      'assets/images/school/science lab/stained cloth.png',
      'assets/images/school/science lab/Sterile Wrapper.png',
      'assets/images/school/science lab/syringe.png',
      'assets/images/school/science lab/used box pacakge.png',
      'assets/images/school/science lab/used Cotton Swabs.png',
      'assets/images/school/science lab/used facemask.png',
      'assets/images/school/science lab/used Paper Manuals.png',
      'assets/images/school/science lab/Used Petri Dishes (2).png',
      'assets/images/school/science lab/used Plastic PipettesDroppers.png',
      // School canteen images
      'assets/images/school/canteen/bones.png',
      'assets/images/school/canteen/broken mug.png',
      'assets/images/school/canteen/broken plate.png',
      'assets/images/school/canteen/burger.png',
      'assets/images/school/canteen/candyWrapper.png',
      'assets/images/school/canteen/destroyed woods.png',
      'assets/images/school/canteen/eaten corn.png',
      'assets/images/school/canteen/empty medicine packet.png',
      'assets/images/school/canteen/fishbone.png',
      'assets/images/school/canteen/icecreamwrapper.png',
      'assets/images/school/canteen/mangoseed.png',
      'assets/images/school/canteen/opened used sauce.png',
      'assets/images/school/canteen/orange peel.png',
      'assets/images/school/canteen/rotten food (2).png',
      'assets/images/school/canteen/spilled ketchup.png',
      'assets/images/school/canteen/spilled soy sauce.png',
      'assets/images/school/canteen/used bbrq sticks.png',
      'assets/images/school/canteen/used calamansi.png',
      'assets/images/school/canteen/used lunch box.png',
      'assets/images/school/canteen/used plastic cups.png',
      'assets/images/school/canteen/used plastig bags.png',
      'assets/images/school/canteen/used sponge.png',
      'assets/images/school/canteen/used spork.png',
      // School corridor images
      'assets/images/school/corridor/worn out lighter.png',
      'assets/images/school/corridor/broken tablet.png',
      // School library images
      'assets/images/school/Library/rotten book.png',
      'assets/images/school/Library/crumpled paper.png',
      'assets/images/school/Library/Pencil Shavings.png',
      'assets/images/school/Library/Old Newspaper Scraps.png',
      // School classroom images
      'assets/images/school/classroom/Board Scraps.png',
      'assets/images/school/classroom/candy wrappers.png',
      'assets/images/school/classroom/candyWrapper.png',
      'assets/images/school/classroom/destroyed laptop.png',
      'assets/images/school/classroom/empty milktea cup.png',
      'assets/images/school/classroom/orange peel.png',
      'assets/images/school/classroom/rotten whiteboard ereaser.png',
      'assets/images/school/classroom/scratch_papers.png',
      'assets/images/school/classroom/used band aid.png',
      'assets/images/school/classroom/used bulbss.png',
      'assets/images/school/classroom/used chalks.png',
      'assets/images/school/classroom/used destroyed pen.png',
      'assets/images/school/classroom/used juice warppers.png',
      'assets/images/school/classroom/used napkin.png',
      'assets/images/school/classroom/used rags.png',
      'assets/images/school/classroom/used socks.png',
      'assets/images/school/classroom/burger.png',
    };

    return knownValidImages.contains(imagePath);
  }

  /// Gets a fallback image path when the primary path is invalid
  static String _getFallbackImagePath(_ImageSourceConfig config, String preferredCategory) {
    // Try to use the preferred category if available
    if (config.categoryCounts.containsKey(preferredCategory) && config.categoryCounts[preferredCategory]! > 0) {
      final int randomIndex = Random().nextInt(config.categoryCounts[preferredCategory]!) + 1;
      return '${config.basePath}/$preferredCategory/$preferredCategory-$randomIndex.png';
    }

    // Try direct files
    if (config.directFiles.isNotEmpty) {
      final int fileIndex = Random().nextInt(config.directFiles.length);
      return '${config.basePath}/${config.directFiles[fileIndex]}';
    }

    // Try any available category
    if (config.categoryCounts.isNotEmpty) {
      final List<String> categories = config.categoryCounts.keys.toList();
      final String category = categories[Random().nextInt(categories.length)];
      final int count = config.categoryCounts[category]!;
      final int randomIndex = Random().nextInt(count) + 1;
      return '${config.basePath}/$category/$category-$randomIndex.png';
    }

    // Ultimate fallback
    return 'assets/images/house/apple_core.png';
  }

  // Friendly display names for exact image filenames and special item names
  static final Map<String, String> _friendlyDisplayNames = {
    'apple_core': 'apple core',
    'banana': 'banana',
    'basket': 'basket',
    'broken_light_bulb': 'light bulb',
    'candy_wrapper': 'candy wrapper',
    'cap': 'cap',
    'cardboard_box': 'box',
    'egg_shells': 'egg shells',
    'empty_cleaning_bottle': 'cleaning bottle',
    'expired_medicine': 'medicine',
    'flowerpot': 'flowerpot',
    'foil_chip_bag': 'chips bag',
    'hanger': 'hanger',
    'hat': 'hat',
    'old_newspaper': 'newspaper',
    'pictureframe': 'picture frame',
    'plant': 'plant',
    'rug': 'rug',
    'shoes': 'shoes',
    'shoes1': 'shoes',
    'tin_can': 'can',
    'used_battery': 'battery',
    'used_tea_bag': 'tea bag',
    'water_bottle': 'water bottle',
    'worn-out_dish_sponge': 'sponge',
    'clothes-1': 'shirt',
    'clothes-2': 'pants',
    'clothes-3': 'pants',
    'clothes-4': 'shirt',
    'clothes-5': 'shirt',
    'clothes-6': 'shirt',
    'clothes-7': 'jacket',
    'clothes-8': 'dress',
    'clothes-9': 'dress',
    'clothes-10': 'shirt',
    'clothes-11': 'skirt',
    'clothes-12': 'pants',
    'electronics-1': 'cellphone',
    'electronics-2': 'TV',
    'electronics-3': 'Laptop',
    'electronics-4': 'cellphone',
    'electronics-5': 'Laptop',
    'electronics-6': 'TV',
    'electronics-7': 'cellphone',
    'electronics-8': 'cellphone',
    'electronics-9': 'cellphone',
    'electronics-10': 'cellphone',
    'electronics-11': 'cellphone',
    'electronics-12': 'cellphone',
    'furniture-1': 'table',
    'furniture-2': 'chair',
    'furniture-3': 'chair',
    'furniture-4': 'chair',
    'furniture-5': 'lamp',
    'furniture-6': 'bonsai',
    'furniture-7': 'Shelf',
    'furniture-8': 'cabinet',
    'furniture-9': 'cabinet',
    'furniture-10': 'tab;e',
    'furniture-11': 'chair',
    'furniture-12': 'cabinet',
    'furniture-13': 'mirror',
    'aluminum foil': 'aluminum foil',
    'broken glass': 'broken glass',
    'broken used tube': 'broken tube',
    'burger': 'burger',
    'empty plastic bottles,': 'empty plastic bottles',
    'gloves': 'gloves',
    'microscope slide covers': 'slide covers',
    'stained cloth': 'stained cloth',
    'sterile wrapper': 'sterile wrapper',
    'syringe': 'syringe',
    'used box pacakge': 'box package',
    'used cotton swabs': 'cotton swabs',
    'used facemask': 'facemask',
    'used paper manuals': 'paper manuals',
    'used petri dishes (2)': 'petri dishes',
    'used plastic pipettesdroppers': 'plastic pipettes droppers',
    // School Level 11 - Library (can and cup categories)
    'can-1': 'can',
    'can-2': 'can',
    'can-3': 'can',
    'can-4': 'can',
    'can-5': 'can',
    'can-6': 'can',
    'can-7': 'can',
    'can-8': 'can',
    'can-9': 'can',
    'can-10': 'can',
    'can-11': 'can',
    'can-12': 'can',
    'can-13': 'can',
    'can-14': 'can',
    'cup-1': 'cup',
    'cup-2': 'cup',
    'cup-3': 'cup',
    'cup-4': 'cup',
    'cup-5': 'cup',
    'cup-6': 'cup',
    'cup-7': 'cup',
    // School Level 11 - Library direct files
    'broken disc': 'disc',
    'broken earpods': 'earpods',
    'broken keyboard': 'keyboard',
    'candywrapper': 'wrapper',
    'cardboard cores': 'cardboard',
    'crumpled paper': 'paper',
    'dead palnt': 'plant',
    'debriss': 'debris',
    'destroyed drawer': 'drawer',
    'destroyed headset': 'headset',
    'destroyed monitor': 'monitor',
    'destroyed mouse': 'mouse',
    'destroyed printer': 'printer',
    'destroyed speaker': 'speaker',
    'dried higlighter': 'highlighter',
    'dried ink cartridges': 'cartridges',
    'dust_bunnies': 'dust',
    'old newspaper scraps': 'newspaper scraps',
    'pencil shavings': 'pencil shavings',
    'rotten book': 'book',
    'rotten ribon': 'ribbon',
    'teared paper': 'paper',
    'trash magazines': 'magazines',
    'used graph paper': 'paper',
    'used sticky notes': 'sticky notes',
    'used tape': 'tape',
    'worn-out erasers': 'erasers',
    // School Level 12 - Corridor (cup and cardboard categories)
    'cardboard-1': 'cardboard',
    'cardboard-2': 'cardboard',
    'cardboard-3': 'cardboard',
    'cardboard-4': 'cardboard',
    'cardboard-5': 'cardboard',
    'cardboard-6': 'cardboard',
    'cardboard-7': 'cardboard',
    'cardboard-8': 'cardboard',
    'cardboard-9': 'cardboard',
    'cardboard-10': 'cardboard',
    // School Level 12 - Corridor direct files
    'board scraps': 'scraps',
    'broken sun glass': 'glasses',
    'broken tablet': 'cracked tablet',
    'candy wrappers': 'wrapper',
    'ciggarette butt': 'cigarette',
    'dead insect': 'insect',
    'destroyed hand knife': 'knife',
    'destroyed laces': 'laces',
    'destroyed laptop': 'laptop',
    'dried leaves': 'leaves',
    'dust': 'dust',
    'empty milktea cup': 'cup',
    'plastic snack wrapper': 'wrapper',
    'rotten pencil': 'pencil',
    'rotten shirt': 'shirt',
    'rotten whiteboard ereaser': 'eraser',
    'scratch_papers': 'paper',
    'used band aid': 'band aid',
    'used bottles': 'bottle',
    'used brip': 'bra',
    'used bulbss': 'bulb',
    'used chalks': 'chalk',
    'used destroyed pen': 'pen',
    'used juice warppers': 'wrapper',
    'used napkin': 'napkin',
    'used rags': 'rags',
    'used socks': 'socks',
    'used straw': 'straw',
    'used tissue': 'tissue',
    'worn out bra': 'bra',
    'worn out lighter': 'lighter',
    'worn out wires': 'wires',
    // School Level 13 - Canteen direct files
    'bones': 'bones',
    'broken mug': 'mug',
    'broken plate': 'plate',
    'destroyed woods': 'wood',
    'eaten corn': 'corn',
    'empty medicine packet': 'medicine',
    'fishbone': 'fishbone',
    'icecreamwrapper': 'wrapper',
    'mangoseed': 'seed',
    'opened used sauce': 'sauce',
    'orange peel': 'peel',
    'rotten food (2)': 'food',
    'spilled ketchup': 'ketchup',
    'spilled soy sauce': 'sauce',
    'used bbrq sticks': 'sticks',
    'used calamansi': 'fruit',
    'used lunch box': 'lunch box',
    'used plastic cups': 'cup',
    'used plastig bags': 'bag',
    'used sponge': 'sponge',
    'used spork': 'spork',
    'image-removebg-preview (4)': 'burger',
    // School Level 14 - Classroom direct files (reuses some from corridor)
  };

  static String getDisplayNameForImagePath(
    String imagePath, {
    required String fallbackName,
  }) {
    final String fileName = imagePath.split('/').last;
    final int extensionIndex = fileName.lastIndexOf('.');
    if (extensionIndex <= 0) {
      return _cleanFallbackName(fallbackName);
    }

    String baseName = fileName.substring(0, extensionIndex).toLowerCase();
    baseName = baseName.replaceAll(RegExp(r'[,_\(\)\[\]\{\}]'), ' ');
    baseName = baseName.replaceAll(RegExp(r'[_\-]+'), ' ');
    baseName = baseName.replaceAll(RegExp(r'\s+'), ' ').trim();
    baseName = baseName.replaceAll(RegExp(r'\s*\d+$'), '').trim();

    if (_friendlyDisplayNames.containsKey(baseName)) {
      return _friendlyDisplayNames[baseName]!;
    }

    baseName = baseName.replaceAll(RegExp(r'^(used|broken|old|rotten|destroyed|dried|empty|worn out|worn|new|clean|expired|used )\s+'), '').trim();
    baseName = baseName.replaceAll(RegExp(r'\s+\d+$'), '').trim();

    if (baseName == 'cond' || baseName == 'used cond') {
      return 'condom';
    }
    if (baseName.contains('tissue paper')) {
      return 'tissue';
    }
    if (baseName.contains('candy wrapper')) {
      return 'wrapper';
    }
    if (baseName.contains('plastic cups')) {
      return 'cup';
    }
    if (baseName.contains('plastic bottles')) {
      return 'bottle';
    }

    if (baseName.isEmpty) {
      return _cleanFallbackName(fallbackName);
    }

    final List<String> tokens = baseName.split(' ');
    const List<String> objectWords = [
      'wrapper',
      'wrappers',
      'bottle',
      'bottles',
      'can',
      'cup',
      'cups',
      'bag',
      'bags',
      'paper',
      'glass',
      'plate',
      'mug',
      'chair',
      'knife',
      'lighter',
      'wires',
      'wire',
      'tissue',
      'napkin',
      'napkins',
      'shoes',
      'manuals',
      'dust',
      'leaves',
      'cigarette',
      'butt',
      'plastic',
      'seed',
      'food',
      'sauce',
      'magazines',
      'eraser',
      'drawer',
      'headset',
      'monitor',
      'mouse',
      'book',
      'ribbon',
    ];

    for (final String token in tokens.reversed) {
      if (objectWords.contains(token)) {
        return token.endsWith('s') && token != 'glass' ? token.substring(0, token.length - 1) : token;
      }
    }

    return baseName;
  }

  static String _cleanFallbackName(String fallbackName) {
    return fallbackName.toLowerCase();
  }

  // All house images, grouped for strategic distribution across levels 1-5
  static final List<WasteItem> houseItemsAll = [
    WasteItem(
      name: 'apple core',
      imagePath: 'assets/images/house/apple_core.png',
      correctBinType: BinType.biodegradable,
      educationalFact: 'Food waste like apple cores break down naturally in soil. This process returns nutrients to the earth, making it biodegradable!',
    ),
    WasteItem(
      name: 'banana',
      imagePath: 'assets/images/house/banana.png',
      correctBinType: BinType.biodegradable,
      educationalFact: 'Banana peels are organic waste that decompose within weeks. Composting food waste reduces landfill methane emissions!',
    ),
    WasteItem(
      name: 'basket',
      imagePath: 'assets/images/house/basket.png',
      correctBinType: BinType.residual,
      educationalFact: 'Baskets mixed with synthetic materials and dyes can\'t recycle. Complex items often become residual waste.',
    ),
    WasteItem(
      name: 'light bulb',
      imagePath: 'assets/images/house/broken_light_bulb.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Broken light bulbs contain mercury vapor. If thrown in regular trash, mercury poisons soil and water. Handle with care!',
    ),
    WasteItem(
      name: 'candy wrapper',
      imagePath: 'assets/images/house/candy_wrapper.png',
      correctBinType: BinType.residual,
      educationalFact: 'Candy wrappers have plastic + foil mixed together, making them impossible to recycle separately. They go to landfill as residual waste.',
    ),
    WasteItem(
      name: 'cap',
      imagePath: 'assets/images/house/cap.png',
      correctBinType: BinType.residual,
      educationalFact: 'This wearable cap is made of fabric and synthetic materials. Clothing-like items usually belong in residual waste unless donated or reused.',
    ),
    WasteItem(
      name: 'box',
      imagePath: 'assets/images/house/cardboard_box.png',
      correctBinType: BinType.recyclable,
      educationalFact: 'Cardboard is 100% recyclable! Recycling one ton of cardboard saves 24 trees and 7,000 gallons of water.',
    ),
    WasteItem(
      name: 'egg shells',
      imagePath: 'assets/images/house/egg_shells.png',
      correctBinType: BinType.biodegradable,
      educationalFact: 'Eggshells are rich in calcium and nitrogen. When composted, they become excellent fertilizer for gardens!',
    ),
    WasteItem(
      name: 'cleaning bottle',
      imagePath: 'assets/images/house/empty_cleaning_bottle.png',
      correctBinType: BinType.recyclable,
      educationalFact: 'Empty plastic bottles (even with residue) can be recycled! They become new containers, reducing plastic in landfills.',
    ),
    WasteItem(
      name: 'medicine',
      imagePath: 'assets/images/house/expired_medicine.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Expired medicine contaminated water supplies if thrown away. Special hazardous disposal prevents environmental poisoning.',
    ),
    WasteItem(
      name: 'flowerpot',
      imagePath: 'assets/images/house/flowerpot.png',
      correctBinType: BinType.residual,
      educationalFact: 'Plastic pots with soil residue can\'t be recycled. Always clean containers before recycling!',
    ),
    WasteItem(
      name: 'chips bag',
      imagePath: 'assets/images/house/foil_chip_bag.png',
      correctBinType: BinType.residual,
      educationalFact: 'Chip bags have foil linings that can\'t be separated from plastic. They\'re "wishful recycling" - goes to landfill!',
    ),
    WasteItem(
      name: 'hanger',
      imagePath: 'assets/images/house/hanger.png',
      correctBinType: BinType.residual,
      educationalFact: 'Plastic hangers are durable but recyclable systems won\'t accept them. Consider reusing before throwing away!',
    ),
    WasteItem(
      name: 'hat',
      imagePath: 'assets/images/house/hat.png',
      correctBinType: BinType.residual,
      educationalFact: 'Hats are blended fabric materials. These composites don\'t separate cleanly for recycling.',
    ),
    WasteItem(
      name: 'newspaper',
      imagePath: 'assets/images/house/old_newspaper.png',
      correctBinType: BinType.recyclable,
      educationalFact: 'Recycled newspaper becomes tissue paper, cardboard, and new newspapers, creating a circular economy!',
    ),
    WasteItem(
      name: 'picture frame',
      imagePath: 'assets/images/house/pictureframe.png',
      correctBinType: BinType.residual,
      educationalFact: 'Picture frames mix plastic, glass, and metal. Multi-material items are hard to recycle separately.',
    ),
    WasteItem(
      name: 'plant',
      imagePath: 'assets/images/house/plant.png',
      correctBinType: BinType.biodegradable,
      educationalFact: 'Dead plants return to soil within months. Garden waste creates mulch that enriches soil naturally!',
    ),
    WasteItem(
      name: 'rug',
      imagePath: 'assets/images/house/rug.png',
      correctBinType: BinType.residual,
      educationalFact: 'Rugs contain synthetic fibers that aren\'t accepted by standard recyclers. Large items often go to landfill.',
    ),
    WasteItem(
      name: 'shoes',
      imagePath: 'assets/images/house/shoes.png',
      correctBinType: BinType.residual,
      educationalFact: 'Worn shoes are mixed materials. Before throwing away, consider donating or upcycling for a second life!',
    ),
    WasteItem(
      name: 'shoes',
      imagePath: 'assets/images/house/shoes1.png',
      correctBinType: BinType.residual,
      educationalFact: 'Worn shoes are mixed materials. Before throwing away, consider donating or upcycling for a second life!',
    ),
    WasteItem(
      name: 'can',
      imagePath: 'assets/images/house/tin_can.png',
      correctBinType: BinType.recyclable,
      educationalFact: 'Aluminum cans recycle infinitely! Recycling one can saves enough energy to power a laptop for 3 hours.',
    ),
    WasteItem(
      name: 'battery',
      imagePath: 'assets/images/house/used_battery.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Batteries contain toxic chemicals like mercury and lead. Proper disposal prevents soil and water contamination.',
    ),
    WasteItem(
      name: 'tea bag',
      imagePath: 'assets/images/house/used_tea_bag.png',
      correctBinType: BinType.biodegradable,
      educationalFact: 'Used tea bags decompose in weeks and make excellent compost for plants. Waste becomes a resource!',
    ),
    WasteItem(
      name: 'water bottle',
      imagePath: 'assets/images/house/water_bottle.png',
      correctBinType: BinType.recyclable,
      educationalFact: 'Plastic bottles take 450 years to decompose. Recycling them saves landfill space and creates new products!',
    ),
    WasteItem(
      name: 'sponge',
      imagePath: 'assets/images/house/worn-out_dish_sponge.png',
      correctBinType: BinType.residual,
      educationalFact: 'Sponges are synthetic materials that don\'t break down. They can\'t be recycled, so they go to landfill.',
    ),

    // Bottle images (bottle-1.png to bottle-14.png)
    ...List.generate(
      14,
      (i) => WasteItem(
        name: 'water bottle',
        imagePath: 'assets/images/house/bottle/bottle-${i + 1}.png',
        correctBinType: BinType.recyclable,
        educationalFact: 'Did you know? Recycling plastic reduces oil consumption by 40%. Every bottle recycled saves fossil fuels!',
      ),
    ),

    // Clothes
    WasteItem(
      name: 'shirt',
      imagePath: 'assets/images/house/clothes/clothes-1.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'pants',
      imagePath: 'assets/images/house/clothes/clothes-2.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'pants',
      imagePath: 'assets/images/house/clothes/clothes-3.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'shirt',
      imagePath: 'assets/images/house/clothes/clothes-4.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'shirt',
      imagePath: 'assets/images/house/clothes/clothes-5.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'shirt',
      imagePath: 'assets/images/house/clothes/clothes-6.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'jacket',
      imagePath: 'assets/images/house/clothes/clothes-7.png',
      correctBinType: BinType.residual,
      educationalFact: 'Jackets are blended materials hard to recycle. Donate if wearable - second-hand markets love quality jackets!',
    ),
    WasteItem(
      name: 'dress',
      imagePath: 'assets/images/house/clothes/clothes-8.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'dress',
      imagePath: 'assets/images/house/clothes/clothes-9.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'shirt',
      imagePath: 'assets/images/house/clothes/clothes-10.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),
    WasteItem(
      name: 'skirt',
      imagePath: 'assets/images/house/clothes/clothes-11.png',
      correctBinType: BinType.residual,
      educationalFact: 'Skirts are blended textiles. If wearable, donate to thrift stores. Only dispose as residual if worn beyond repair.',
    ),
    WasteItem(
      name: 'pants',
      imagePath: 'assets/images/house/clothes/clothes-12.png',
      correctBinType: BinType.residual,
      educationalFact: 'Old textiles don\'t recycle well. Consider donating to charity first. Only dispose as residual waste if unusable.',
    ),

    // Electronics
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-1.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Old phones contain rare metals worth recovering. E-waste recycling extracts valuable materials and prevents toxic leakage!',
    ),
    WasteItem(
      name: 'TV',
      imagePath: 'assets/images/house/electronics/electronics-2.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Old TVs contain lead and mercury. Never throw in trash! Specialized e-waste facilities recycle these safely.',
    ),
    WasteItem(
      name: 'Laptop',
      imagePath: 'assets/images/house/electronics/electronics-3.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Laptops contain valuable copper, gold, and cobalt. Proper e-waste recycling recovers resources instead of polluting!',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-4.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Old phones contain rare metals worth recovering. E-waste recycling extracts valuable materials and prevents toxic leakage!',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-5.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Cellphones contain lithium batteries and precious metals. Proper e-waste recycling keeps toxins out of landfills and recovers valuable resources.',
    ),
    WasteItem(
      name: 'TV',
      imagePath: 'assets/images/house/electronics/electronics-6.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'TVs contain glass, plastic, and heavy metals. Specialized recycling safely separates these components and prevents pollution.',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-7.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Cellphones are packed with metals like gold and silver. E-waste recycling recovers these materials instead of wasting them.',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-8.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Cellphones often contain batteries. If thrown away with regular trash, battery chemicals can leak into soil and water.',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-9.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Many cellphones are made with rare metals that are worth recycling. Proper disposal saves energy and reduces mining.',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-10.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'E-waste should never go into regular bins. Certified recycling centers recover metals and prevent hazardous waste from spreading.',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-11.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'Cellphones contain precious metals and plastics. Recycling them helps reduce electronic waste and protect the environment.',
    ),
    WasteItem(
      name: 'cellphone',
      imagePath: 'assets/images/house/electronics/electronics-12.png',
      correctBinType: BinType.hazardous,
      educationalFact: 'E-waste recycling recovers metals and prevents toxic materials from harming people and wildlife.',
    ),

    // Furniture
    WasteItem(
      name: 'table',
      imagePath: 'assets/images/house/furniture/furniture-1.png',
      correctBinType: BinType.residual,
      educationalFact: 'Tables often combine wood, metal, and plastic. Mixed materials cannot be recycled together, so they belong in residual waste.',
    ),
    WasteItem(
      name: 'chair',
      imagePath: 'assets/images/house/furniture/furniture-2.png',
      correctBinType: BinType.residual,
      educationalFact: 'Chairs are usually made of mixed materials and coatings. These items are not accepted by standard recyclers.',
    ),
    WasteItem(
      name: 'chair',
      imagePath: 'assets/images/house/furniture/furniture-3.png',
      correctBinType: BinType.residual,
      educationalFact: 'Elegant or worn chairs are often made from many materials. Use them until they wear out, then dispose as residual waste.',
    ),
    WasteItem(
      name: 'chair',
      imagePath: 'assets/images/house/furniture/furniture-4.png',
      correctBinType: BinType.residual,
      educationalFact: 'Chairs often have metal frames, plastics, and fabric. Mixed materials make them hard to recycle.',
    ),
    WasteItem(
      name: 'lamp',
      imagePath: 'assets/images/house/furniture/furniture-5.png',
      correctBinType: BinType.residual,
      educationalFact: 'Lamps contain plastic, metal, and wiring. These mixed components cannot be recycled in ordinary bins.',
    ),
    WasteItem(
      name: 'Bonsai',
      imagePath: 'assets/images/house/furniture/furniture-6.png',
      correctBinType: BinType.biodegradable,
      educationalFact: 'Bonsai plants are biodegradable and return nutrients to soil when they break down naturally.',
    ),
    WasteItem(
      name: 'Shelf',
      imagePath: 'assets/images/house/furniture/furniture-7.png',
      correctBinType: BinType.residual,
      educationalFact: 'Shelves are usually a mix of wood, plastic, and metal. When they break, they must go to the residual bin.',
    ),
    WasteItem(
      name: 'cabinet',
      imagePath: 'assets/images/house/furniture/furniture-8.png',
      correctBinType: BinType.residual,
      educationalFact: 'Cabinets are bulky and made from mixed materials. They cannot be recycled in the standard recycling stream.',
    ),
    WasteItem(
      name: 'chair',
      imagePath: 'assets/images/house/furniture/furniture-11.png',
      correctBinType: BinType.residual,
      educationalFact: 'This chair is a mixed-material item. Recycle what you can, but the full piece belongs in residual waste.',
    ),
    WasteItem(
      name: 'table',
      imagePath: 'assets/images/house/furniture/furniture-10.png',
      correctBinType: BinType.residual,
      educationalFact: 'Tables often contain fasteners and plastics that prevent recycling. They belong in residual waste.',
    ),
    WasteItem(
      name: 'cabinet',
      imagePath: 'assets/images/house/furniture/furniture-12.png',
      correctBinType: BinType.residual,
      educationalFact: 'Cabinets mix wood, metal, and plastic. This makes them non-recyclable in regular sorting systems.',
    ),
    WasteItem(
      name: 'mirror',
      imagePath: 'assets/images/house/furniture/furniture-13.png',
      correctBinType: BinType.residual,
      educationalFact: 'Mirrors are coated glass. They cannot be recycled with normal glass because of the reflective backing.',
    ),
  ];

  // Distribute all house items across levels 1-5, no repeats per level
  static List<WasteItem> houseItemsForLevel(int levelNumber) {
    // Shuffle the entire list for variety
    final shuffled = List<WasteItem>.from(houseItemsAll)..shuffle(Random());

    // 5 levels, split items evenly, last level gets remainder
    final int total = shuffled.length;
    final int perLevel = total ~/ 5;
    final int start = (levelNumber - 1) * perLevel;
    final int end = levelNumber < 5 ? start + perLevel : total;
    return shuffled.sublist(start, end);
  }

  static const streetItems = <WasteItem>[
    waterBottle,
    sodaBottle,
    plasticBottle,
    notebookPaper,
    paperBag,
    disposableCup,
    plasticBag,
    streetBrokenSunGlass,
    streetCandyWrapper,
    streetCigaretteButt,
    streetDestroyedHandKnife,
    streetDriedLeaves,
    streetDust,
    streetEmptyMilkTeaCup,
    streetOldNewspaper,
    streetTinCan,
    streetUsedBandAid,
    streetUsedBottles,
    streetUsedBulbs,
    streetUsedNapkin,
    streetUsedStraw,
    streetUsedCondom,
    streetUsedTissue,
    streetWornOutLighter,
    streetItem,
    streetItem,
    streetItem,
  ];

  static const libraryItems = <WasteItem>[
    libraryPencilShavings,
    libraryRottenBook,
    libraryRottenRibbon,
    libraryCandyWrapper,
    libraryCardboardCores,
    libraryCrumpledPaper,
    libraryOldNewspaperScraps,
    libraryTornPaper,
    libraryTrashMagazines,
    libraryUsedGraphPaper,
    libraryUsedStickyNotes,
    libraryBrokenDisc,
    libraryBrokenEarpods,
    libraryBrokenKeyboard,
    libraryDebris,
    libraryDestroyedDrawer,
    libraryDestroyedHeadset,
    libraryDestroyedMonitor,
    libraryDestroyedMouse,
    libraryDestroyedPrinter,
    libraryDestroyedSpeaker,
    libraryDriedHighlighter,
    libraryDustBunnies,
    libraryUsedTape,
    libraryWornOutErasers,
    libraryDeadPaint,
    libraryDriedInkCartridges,
  ];

  static const corridorItems = <WasteItem>[
    corridorDeadInsect,
    corridorDriedLeaves,
    corridorRottenPencil,
    corridorBoardScraps,
    corridorScratchPapers,
    corridorUsedBottles,
    corridorBrokenTablet,
    corridorDestroyedHandKnife,
    corridorDestroyedLaptop,
    corridorUsedBulbss,
    corridorWornOutLighter,
    corridorWornOutWires,
    corridorBrokenSunGlass,
    corridorCandyWrappers,
    corridorCandyWrapper,
    corridorCigaretteButt,
    corridorDestroyedLaces,
    corridorDust,
    corridorEmptyMilkteaCup,
    corridorPlasticSnackWrapper,
    corridorRottenWhiteboardEraser,
    corridorUsedBandAid,
    // corridorUsedBrip, // removed
    corridorUsedChalks,
    corridorUsedDestroyedPen,
    corridorUsedJuiceWrappers,
    corridorUsedNapkin,
    corridorUsedRags,
    corridorUsedSocks,
    corridorUsedStraw,
    corridorUsedTissue,
    // corridorWornOutBra, // removed
  ];

  static const canteenItems = <WasteItem>[
    // Non-food items
    canteenCan,       // Recyclable metal cans
    canteenCup,       // Residual composite cups
    canteenUsedPlasticCups, // Recyclable plastic cups
    // Food waste items - all biodegradable
    canteenBurger,
    canteenDestroyedWoods,
    canteenFood,      // Rotten/spoiled food
    canteenBones,     // Animal bones
    canteenEatenCorn, // Leftover corn
    canteenMangoSeed, // Fruit seeds
    canteenOrangePeel,// Fruit peels
    canteenFishbone,  // Fish bones
    canteenSpilledKetchup,
    canteenSpilledSauce, // Food waste/sauce
    canteenCalamansi, // Used citrus fruit
    canteenUsedBbrqSticks,
    // Residual items
    canteenBrokenMug,
    canteenBrokenPlate,
    canteenCandyWrapper,
    canteenIceCreamWrapper,
    canteenOpenedUsedSauce,
    canteenUsedLunchBox,
    canteenUsedPlastigBags,
    canteenUsedSponge,
    canteenUsedSpork,
    // Hazardous item
    canteenEmptyMedicinePacket,
  ];

  static const classroomItems = <WasteItem>[
    classroomBurger,
    classroomOrangePeel,
    classroomCardboard,
    classroomPaper,
    classroomBoardScraps,
    classroomCandyWrappers,
    classroomCandyWrapper,
    classroomEmptyMilkteaCup,
    classroomWhiteboardEraser,
    classroomUsedChalks,
    classroomUsedDestroyedPen,
    classroomUsedJuiceWrappers,
    classroomUsedNapkin,
    classroomUsedRags,
    classroomUsedSocks,
    classroomDestroyedLaptop,
    classroomUsedBandAid,
    classroomUsedBulbss,
  ];

  static const scienceLabItems = <WasteItem>[
    aluminumFoil,
    brokenGlass,
    brokenTube,
    emptyPlasticBottles,
    labGloves,
    microscopeSlideCovers,
    stainedCloth,
    sterileWrapper,
    labSyringe,
    boxPackage,
    cottonSwabs,
    labFacemask,
    paperManuals,
    petriDishes,
    plasticPipettes,
  ];
}
