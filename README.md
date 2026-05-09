# Movie and Series Recommendation Expert System Using Prolog

A simple rule-based expert system developed in **Prolog** that recommends movies or series based on user preferences such as age, viewer gender, preferred genre, and streaming platform.

---

## Project Overview

This project is a **Movie and Series Recommendation Expert System** built using Prolog. The system asks the user a few questions through numbered options and returns a list of suitable movie or series recommendations.

The recommendation is mainly based on:

- Content type: Movie, Series, or Both
- Viewer age
- Viewer gender
- Preferred genre
- Streaming platform

The system uses Prolog facts, rules, lists, recursion, and logical matching to generate recommendations.

---

## Objectives

The main objectives of this project are:

- To build a simple expert system using Prolog
- To recommend movies and series based on user preferences
- To use number-based input for easier interaction
- To support multiple genre and platform selection
- To apply age-based content filtering
- To return recommendations as a simple list
- To demonstrate rule-based reasoning in Prolog

---

## Features

- Number-based menu selection
- Movie, series, or combined recommendation
- Age-based category filtering
- Multiple genre selection
- Multiple streaming platform selection
- Fallback logic to avoid empty results
- Output shown as a simple Prolog list
- Easy to run in SWI-Prolog

---

## Technologies Used

- **Programming Language:** Prolog
- **Recommended Environment:** SWI-Prolog
- **System Type:** Rule-Based Expert System

---

## Knowledge Base

The system database contains:

- 50 movie entries
- 50 series entries

Each movie fact follows this format:

```prolog
movie(Title, Director, Category, Length, Platforms, Genres, Origin, ActorGender).
```

Each series fact follows this format:

```prolog
serie(Title, Director, Category, Episodes, Platforms, Genres, Origin, ActorGender).
```

Example movie fact:

```prolog
movie(hero_rising, mark_blake, pg13, 130, [netflix], [action, adventure, sci_fi], usa, male).
```

Example series fact:

```prolog
serie(hero_team, dan_power, pg13, 24, [netflix], [action, adventure, sci_fi], usa, male).
```

---

## System Logic

The system works by matching user input with the stored facts in the database.

It checks:

1. Whether the selected content type is movie, series, or both
2. Whether the content is suitable for the user's age
3. Whether the selected genre matches the content genre
4. Whether the selected platform matches the available platform
5. Whether fallback logic is needed if no exact match is found

The final output is returned as a simple list.

---

## Input Options

### Content Type

```text
1. Movie
2. Series
3. Both
```

### Viewer Gender

```text
1. Male
2. Female
3. Other
4. Prefer not to say
```

### Genre

```text
1. Action
2. Adventure
3. Animation
4. Comedy
5. Crime
6. Drama
7. Family
8. Fantasy
9. Horror
10. Mystery
11. Romance
12. Sci-Fi
13. Thriller
14. War
15. Musical
16. Biography
17. History
18. Western
0. All genres
```

For multiple genres, enter a list:

```prolog
[1,6,12].
```

This means Action, Drama, and Sci-Fi.

### Streaming Platform

```text
1. Netflix
2. HBO Go
3. Prime
4. Disney
0. All platforms
```

For multiple platforms, enter a list:

```prolog
[1,3].
```

This means Netflix and Prime.

---

## How to Run the Project

### Step 1: Install SWI-Prolog

Install SWI-Prolog on your computer if it is not already installed.

### Step 2: Save the File

Save the project source code as:

```text
rsys.pl
```

### Step 3: Open SWI-Prolog

Open SWI-Prolog and load the file using:

```prolog
?- consult('f:/expert-system-movies-series-suggestion/rsys.pl').
```

If the file is in the same folder, you can use:

```prolog
?- consult('rsys.pl').
```

If the file loads successfully, Prolog will show:

```prolog
true.
```

### Step 4: Run the Recommendation System

Use the main query:

```prolog
?- suggest(Result).
```

### Step 5: Enter Inputs

Each input must end with a period.

Example:

```prolog
1.
20.
1.
[1,6,12].
1.
```

Meaning:

- `1` = Movie
- `20` = Age
- `1` = Male viewer
- `[1,6,12]` = Action, Drama, Sci-Fi
- `1` = Netflix

---

## Sample Output

Example query:

```prolog
?- suggest(Result).
```

Sample output:

```prolog
Result = [hero_rising, robot_future, space_signal, space_warrior].
```

If the user selects both movies and series, the output is still a simple list:

```prolog
Result = [hero_rising, robot_future, hero_team, future_code].
```

---

## Important Notes

- Every Prolog input must end with a period.
- Use numbers instead of typing genre or platform names.
- Use `0.` to select all genres or all platforms.
- Use list format for multiple choices, such as `[1,4,12].`
- Viewer gender is collected as profile information but is not used for filtering.
- The system uses fallback logic to provide recommendations even when no exact match is found.

---

## Strengths

- Simple and easy to understand
- Uses rule-based reasoning
- Supports multiple selections
- Provides age-based filtering
- Returns clean list output
- Demonstrates core Prolog concepts
- Suitable for academic presentation

---

## Weaknesses

- Database is manually created
- No graphical user interface
- Does not learn from user behavior
- Does not use ratings or popularity
- Recommendation quality depends on the stored facts
- Viewer gender is not used in filtering

---

## Future Work

Possible future improvements include:

- Add a graphical user interface
- Add a larger real-world movie and series database
- Add rating-based recommendations
- Add popularity-based ranking
- Add watch history-based personalization
- Add release year filtering
- Add language and country preferences
- Convert the system into a web or mobile application

---

## Main Predicate

Run the system using:

```prolog
?- suggest(Result).
```

Optional supported predicates:

```prolog
?- suggest_movie_or_serie(Result).
?- give_suggestion(Result).
```

---

## Conclusion

This project demonstrates how Prolog can be used to develop a simple movie and series recommendation expert system. By using facts, rules, lists, and logical matching, the system can generate suitable recommendations based on user preferences.

Although the system is simple, it successfully shows the core idea of an expert system and rule-based recommendation.

---

## Author

**Name:** Muznabin Ahmed  
**Project Type:** Prolog Expert System  
**Topic:** Movie and Series Recommendation System
