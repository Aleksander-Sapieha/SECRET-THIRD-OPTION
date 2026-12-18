#import "player.mh"
#include "str.h"
#include <stdio.h>

#include <objc/runtime.h>

@implementation Player {
}
+ (instancetype)alloc {
    return class_createInstance(self, 0);
}

- (instancetype)initWithName:(str)name health:(int)health score:(int)score inventory:(PlayerInventory *)inventory {
    _name = name;
    _health = health;
    _score = score;
    _coins = 0;
    _defence = 0;
    _inventory = inventory;
    [self clampStats];
    return self;
}

- (str)getName {
    return _name;
}

- (void)setName:(str)name {
    _name = name;
}

- (int)getHealth {
    return _health;
}

- (void)setHealth:(int)health{
    _health = health;
    [self clampStats];
}

- (str)getHealthStr {
    snprintf(_healthStr, sizeof(_healthStr), "%d", _health);
    return fromCString(_healthStr);
}

- (int)getScore {
    return _score;
}

- (str)getScoreStr {
    snprintf(_scoreStr, sizeof(_scoreStr), "%d", _score); 
    return fromCString(_scoreStr);
}

- (void)setScore:(int)score {
    _score = score;
    [self clampStats];
}

- (int)getCoins {
    return _coins;
}

- (str)getCoinsStr {
    snprintf(_coinsStr, sizeof(_coinsStr), "%d", _coins);
    return fromCString(_coinsStr);
}

- (void)setCoins:(int)coins {
    _coins = coins;
    [self clampStats];
}

- (void)addCoins:(int)coins {
    _coins += coins;
    [self clampStats];
}

- (void)removeCoins:(int)coins {
    _coins -= coins;
    [self clampStats];
}

- (int)getDefense {
    return _defence;
}

- (str)getDefenseStr {
    snprintf(_defenceStr, sizeof(_defenceStr), "%d", _defence);
    return fromCString(_defenceStr);
}

- (void)setDefense:(int)defence {
    _defence = defence;
    [self clampStats];
}

- (void)printInventory {
    printf("=== INVENTORY ===\n");

    if (_inventory->items[0].quantity > 0) {
        for (int i = 0; i < INVENTORY_SIZE; i++) {
            if (_inventory->items[i].quantity > 0) {
                printf("%d. %s x%d\n",
                    i + 1,
                    fromStr(_inventory->items[i].name),
                    _inventory->items[i].quantity
                );
            }
        }
    } else {
        printf("Inventory is empty.\n");
    }
}

- (void)addToInventory:(Item)item quantity:(int)quantity {
    for (int i = 0; i < INVENTORY_SIZE; i++) {
        if (_inventory->items[i].quantity == 0) {
            _inventory->items[i].name = item.name;
            _inventory->items[i].quantity = quantity;
            return;
        }
    }

    printf("Inventory is full!\n");
}

- (void)clampStats{
    if (_health < 0) {
        _health = 0;
    }
    if (_health > 100) {
        _health = 100;
    }
    if (_score < 0) {
        _score = 0;
    }
    if (_coins < 0) {
        _coins = 0;
    }
    if (_defence < 0) {
        _defence = 0;
    }
    if (_defence > 90) {
        _defence = 90;
    }
}

@end