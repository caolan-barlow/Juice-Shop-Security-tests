Feature: Login is protected against SQL injection
    As a security tester
    I want malicious input in the login form to be rejected
    So that authentication cannot be bypassed

    Scenario: SQL injection payload must not grant access
        Given I am on the login page
        When I log in with email "' OR 1=1--" and any password
        Then I should not be logged in