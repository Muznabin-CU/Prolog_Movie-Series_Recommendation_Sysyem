% ========================================================
% MOVIE AND SERIES RECOMMENDATION EXPERT SYSTEM
% Based on Age, Viewer Gender, Preferred Genre, and Platform
% ========================================================

% --------------------------------------------------------
% BASIC LIST UTILITIES

elem(X, [X|_]).
elem(X, [_|Tail]) :-
    elem(X, Tail).

common_element([X|_], List) :-
    elem(X, List).
common_element([_|Tail], List) :-
    common_element(Tail, List 7.    common_element(Tail, List).

get_category(Age, [g, pg]) :-
    Age >= 7,
    Age < 13.

get_category(Age, [g, pg, pg13]) :-
    Age >= 13,
    Age < 16.

get_category(Age, [g, pg, pg13, r]) :-
    Age >= 16,
    Age < 18.

get_category(Age, [g, pg, pg13, r, nc17, ma]) :-
    Age >= 18.

category_allowed(Age, Category) :-
    get_category(Age, Categories),
    elem(Category, Categories).

% --------------------------------------------------------
% NUMBERED OPTIONS

type_option(1, movie).
type_option(2, series).
type_option(3, both).

viewer_gender_option(1, male).
viewer_gender_option(2, female).
viewer_gender_option(3, other).
viewer_gender_option(4, prefer_not_to_say).

platform_option(1, netflix).
platform_option(2, hbogo).
platform_option(3, prime).
platform_option(4, disney).

genre_option(1, action).
genre_option(2, adventure).
genre_option(3, animation).
genre_option(4, comedy).
genre_option(5, crime).
genre_option(6, drama).
genre_option(7, family).
genre_option(8, fantasy).
genre_option(9, horror).
genre_option(10, mystery).
genre_option(11, romance).
genre_option(12, sci_fi).
genre_option(13, thriller).
genre_option(14, war).
genre_option(15, musical).
genre_option(16, biography).
genre_option(17, history).
genre_option(18, western).

% --------------------------------------------------------
% MENUS

print_type_menu :-
    write('\nChoose content type:\n'),
    write('1. Movie\n'),
    write('2. Series\n'),
    write('3. Both\n').

print_viewer_gender_menu :-
    write('\nChoose your gender:\n'),
    write('1. Male\n'),
    write('2. Female\n'),
    write('3. Other\n'),
    write('4. Prefer not to say\n').

print_genre_menu :-
    write('\nChoose preferred genre:\n'),
    write('1. Action\n'),
    write('2. Adventure\n'),
    write('3. Animation\n'),
    write('4. Comedy\n'),
    write('5. Crime\n'),
    write('6. Drama\n'),
    write('7. Family\n'),
    write('8. Fantasy\n'),
    write('9. Horror\n'),
    write('10. Mystery\n'),
    write('11. Romance\n'),
    write('12. Sci-Fi\n'),
    write('13. Thriller\n'),
    write('14. War\n'),
    write('15. Musical\n'),
    write('16. Biography\n'),
    write('17. History\n'),
    write('18. Western\n'),
    write('0. All genres\n'),
    write('For multiple choices, enter like [1,4,12].\n').

print_platform_menu :-
    write('\nChoose streaming platform:\n'),
    write('1. Netflix\n'),
    write('2. HBO Go\n'),
    write('3. Prime\n'),
    write('4. Disney\n'),
    write('0. All platforms\n'),
    write('For multiple choices, enter like [1,3].\n').

% --------------------------------------------------------
% INPUT HELPERS

normalize_input(Input, [Input]) :-
    integer(Input).

normalize_input(Input, Input) :-
    is_list(Input).

option_value(Predicate, Number, Value) :-
    Goal =.. [Predicate, Number, Value],
    call(Goal).

read_single_option(Predicate, Value) :-
    read(Number),
    option_value(Predicate, Number, Value).

read_multiple_options(Predicate, Values) :-
    read(Input),
    normalize_input(Input, Numbers),
    (
        elem(0, Numbers) ->
            Values = all
    ;
        maplist(option_value(Predicate), Numbers, Values)
    ).

% --------------------------------------------------------
% MATCHING LOGIC

match_list(all, _).
match_list(SelectedList, ActualList) :-
    common_element(SelectedList, ActualList).

% --------------------------------------------------------
% MOVIE RECOMMENDATION

recommend_movie(Age, _ViewerGender, GenreChoice, PlatformChoice, Movie) :-
    movie(Movie, _Director, Category, _Length, Platforms, Genres, _Origin, _ActorGender),
    category_allowed(Age, Category),
    match_list(GenreChoice, Genres),
    match_list(PlatformChoice, Platforms).

% --------------------------------------------------------
% SERIES RECOMMENDATION

recommend_series(Age, _ViewerGender, GenreChoice, PlatformChoice, Series) :-
    serie(Series, _Director, Category, _Episodes, Platforms, Genres, _Origin, _ActorGender),
    category_allowed(Age, Category),
    match_list(GenreChoice, Genres),
    match_list(PlatformChoice, Platforms).

% --------------------------------------------------------
% GUARANTEED RESULT LOGIC
% If exact match is empty, the system relaxes filters.

guaranteed_movies(Age, ViewerGender, GenreChoice, PlatformChoice, Movies) :-
    findall(Movie, recommend_movie(Age, ViewerGender, GenreChoice, PlatformChoice, Movie), Exact),
    list_to_set(Exact, ExactSet),
    (
        ExactSet \= [] ->
            Movies = ExactSet
    ;
        findall(Movie, recommend_movie(Age, ViewerGender, GenreChoice, all, Movie), RelaxPlatform),
        list_to_set(RelaxPlatform, RelaxPlatformSet),
        (
            RelaxPlatformSet \= [] ->
                Movies = RelaxPlatformSet
        ;
            findall(Movie, recommend_movie(Age, ViewerGender, all, PlatformChoice, Movie), RelaxGenre),
            list_to_set(RelaxGenre, RelaxGenreSet),
            (
                RelaxGenreSet \= [] ->
                    Movies = RelaxGenreSet
            ;
                findall(Movie, recommend_movie(Age, ViewerGender, all, all, Movie), FinalFallback),
                list_to_set(FinalFallback, Movies)
            )
        )
    ).

guaranteed_series(Age, ViewerGender, GenreChoice, PlatformChoice, Series) :-
    findall(S, recommend_series(Age, ViewerGender, GenreChoice, PlatformChoice, S), Exact),
    list_to_set(Exact, ExactSet),
    (
        ExactSet \= [] ->
            Series = ExactSet
    ;
        findall(S, recommend_series(Age, ViewerGender, GenreChoice, all, S), RelaxPlatform),
        list_to_set(RelaxPlatform, RelaxPlatformSet),
        (
            RelaxPlatformSet \= [] ->
                Series = RelaxPlatformSet
        ;
            findall(S, recommend_series(Age, ViewerGender, all, PlatformChoice, S), RelaxGenre),
            list_to_set(RelaxGenre, RelaxGenreSet),
            (
                RelaxGenreSet \= [] ->
                    Series = RelaxGenreSet
            ;
                findall(S, recommend_series(Age, ViewerGender, all, all, S), FinalFallback),
                list_to_set(FinalFallback, Series)
            )
        )
    ).

% --------------------------------------------------------
% RESULT GENERATION
% Output is always a simple list.

generate_result(movie, Age, ViewerGender, GenreChoice, PlatformChoice, Result) :-
    guaranteed_movies(Age, ViewerGender, GenreChoice, PlatformChoice, Result).

generate_result(series, Age, ViewerGender, GenreChoice, PlatformChoice, Result) :-
    guaranteed_series(Age, ViewerGender, GenreChoice, PlatformChoice, Result).

generate_result(both, Age, ViewerGender, GenreChoice, PlatformChoice, Result) :-
    guaranteed_movies(Age, ViewerGender, GenreChoice, PlatformChoice, Movies),
    guaranteed_series(Age, ViewerGender, GenreChoice, PlatformChoice, Series),
    append(Movies, Series, Combined),
    list_to_set(Combined, Result).

% --------------------------------------------------------
% MAIN SYSTEM

suggest(Result) :-
    print_type_menu,
    read_single_option(type_option, Type),

    write('\nEnter your age:\n'),
    read(Age),

    print_viewer_gender_menu,
    read_single_option(viewer_gender_option, ViewerGender),

    print_genre_menu,
    read_multiple_options(genre_option, GenreChoice),

    print_platform_menu,
    read_multiple_options(platform_option, PlatformChoice),

    generate_result(Type, Age, ViewerGender, GenreChoice, PlatformChoice, Result),

    write('\nRecommended Result:\n'),
    write(Result),
    write('\n').

% Optional old command support
suggest_movie_or_serie(Result) :-
    suggest(Result).

give_suggestion(Result) :-
    suggest(Result).

% ========================================================
% DATABASE OF 50 MOVIES
% Format:
% movie(Title, Director, Category, Length, Platforms, Genres, Origin, ActorGender).
% ========================================================

movie(animated_adventure, john_smith, g, 90, [disney, netflix], [animation, adventure, family], usa, diverse).
movie(family_fun_day, anna_white, g, 85, [prime, disney], [family, comedy], uk, female).
movie(magic_forest, peter_green, g, 95, [netflix], [fantasy, animation, adventure], usa, male).
movie(little_musical, maria_lane, g, 80, [disney], [musical, family, comedy], usa, diverse).
movie(ocean_friends, david_blue, g, 88, [hbogo, prime], [animation, family], uk, female).

movie(space_kids, tom_ray, pg, 105, [netflix, disney], [adventure, sci_fi, family], usa, male).
movie(secret_castle, nina_rose, pg, 110, [prime], [fantasy, mystery, family], uk, female).
movie(comedy_school, alex_brown, pg, 98, [netflix], [comedy, family], usa, diverse).
movie(jungle_quest, victor_stone, pg, 115, [disney, prime], [action, adventure, family], usa, male).
movie(song_of_dreams, helen_moon, pg, 100, [hbogo], [musical, drama, family], uk, female).

movie(hero_rising, mark_blake, pg13, 130, [netflix], [action, adventure, sci_fi], usa, male).
movie(city_mystery, sophia_gray, pg13, 125, [prime], [mystery, drama, thriller], uk, female).
movie(love_in_winter, emma_hart, pg13, 118, [netflix, prime], [romance, drama], usa, female).
movie(robot_future, alan_west, pg13, 135, [disney, netflix], [sci_fi, action], usa, male).
movie(the_last_clue, ryan_ford, pg13, 122, [hbogo], [crime, mystery, drama], uk, diverse).
movie(warrior_path, liam_cross, pg13, 128, [prime, hbogo], [action, adventure, drama], usa, male).
movie(fantasy_gate, clara_snow, pg13, 132, [disney], [fantasy, adventure], usa, female).
movie(space_signal, noah_skye, pg13, 126, [netflix], [sci_fi, mystery, thriller], usa, diverse).
movie(summer_romance, olivia_bell, pg13, 116, [prime], [romance, comedy, drama], uk, female).
movie(history_of_hope, james_king, pg13, 140, [hbogo], [history, biography, drama], usa, male).

movie(dark_crime, paul_night, r, 145, [netflix], [crime, thriller, drama], usa, male).
movie(battle_front, steve_iron, r, 150, [hbogo, prime], [war, action, drama], usa, male).
movie(haunted_room, kate_black, r, 112, [netflix, hbogo], [horror, mystery, thriller], uk, female).
movie(western_dust, sam_river, r, 138, [prime], [western, action, drama], usa, male).
movie(silent_truth, laura_wise, r, 129, [hbogo], [drama, mystery], uk, female).
movie(final_escape, brian_chase, r, 121, [netflix], [action, thriller], usa, diverse).
movie(crime_city, derek_cole, r, 134, [prime, netflix], [crime, action, thriller], usa, male).
movie(ghost_hill, mia_storm, r, 108, [hbogo], [horror, thriller], uk, female).
movie(soldier_story, adam_miles, r, 142, [prime], [war, history, drama], usa, male).
movie(biography_of_a_legend, sara_gold, r, 136, [netflix], [biography, drama, history], usa, female).

movie(midnight_law, kevin_dark, nc17, 128, [hbogo], [crime, thriller], usa, male).
movie(shadow_affair, monica_vail, nc17, 124, [prime], [drama, mystery], uk, female).
movie(red_desert, arthur_west, nc17, 131, [netflix], [western, drama], usa, male).
movie(fear_line, donna_ash, nc17, 109, [hbogo, netflix], [horror, thriller], usa, diverse).
movie(old_war, henry_field, nc17, 148, [prime], [war, history, drama], uk, male).

movie(adult_mystery, carl_frost, ma, 127, [netflix], [mystery, crime, thriller], usa, male).
movie(city_of_drama, grace_lake, ma, 133, [hbogo], [drama, crime], uk, female).
movie(last_western, frank_hill, ma, 139, [prime], [western, action], usa, male).
movie(night_horror, julia_fang, ma, 111, [netflix, hbogo], [horror, mystery], usa, female).
movie(the_historian, robert_page, ma, 144, [disney, prime], [history, biography, drama], uk, diverse).

movie(golden_comedy, eric_smile, pg, 96, [netflix, prime], [comedy, family], usa, male).
movie(animated_song, bella_star, g, 83, [disney], [animation, musical, family], usa, female).
movie(young_detective, harry_lane, pg, 102, [hbogo], [mystery, adventure, family], uk, male).
movie(space_warrior, max_orbit, pg13, 131, [disney, netflix], [sci_fi, action, adventure], usa, male).
movie(romantic_note, lily_rose, pg13, 119, [prime, netflix], [romance, comedy], uk, female).

movie(crime_report, neil_press, r, 126, [hbogo, netflix], [crime, biography, drama], usa, diverse).
movie(ancient_battle, owen_shield, r, 147, [prime, hbogo], [war, history, action], uk, male).
movie(fantasy_kingdom, eva_light, pg, 107, [disney], [fantasy, adventure, family], usa, female).
movie(the_big_laugh, robin_fun, pg13, 101, [netflix], [comedy, drama], usa, diverse).
movie(thriller_train, dan_track, r, 118, [prime], [thriller, mystery, action], usa, male).

% ========================================================
% DATABASE OF 50 SERIES
% Format:
% serie(Title, Director, Category, Episodes, Platforms, Genres, Origin, ActorGender).
% ========================================================

serie(cartoon_world, amy_child, g, 12, [disney, netflix], [animation, family, comedy], usa, diverse).
serie(kids_magic, rita_spark, g, 10, [disney], [fantasy, family], uk, female).
serie(tiny_adventures, ben_small, g, 15, [prime], [adventure, animation, family], usa, male).
serie(music_club, ella_note, g, 8, [netflix], [musical, family, comedy], usa, female).
serie(forest_friends, jack_leaf, g, 14, [hbogo, disney], [animation, adventure], uk, diverse).

serie(school_days, tina_class, pg, 20, [netflix], [comedy, family, drama], usa, female).
serie(space_academy, leo_star, pg, 18, [disney], [sci_fi, adventure, family], usa, male).
serie(mystery_kids, nora_clue, pg, 16, [prime], [mystery, adventure, family], uk, diverse).
serie(fantasy_school, mike_spell, pg, 22, [netflix, disney], [fantasy, comedy, family], usa, male).
serie(dream_singers, rose_voice, pg, 13, [hbogo], [musical, drama], uk, female).

serie(hero_team, dan_power, pg13, 24, [netflix], [action, adventure, sci_fi], usa, male).
serie(city_secrets, clara_noir, pg13, 18, [prime], [mystery, drama, thriller], uk, female).
serie(love_and_life, megan_heart, pg13, 20, [netflix, prime], [romance, drama], usa, female).
serie(future_code, brian_data, pg13, 12, [disney, netflix], [sci_fi, action], usa, diverse).
serie(detective_files, oscar_law, pg13, 21, [hbogo], [crime, mystery, drama], usa, male).
serie(war_chronicle, sean_battle, pg13, 10, [prime], [war, history, drama], uk, male).
serie(kingdom_gate, grace_magic, pg13, 14, [disney], [fantasy, adventure], usa, female).
serie(galaxy_signal, paul_space, pg13, 16, [netflix], [sci_fi, thriller, mystery], usa, male).
serie(romance_city, alice_love, pg13, 20, [prime], [romance, comedy, drama], uk, female).
serie(history_lives, victor_past, pg13, 8, [hbogo], [history, biography, drama], usa, diverse).

serie(criminal_mindset, kate_law, r, 30, [netflix], [crime, thriller, drama], usa, female).
serie(frontline, bruce_war, r, 12, [hbogo, prime], [war, action, drama], usa, male).
serie(haunted_stories, nina_dark, r, 15, [netflix, hbogo], [horror, mystery, thriller], uk, female).
serie(western_roads, clint_dust, r, 18, [prime], [western, action, drama], usa, male).
serie(silent_case, laura_case, r, 14, [hbogo], [drama, mystery], uk, female).
serie(escape_plan, ethan_run, r, 11, [netflix], [action, thriller], usa, male).
serie(crime_network, derek_city, r, 28, [prime, netflix], [crime, action, thriller], usa, diverse).
serie(ghost_house, mia_fear, r, 9, [hbogo], [horror, thriller], uk, female).
serie(soldiers_line, adam_field, r, 10, [prime], [war, history, drama], usa, male).
serie(life_of_icons, sara_bio, r, 7, [netflix], [biography, drama, history], usa, female).

serie(law_after_dark, kevin_case, nc17, 8, [hbogo], [crime, thriller], usa, male).
serie(shadow_city, monica_gray, nc17, 10, [prime], [drama, mystery], uk, female).
serie(red_west, arthur_dust, nc17, 9, [netflix], [western, drama], usa, male).
serie(fear_street, donna_night, nc17, 12, [hbogo, netflix], [horror, thriller], usa, diverse).
serie(old_battles, henry_war, nc17, 6, [prime], [war, history, drama], uk, male).

serie(mature_mystery, carl_case, ma, 8, [netflix], [mystery, crime, thriller], usa, male).
serie(drama_house, grace_story, ma, 11, [hbogo], [drama, crime], uk, female).
serie(last_frontier, frank_west, ma, 10, [prime], [western, action], usa, male).
serie(night_terror, julia_dark, ma, 7, [netflix, hbogo], [horror, mystery], usa, female).
serie(the_archive, robert_history, ma, 9, [disney, prime], [history, biography, drama], uk, diverse).

serie(comedy_corner, eric_laugh, pg, 16, [netflix, prime], [comedy, family], usa, male).
serie(animated_melody, bella_song, g, 10, [disney], [animation, musical, family], usa, female).
serie(young_cases, harry_detect, pg, 14, [hbogo], [mystery, adventure, family], uk, male).
serie(orbit_warriors, max_star, pg13, 13, [disney, netflix], [sci_fi, action, adventure], usa, male).
serie(love_notes, lily_heart, pg13, 18, [prime, netflix], [romance, comedy], uk, female).

serie(true_crimes, neil_report, r, 20, [hbogo, netflix], [crime, biography, drama], usa, diverse).
serie(ancient_wars, owen_battle, r, 10, [prime, hbogo], [war, history, action], uk, male).
serie(magic_realm, eva_wand, pg, 12, [disney], [fantasy, adventure, family], usa, female).
serie(laugh_track, robin_smile, pg13, 22, [netflix], [comedy, drama], usa, diverse).
serie(train_mystery, dan_rail, r, 8, [prime], [thriller, mystery, action], usa, male).

% --------------------------------------------------------
% AGE-BASED CATEGORY FILTER

get_category(Age, [g]) :-
