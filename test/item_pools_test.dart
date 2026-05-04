import 'package:flutter_test/flutter_test.dart';
import 'package:sort_it_out/data/item_pools.dart';

void main() {
  test('street image display names normalize correctly', () {
    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/street/bottle/bottle-1.png',
        fallbackName: 'Bottle',
      ),
      'bottle',
    );

    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/street/cup/cup-2.png',
        fallbackName: 'Cup',
      ),
      'cup',
    );

    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/street/candyWrapper.png',
        fallbackName: 'Candy Wrapper',
      ),
      'wrapper',
    );

    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/street/used band aid.png',
        fallbackName: 'Used Band Aid',
      ),
      'band aid',
    );

    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/street/used_tissue_paper.png',
        fallbackName: 'Used Tissue Paper',
      ),
      'tissue',
    );

    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/street/used_cond.png',
        fallbackName: 'Used Cond',
      ),
      'condom',
    );
  });

  test('school image display names normalize correctly', () {
    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/school/Library/candyWrapper.png',
        fallbackName: 'Candy Wrapper',
      ),
      'wrapper',
    );

    expect(
      ItemPools.getDisplayNameForImagePath(
        'assets/images/school/canteen/used plastic cups.png',
        fallbackName: 'Used Plastic Cups',
      ),
      'cup',
    );
  });
}
