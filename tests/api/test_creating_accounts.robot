*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource  ../../resources/keywords/api_keywords.robot
Resource  ../../variables/api_variables.robot

Suite Setup  Load Api Environment
Test Setup  Create API Session

*** Test Cases ***
TC-API-05 Create CHECKING Account via API
    [Tags]  API  Regression

    ${payload}=  Create Dictionary
    ...  customerId=12212
    ...  newAccountType=0
    ...  fromAccountId=13344
    ${response}=  POST On Session  ${API_SESSION}  /createAccount  params=${payload}
    ${body}=  Set Variable  ${response.text}
    Log To Console    ${body}
    Log To Console    ${response}
    Should Be Equal As Integers    ${response.status_code}    200


TC-API-06 Create SAVINGS Account via API Returns 200
    [Tags]  API  Regression

    ${payload}=  Create Dictionary
     ...  customerId=12212
     ...  newAccountType=1
     ...  fromAccountId=13344
     ${response}=  Post On Session  ${API_SESSION}  /createAccount  params=${payload}
     ${body}=  Set Variable  ${response.text}
     ${new_account_id}=  Get From Dictionary  ${body}  id
     Log To Console    ${new_account_id}
     Log To Console    ${body}
     Log To Console    ${response}
     Should Be Equal As Integers    ${response.status_code}    200


TC-API-07 Create LOAN Account via API
     [Tags]  API  Regression

     ${payload}=  Create Dictionary
     ...  customerId=12212
     ...  newAccountType=2
     ...  fromAccountId=13344
     ${response}=  Post On Session  ${API_SESSION}  /createAccount  params=${payload}
     ${body}=  Set Variable  ${response.text}
     Log To Console    ${body}
     Log To Console    ${response}

     Should Be Equal As Integers    ${response.status_code}    200





















