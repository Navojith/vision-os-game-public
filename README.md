# SE4020 - Assignment 02 - VisionOS App

Please go under edit and edit this file as needed for your project.  There is no seperate documentation needed.

# Project Name - LuckyDice - A Mixed‑Reality Physics‑Based Strategy Game for Apple Vision Pro
# Student Id - IT21286414
# Student Name - Gunathilaka L.P.N.

#### 01. Brief Description of Project
<b>LuckyDice</b> challenges the player to navigate a toy car across a randomly generated grid-based map with a physically simulated dice roll. In each turn:<br />
<ul>
    <li>The player grabs and releases a 3D dice model</li>
    <li>RealityKit simulates gravity, collisions, and realistic bouncing off floor, grid tiles, car and the compass</li>
    <li>The result determines how many tiles the car moves, advancing north, south, east, or west</li>
    <li>Player can stragegically choose the direction they want the car to move</li>
    <li>When the car completes its move and comes to a stop:
        <ul>
            <li>If it settles on a red tile (the “danger zone”), the game ends.</li>
            <li>If it lands on a blue tile (the “safe zone”), the game continues and the player’s score increases.</li>
        </ul>
    </li>
</ul>

---

#### 02. Users of the System
<ul>
    <li>Casual gamers, especially VR/AR enthusiasts, seeking short but engaging spatial experiences</li>
    <li>Students and developers, experimenting with RealityKit physics, spatial UI, and AR game logic</li>
    <li>Educational audiences, utilizing probability, spatial reasoning, and physics concepts interactively</li>
</ul>

---

#### 03. What is unique about your solution
- **Physics-based randomness** <br />
The dice roll uses dynamic physics—gravity, restitution, friction to generate authentic outcomes

- **Realistic interactions** <br />
The users can drag the dice using drag gesture to roll the dice in real time. The dice bounces off objects in the environment to simulate realistic physics. Once the rolled number is visible, users can move the car by choosing one of the four cardinal directions.

- **Full collision integration** <br />
All in‑scene entities such as dice, tiles, car, compass have collision and physics bodies enabled, allowing natural, interactive gameplay. Also the entire floor is mapped to have collision, so that the dice can bounce off of the floor as well.

- **Randomly generated map** <br />
The tile-based map is randomly generated at the start of each of the game sessions.

- **Strategic gameplay loop** <br />
Users must actively engage with the game to score points and avoid game over status. Since the map is randomly generated at the start of the game, the winning strategy is always changing. This ensures that wining strategy should be calculated according to the newly generated map, making the previous strategies obsolete.

- **Coordinate-driven movement** <br />
Dice results are translated into precise grid movements using coordinate arithmetic and calculated rotations to ensure smooth car orientation on each move.

- **Spatial audio immersion** <br />
Car movement, game over events include spatialized audio for realism, built with RealityKit’s audio features. Also, an entertaining background music is played throughout the users' game session. Users can also, turn off the music and audio entirely by pressing a button. 

- **Hand-crafted 3D tiles** <br />
The grid tiles such as car spawn tile, danger zone (red tile) and safe zone (blue tile) is hand-crafted using the Apple Reality Composer Pro software.

- **Scoring system** <br />
The goal of the game is to keep moving through the grid map, only stopping on safe zones. By the end of a single cycle, if the car is safe (stopped in a blue tile), the score will be updated accordingly

---

#### 04. Briefly document the functionality of the screens you have (Include screen shots of images)
<b>TitleScreen:</b> The main screen of the application which offers the options to play the game and mute/unmute music<br/>
<img src="./Resources/TitleScreen.png" alt="TitleScreen" width="800">
<br/>
<br/>
<br/>
<b>ScoreBoardScreen & InstructionsScreen:</b> Once the user clicks play button, title screen adds a new elements to keep track of the score and rolled number. Also, a new window is opened to instruct the user to roll the die<br />
<img src="./Resources/ScoreBoard_Controller.png" alt="ScoreBoard_Controller" width="800">
<br/>
<br/>
<br/>
<b>Map:</b> Once the user start the game, a map will be randomly generated. The map tiles are hand crafted and have reflective properties for aesthetic purposes<br />
<img src="./Resources/Map-1.png" alt="Map" width="800">
<img src="./Resources/Map-2.png" alt="Map" width="800">
<br/>
<br/>
<br/>
<b>Car, Compass and Dice:</b> Also, a toy car will spawn in the black tile (Spawn point). A compass is spawned outside the grid map and it can be used to identify directions. Also, a die will spawn outside the map area as well. As mentioned in the InstructionScreen, user must drag the dice in the air and let it fall with gravity. The rolled number will also update in the ScoreBoardScreen.
<img src="./Resources/Dice_Compass_Car.png" alt="Dice_Compass_Car" width="800">
<img src="./Resources/Car-1.png" alt="Map" width="800">
<img src="./Resources/Car-2.png" alt="Map" width="800">
<br/>
<br/>
<br/>
<b>ControllerScreen:</b> Once the die is rolled, the InstructionScreen will be changed to ControllerScreen. User can select the direction they want the car to move using the ControllerScreen. Compass can be used to identify the four cardinal directions. Once it is selected car will move in that direction for number of tiles, determined by the rolled dice number
<img src="./Resources/Controller.png" alt="Map" width="800">
<br/>
<br/>
<br/>
<b>ScoreUpdates:</b> If the car stops in a safe zone (blue tile) the score will be increased by one. they can continue to play the game
<img src="./Resources/Safe.png" alt="SafeZone" width="800">
<img src="./Resources/ScoreUpdate.png" alt="Score" width="800">
<br/>
<br/>
<br/>
<b>GameOverScreen:</b> If the car stops in a danger zone (red tile) the game over music will be played. And ControllerScreen/InstructionScreen will automatically closed so that the user cannot keep playing. The ScoreBoardScreen will be changed to GameOverScreen where the user can view their final score and quit to TitleScreen.
<img src="./Resources/GameOver-1.png" alt="GameOver" width="800">
<img src="./Resources/GameOver-2.png" alt="GameOver" width="800">
<br/>
<br/>

---

#### 05. Learning Reflection (What you learnt doing this assignment)
<ul>
    <li><b>Mixed reality app development:</b> Learned basic app/game development for Apple Vision Pro</li>
    <li><b>RealityKit physics:</b> Implemented gravity, collision, and dynamics for natural dice and car behavior</li>
    <li><b>Spatial math:</b> Used vector arithmetic for smooth car rotation and movement</li>
    <li><b>Cross-paradigm UI:</b> Navigated limitations of volumetric vs plain windows, using hybrid UI structure</li>
    <li><b>Audio control:</b> Employed spatial audio, duration clipping, and background music to enhance immersion</li>
    <li><b>3D modeling:</b> Basic 3D models are created using Reality Composer Pro</li>
</ul>

---

#### 06. UI Components used
The following components were used in the LuckyDice App, Button, WindowGroups, VStack, HStack, DragGesture, 3D Objects, RealityView, ModelEntity, PhysicsBodyComponent, CollisionComponent, InputTargetComponent etc.

---

#### 07. Documentation 
<ol type="a">
    <li>Design Choices
        <ul>
            <li><b>Realistic dice roll:</b> A realistic 3D dice must be rolled instead of an imitated 2D dice to enhance user experience and interactability</li>
            <li><b>Mathematical grid control:</b> rolled number maps directly to car movement and capped to map bounds. So, the car can never go out of the grid bounds</li>
            <li><b>Hybrid UI approach:</b> volumetric content for gameplay, SwiftUI for control surfaces and alerts</li>
        </ul>
    </li>
    <li> Implementation Decisions
        <ul>
            <li>Used <code>RealityKit</code> physics for gravity simulation and collisions </li>
            <li>Adopted <code>Task.detached</code> for non-blocking audio playback</li>
            <li>Used quaternion math for rotational accuracy</li>
            <li>Utilized <code>@Observable</code> and <code>Equatable</code> for reactive UI updates</li>
        </ul>
    </li>
    <li> Challenges
        <ul>
            <li><b> RealityKit:</b> Had to learn RealityKit in a limited time. Refered to youtube tutorials and Apple documentation for faster learing</li>
            <li><b> Dice physics tuning:</b> Required realistic friction, bouncing and collision values. Did manual testing and tried different values</li>
            <li><b> Car movement logic:</b> Car movement needed complex mathematical knowledge. Looked them up on Google and used GenAI tools to resolve them</li>
            <li><b> Time management:</b> Had to learn entirely new VR/AR development after final examinations</li>
        </ul>
    </li>
</ol>

For more details, refer to the "VisionOS Learning Reflection.docx" document uploaded to the root directory of this repository

---

#### 08. Reflection
For more details, refer to the "VisionOS Learning Reflection.docx" document uploaded to the root directory of this repository
<ul>
    <li> Challenges
        <ul>
            <li><b> RealityKit:</b> Had to learn RealityKit in a limited time. Refered to youtube tutorials and Apple documentation for faster learing</li>
            <li><b> Dice physics tuning:</b> Required realistic friction, bouncing and collision values. Did manual testing and tried different values</li>
            <li><b> Car movement logic:</b> Car movement needed complex mathematical knowledge. Looked them up on Google and used GenAI tools to resolve them</li>
            <li><b> Time management:</b> Had to learn entirely new VR/AR development after final examinations</li>
        </ul>
    </li>
    <li> What I Would Do Differently
        <ul>
            <li> Study more on VR/AR development</li>
            <li> Study more on physics and mathematics</li>
            <li> Improve the core gameplay loop further by adding more features</li>
        </ul>
    </li>
</ul>

---

#### GenAI Usage
https://chatgpt.com/share/685ea04d-f380-8013-a467-c7c1df0ec6c1