Feature: Cucumber Default Content module is enabled without the contrib Default Content module
  As a site administrator
  I want to verify that Cucumber Default Content is installed on its own
  So that the shipped default content comes from Drupal core's importer

  Background:
    Given I am a logged in user with the "Webmaster" user

  Scenario: Cucumber Default Content is listed as enabled
    When I navigate to "/admin/modules"
    Then I should see "Cucumber Default Content"
     And the element "#edit-modules-cucumber-default-content-enable" with the attribute "checked" and the value "checked" should exist

  Scenario: The contrib Default Content module is not enabled
    When I navigate to "/admin/modules"
    Then the element "#edit-modules-default-content-enable" with the attribute "checked" and the value "checked" should not exist
