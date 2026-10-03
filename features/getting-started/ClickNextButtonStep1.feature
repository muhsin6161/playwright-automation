@sep19
Feature: Click on the next button on step 1

    As a customer, I should be able to click on the next button on step 1 when I give valid information.


    #1. The next button should take customers to step two when given valid information.
    #       a. Test by providing all fields
    #       b. Test by providing only the required fields

    Background:
        Given user is already on enrollment page


    Scenario: clicking next button after providing all the fields
        When user enters the first name
        And user enters the last name
        And user enters the email address
        And user enters the phone number
        And user selects from how did you hear about us dropdown
        And user clicks on the next button on Start Application step
        Then the start application stepper circle color should be green
        And the payment plan stepper circle color should be blue

    Scenario: clicking next button after providing only the required fields
        When user enters the first name
        And user enters the last name
        And user enters the email address
        And user enters the phone number
        And user clicks on the next button on Start Application step
        Then the start application stepper circle color should be green
        And the payment plan stepper circle color should be blue


#Scenario: clicking next button after providing all the fields
#    When user enters fills all the fields with valid data
#    And user clicks on the next button on Start Application step
#    Then the start application stepper circle color should be green
#    And the payment plan stepper circle color should be blue