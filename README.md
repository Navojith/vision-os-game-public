# SE4020 - Assignment 02 - VisionOS App

Please go under edit and edit this file as needed for your project.  There is no seperate documentation needed.

# Project Name - LuckyDice - A Mixed‑Reality Physics‑Based Strategy Game for Apple Vision Pro
# Student Id - IT21286414
# Student Name - Gunathilaka L.P.N.

#### 01. Brief Description of Project
<b>LuckyDice<b> challenges the player to navigate a toy car across a randomly generated grid-based map with a physically simulated dice roll. In each turn:<br />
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
e.g. The first screen is used to capture a photo and it will be then processed for identifying the landmarks in the photo.

![Screen 1](Resources/screen01.png)  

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

---

#### 08. Reflection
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
