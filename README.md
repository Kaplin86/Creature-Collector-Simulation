# Creature-Collector-Simulation

An ambitious Godot 4.7 project to attempt to replicate the themings of element-based creatures (i.e. Pokemon, Cassette Beasts, Coromon, Etc.) inside of a nature simulator

## Controls
FreeCam Mode:
- WASD to move
- Right click to rotate
- Scroll wheel to increase speed
- Click to inspect
- ESCAPE to enter Player Mode

Player Mode:
- WASD to move
- Right click to rotate
- Click E while looking at a creature to battle
- ESCAPE to enter Freecam Mode

### Using the SIMULATION ANALYSIS mode
During the simulation, you can click the button in the top right during FreeCam mode to save the simulation as a ".tres" file.

On the main menu, click the ```View Simulation Analysis``` button and then select the file.

It should then take you to a page with various graphs!

You can edit what species are counted as "important" by editing the value in the top right. Just increase the value, and any species with a highest population lower then that number will be removed from the analysis displays.

## How does it work?
Creatures, or "Agents", have a list of ambiguous body parts that correlates to stats. Everytime a creature reproduces, it will mutate the stats a little bit, or potentially do more drastic things, such as changing diet types, changing elemental types, adding new limbs, and more.

While more unique behavior for creatures are planned, it currently consists of basic food finding, prey fleeing from predators, mating, nesting, and battling.

### More on battling
When a carnivore or omnivore wishes to hunt another creature, it will initate a battle. This functions as a simple turn-based system, where each creature exchanges hits based on their moveset and stats. However, unlike the works that inspired this project, moves do not have "Base Power", only having its damage type (Physical or Special) and elemental typing. This is to avoid powercreep!!

### Typings
Creatures have elemental typings, which actually come from the moves. So if a move mutates a new type, the creature's typing changes. The creature can have two of the following typings:
- ![Fire Icon](art/typings/0.png)Fire
- ![Water Icon](art/typings/1.png)Water
- ![Green Icon](art/typings/2.png)Green
- ![Turqoise Icon](art/typings/3.png)Turqoise
- ![Mystery Flavor Icon](art/typings/4.png)Mystery Flavor
- ![Robot Icon](art/typings/5.png)Robot
  
Fire has a 2x multiplier against Green, Green has a 2x multiplier against Water, Water has a 2x multiplier against Fire AND Robot, Robot resists everything by x0.5 (excluding water), and Mystery Flavor takes 2x Damage from everything. 

## The final goal
Once the simulation part of the project is well rounded, I wish to expand this into a survival-focused creature collector. One where you can release a creature into the ecosystem, and use a device to skip 1 year into the future, and see how the ecosystem changes.

## How to use / Play
- Download the latest .EXE from [Github Releases](https://github.com/Kaplin86/Creature-Collector-Simulation/releases/)
- Run the exe file
- If windows defender pops up, press "Run Anyway"
### Non-windows versions
- For the time being, since I don't have a proper way to test and verify the other exports, there will not be exports for non-windows OS.

## Development
- Engine used is Godot 4.7
- Clone the repo, and hit Import in Godot, and select the project.godot file inside the repo

## Known bugs
- That bizzare floating tree in the center of the map. got no clue why thats there lol.
- Starter creature being conjoined twins

## License

Distributed under MIT license. See `LICENSE` for more information.

## Extra Comments
Made for hack club's terra program, alongside out of my own curiosity for what a project like this would look like.
This project was NOT made by an ecologist, so please don't go looking for real-world accuracy!
