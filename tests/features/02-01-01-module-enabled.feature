Feature: Cucumber Default Content module and its dependency are enabled
  As a site administrator
  I want to verify that Cucumber Default Content and Default Content are installed
  So that the shipped default content is imported on install

  Background:
    Given I am a logged in user with the "Webmaster" user

  Scenario: Cucumber Default Content is listed as enabled
    When I navigate to "/admin/modules"
    Then I should see "Cucumber Default Content"
     And the element "#edit-modules-cucumber-default-content-enable" with the attribute "checked" and the value "checked" should exist

  Scenario: The Default Content dependency is enabled
    When I navigate to "/admin/modules"
    Then I should see "Default Content"
     And the element "#edit-modules-default-content-enable" with the attribute "checked" and the value "checked" should exist
