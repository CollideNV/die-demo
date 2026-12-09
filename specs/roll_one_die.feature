Feature: Roll one die
  As a player
  I want to roll a single die
  So that I can reroll one die without changing the others

  Background:
    Given I have 3 dice

  Scenario Outline: Click or tap a die to roll only that die
    Given I have rolled all dice
    When I <action> die 2
    Then die 2 shows a value from 1 to 6
    And dice 1 and 3 still show the values they showed before

    Examples:
      | action |
      | click  |
      | tap    |

  Scenario Outline: The rolled die shows the result it rolled
    Given the next roll of die 2 will show 5
    When I <action> die 2
    Then die 2 shows 5
    And die 1 shows 1
    And die 3 shows 1

    Examples:
      | action |
      | click  |
      | tap    |
