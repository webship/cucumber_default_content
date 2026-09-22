Feature: The shipped default content is imported
  As a site administrator
  I want the menu_link_content entity under content/ to be imported on install
  So that the Features link is available in the administration menu

  Background:
    Given I am a logged in user with the "Webmaster" user

  Scenario: The Features link is listed in the Administration menu
    When I navigate to "/admin/structure/menu/manage/admin"
    Then I should see "Features"

  Scenario: The Features link points at /features
    When I navigate to "/admin/structure/menu/manage/admin"
     And I click "Edit" in the "Features" row
    Then I should see "Edit menu link"
     And "#edit-title-0-value" should have value "Features"
     And "#edit-link-0-uri" should have value "/features"
