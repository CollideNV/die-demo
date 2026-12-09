Feature: Choose the number of dice
  As a player
  I want to choose how many dice I roll
  So that I can play games that need more than one die

  Scenario: The app opens with one die showing 1
    When I open the die app
    Then I see 1 die
    And die 1 shows 1

  Scenario Outline: Choose between 1 and 6 dice
    Given I have opened the die app
    When I choose <count> dice
    Then I see <count> dice

    Examples:
      | count |
      | 1     |
      | 2     |
      | 3     |
      | 4     |
      | 5     |
      | 6     |

  Scenario Outline: Fewer than 1 or more than 6 dice can't be chosen
    Given I have opened the die app
    Then I can't choose <count> dice

    Examples:
      | count |
      | 0     |
      | 7     |

  Scenario: Added dice show 1 and the other dice keep their value
    Given I have 2 dice
    And I have rolled all dice
    When I choose 4 dice
    Then dice 1 and 2 still show the values they showed before
    And dice 3 and 4 show 1

  Scenario: Removing dice removes the last added dice
    Given I have 4 dice
    And I have rolled all dice
    When I choose 2 dice
    Then I see 2 dice
    And dice 1 and 2 still show the values they showed before
