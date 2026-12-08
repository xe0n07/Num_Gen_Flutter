# Number Generator

A small Flutter game I made while learning Flutter. Two random numbers show up on the screen and you tap the bigger one.

## How it works

- Each button shows a random number from 1 to 100.
- Tap the bigger one to get a point. Tap the smaller one and it counts as wrong.
- If both numbers come out the same, the app makes a new one by itself.
- The game runs for 10 rounds, and the Result box keeps track of your correct and incorrect answers.
- After round 10: more than 5 correct is a win, exactly 5 is a tie, anything less is a loss.
- The Reset button clears the scores and starts over.

## Run it

You need Flutter installed.

```
flutter pub get
flutter run
```

The game code is in `lib/mainscreen.dart`. `lib/app.dart` sets `MainScreen()` as the app's home screen.

## What I used

Scaffold, Column, Row, Container, ElevatedButton and `setState`. Nothing fancy, just the basics I have learned so far.

## Notes

Made for my Flutter class at Softwarica College.
