Feature: Roll all dice
  As a player
  I want to roll all my dice at once
  So that I get a new result for every die

  Background:
    Given I have 3 dice

  Scenario Outline: Roll all dice with the roll button or the Space key
    When I <action>
    Then each die shows a value from 1 to 6

    Examples:
      | action                |
      | click the roll button |
      | tap the roll button   |
      | press the Space key   |

  Scenario Outline: Each die shows the result it rolled
    Given the next roll of die 1 will show 2
    And the next roll of die 2 will show 6
    And the next roll of die 3 will show 4
    When I <action>
    Then die 1 shows 2
    And die 2 shows 6
    And die 3 shows 4

    Examples:
      | action                |
      | click the roll button |
      | tap the roll button   |
      | press the Space key   |
