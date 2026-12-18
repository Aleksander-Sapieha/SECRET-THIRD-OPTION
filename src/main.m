#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#include "str.h"
#import "player.mh"


void clearScreen() {
    printf("\033[H\033[J");
}

void pause(){
    printf("Press enter to continue...");
    getchar(); 
}

int main(int argc, char **argv) {
    int gameRunning = 1;
    int gameplayRunning = 0;
    long randomValue;
    while (gameRunning) {
        clearScreen();
        printf("=== SECRET THIRD OPTION ===\n");
        printf("1. Play\n");
        printf("2. Exit\n");
        char buffer[128];
        scanf("%127s", buffer);
        if (buffer[0] == '1') {
            clearScreen();
            srand(time(NULL));
            (void)rand();
            puts("Starting game...");
            printf("Enter your name: ");
            char nameBuffer[128];
            scanf("%127s", nameBuffer);
            PlayerInventory inventory = {0};
            Player *player = [[Player alloc] initWithName:fromCString(nameBuffer) health:100 score:0 inventory:&inventory];
            puts("Player created successfully!");
            pause();
            clearScreen();
            printf(
                "Your name is %s. You are a young person living during WWII. Nazis recently killed your parents. \n", 
                fromStr([player getName])
            );
            puts("You hated them since you found out that all the propaganda they show is false.");
            pause();
            while (1) {
                clearScreen();
                randomValue = rand() % 2;
                if (randomValue == 1) {
                    randomValue = rand() % 3;
                    int glorbDamage = (randomValue * 10) / ([player getDefense] > 0 ? [player getDefense] : 1);
                    puts("You encountered a nazi soldier!");
                    puts("The soldier attacks you!");
                    int defense = [player getDefense];
                    [player setHealth:[player getHealth] - glorbDamage];
                    printf("You took damage! Current health: %s\n", fromStr([player getHealthStr]));
                    [player setScore:[player getScore] + 10];
                    printf("Current score: %s\n", fromStr([player getScoreStr]));
                    [player setCoins:[player getCoins] + 5];
                    printf("Current coins: %s\n", fromStr([player getCoinsStr]));
                    pause();
                }
                if ([player getHealth] <= 0) {
                    clearScreen();
                    puts("You died!");
                    pause();
                    break;
                }
                clearScreen();
                puts("Player status:");
                printf("Name: %s\n", fromStr([player getName]));
                printf("Health: %s\n", fromStr([player getHealthStr]));
                printf("Score: %s\n", fromStr([player getScoreStr]));
                printf("Coins: %s\n", fromStr([player getCoinsStr]));
                puts("1. Sleep");
                puts("2. Eat");
                puts("3. Shop");
                puts("4. Inventory");
                puts("5. Exit");
                char gameplayBuffer[128];
                scanf("%127s", gameplayBuffer);
                if (gameplayBuffer[0] == '1') {
                    puts("You sleep and regain health.");
                    [player setHealth:[player getHealth] + 10];
                    printf("Press any key to continue...");
                    getchar();
                } else if (gameplayBuffer[0] == '2') {
                    puts("You eat and regain health.");
                    [player setHealth:[player getHealth] + 5];
                    printf("Press any key to continue...");
                    getchar();
                } else if (gameplayBuffer[0] == '3') {
                    puts("You enter the shop.");
                    puts("You see the following items:");
                    puts("1. Potion - 10 coins");
                    puts("2. Gun - 50 coins");
                    puts("3. Shield - 30 coins");
                    printf("Current coins: %s\n", fromStr([player getCoinsStr]));
                    char shopBuffer[128];
                    scanf("%127s", shopBuffer);
                    if (shopBuffer[0] == '1' && [player getCoins] >= 10) {
                        puts("You bought a potion.");
                        [player setCoins:[player getCoins] - 10];
                        [player setHealth:[player getHealth] + 1];
                        [player addToInventory:(Item){.name = fromCString("potion")} quantity:1];
                        pause();
                    } else if (shopBuffer[0] == '2' && [player getCoins] >= 50) {
                        puts("You bought a sword.");
                        [player setCoins:[player getCoins] - 50];
                        [player setDefense:[player getDefense] + 10];
                        [player addToInventory:(Item){.name = fromCString("sword")} quantity:1];
                        pause();
                    } else if (shopBuffer[0] == '3' && [player getCoins] >= 30) {
                        puts("You bought a shield.");
                        [player setCoins:[player getCoins] - 30];
                        [player setDefense:[player getDefense] + 5];
                        [player setCoins:[player getCoins] - 30];
                        [player setDefense:[player getDefense] + 5];
                        [player addToInventory:(Item){.name = fromCString("shield")} quantity:1];
                        pause();
                    } else {
                        puts("Invalid option.");
                        pause();
                    }
                } else if (gameplayBuffer[0] == '4') {
                    int input;
                    while ((input = getchar()) != '\n' && input != EOF) {
                    }
                    // Inventory
                    puts("Inventory:");
                    printf("Health: %s\n", fromStr([player getHealthStr]));
                    printf("Defense: %d\n", [player getDefense]);
                    printf("Coins: %s\n", fromStr([player getCoinsStr]));
                    printf("Score: %s\n", fromStr([player getScoreStr]));
                    [player printInventory];
                    pause();
                } else if (gameplayBuffer[0] == '5') {
                    // Exit
                    puts("Exiting...");
                    gameRunning = 0;
                }
            }
        } else if (buffer[0] == '2') {
            puts("Exiting...");
            gameRunning = 0;
        } else {
            puts("Invalid option");
            pause();
        }
    }
    return 0;
}